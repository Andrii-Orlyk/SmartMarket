using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Microsoft.Extensions.Options;
using SmartMarket.Application.Interfaces.Repositories;
using SmartMarket.Application.Interfaces.Security;
using SmartMarket.Application.Options;
using SmartMarket.Domain.Entities;
using SmartMarket.Domain.Enums;

namespace SmartMarket.Infrastructure.Persistence;

public static class DevelopmentDbSeeder
{
    private const string DemoCustomerEmail = "customer@smartmarket.dev";
    private const string DemoAdminEmail = "admin@smartmarket.dev";
    private const string DemoPassword = "Password123!";

    public static async Task SeedAsync(
        SmartMarketDbContext context,
        IUserRepository userRepository,
        IUnitOfWork unitOfWork,
        IPasswordHasher passwordHasher,
        IOptions<SeedAdminSettings> seedOptions,
        ILogger logger,
        CancellationToken cancellationToken = default)
    {
        await context.Database.MigrateAsync(cancellationToken);

        await SeedAdminAsync(context, userRepository, passwordHasher, seedOptions.Value, logger, cancellationToken);
        var customer = await SeedDemoCustomerAsync(context, passwordHasher, logger, cancellationToken);
        var products = await SeedProductsAsync(context, logger, cancellationToken);
        await SeedCustomerCartAsync(context, customer, products, logger, cancellationToken);
        await SeedCustomerOrderAsync(context, customer, products, logger, cancellationToken);

        await unitOfWork.SaveChangesAsync(cancellationToken);
    }

    private static async Task SeedAdminAsync(
        SmartMarketDbContext context,
        IUserRepository userRepository,
        IPasswordHasher passwordHasher,
        SeedAdminSettings seed,
        ILogger logger,
        CancellationToken cancellationToken)
    {
        var email = string.IsNullOrWhiteSpace(seed.Email)
            ? DemoAdminEmail
            : seed.Email.Trim().ToLowerInvariant();

        if (await userRepository.EmailExistsAsync(email, cancellationToken))
        {
            return;
        }

        var admin = new User
        {
            Id = Guid.Parse("11111111-1111-1111-1111-111111111111"),
            Email = email,
            PasswordHash = passwordHasher.Hash(string.IsNullOrWhiteSpace(seed.Password) ? DemoPassword : seed.Password),
            FirstName = seed.FirstName ?? "Admin",
            LastName = seed.LastName ?? "User",
            Role = UserRole.Admin,
            CreatedAt = DateTime.UtcNow
        };

        await context.Users.AddAsync(admin, cancellationToken);
        logger.LogInformation("Development admin user seeded for {Email}", email);
    }

    private static async Task<User> SeedDemoCustomerAsync(
        SmartMarketDbContext context,
        IPasswordHasher passwordHasher,
        ILogger logger,
        CancellationToken cancellationToken)
    {
        var existing = await context.Users
            .FirstOrDefaultAsync(x => x.Email == DemoCustomerEmail, cancellationToken);

        if (existing is not null)
        {
            return existing;
        }

        var customer = new User
        {
            Id = Guid.Parse("22222222-2222-2222-2222-222222222222"),
            Email = DemoCustomerEmail,
            PasswordHash = passwordHasher.Hash(DemoPassword),
            FirstName = "Demo",
            LastName = "Customer",
            Role = UserRole.User,
            CreatedAt = DateTime.UtcNow
        };

        await context.Users.AddAsync(customer, cancellationToken);
        logger.LogInformation("Development customer user seeded for {Email}", DemoCustomerEmail);

        return customer;
    }

    private static async Task<IReadOnlyDictionary<string, Product>> SeedProductsAsync(
        SmartMarketDbContext context,
        ILogger logger,
        CancellationToken cancellationToken)
    {
        var existingProducts = await context.Products
            .Where(x => DemoProductSkus.Contains(x.SKU))
            .ToDictionaryAsync(x => x.SKU, cancellationToken);

        var products = new List<Product>
        {
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333331"),
                "SM-LAPTOP-14",
                "SmartBook 14 Laptop",
                "Lightweight 14-inch laptop for everyday productivity and study.",
                899.00m,
                12,
                true),
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333332"),
                "SM-HEADSET-PRO",
                "Wireless Headset Pro",
                "Noise-reducing wireless headset suitable for calls, study, and gaming.",
                129.00m,
                25,
                true),
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333333"),
                "SM-KEYBOARD-MECH",
                "Mechanical Keyboard",
                "Compact mechanical keyboard with tactile switches and USB-C connection.",
                79.00m,
                18,
                true),
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333334"),
                "SM-MOUSE-WL",
                "Wireless Mouse",
                "Ergonomic wireless mouse with adjustable sensitivity.",
                39.00m,
                40,
                true),
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333335"),
                "SM-DOCK-USBC",
                "USB-C Docking Station",
                "Multi-port USB-C docking station for laptops and external displays.",
                149.00m,
                8,
                true),
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333336"),
                "SM-MONITOR-27",
                "27-inch Productivity Monitor",
                "QHD monitor for work, dashboards, and development workflows.",
                299.00m,
                6,
                true),
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333337"),
                "SM-BACKPACK-TECH",
                "Tech Backpack",
                "Laptop backpack with protected compartments and daily carry storage.",
                69.00m,
                0,
                true),
            CreateProduct(
                Guid.Parse("33333333-3333-3333-3333-333333333338"),
                "SM-WEBCAM-HD",
                "HD Webcam",
                "External HD webcam for meetings and remote collaboration.",
                59.00m,
                10,
                false)
        };

        foreach (var product in products)
        {
            if (existingProducts.ContainsKey(product.SKU))
            {
                continue;
            }

            await context.Products.AddAsync(product, cancellationToken);
            existingProducts[product.SKU] = product;
            logger.LogInformation("Development product seeded: {Sku}", product.SKU);
        }

        return existingProducts;
    }

    private static async Task SeedCustomerCartAsync(
        SmartMarketDbContext context,
        User customer,
        IReadOnlyDictionary<string, Product> products,
        ILogger logger,
        CancellationToken cancellationToken)
    {
        if (await context.Carts.AnyAsync(x => x.UserId == customer.Id, cancellationToken))
        {
            return;
        }

        var cart = new Cart
        {
            Id = Guid.Parse("44444444-4444-4444-4444-444444444444"),
            UserId = customer.Id,
            CreatedAt = DateTime.UtcNow.AddDays(-1),
            UpdatedAt = DateTime.UtcNow,
            Items = new List<CartItem>
            {
                CreateCartItem(products["SM-HEADSET-PRO"], 1),
                CreateCartItem(products["SM-KEYBOARD-MECH"], 2)
            }
        };

        await context.Carts.AddAsync(cart, cancellationToken);
        logger.LogInformation("Development customer cart seeded for {Email}", customer.Email);
    }

    private static async Task SeedCustomerOrderAsync(
        SmartMarketDbContext context,
        User customer,
        IReadOnlyDictionary<string, Product> products,
        ILogger logger,
        CancellationToken cancellationToken)
    {
        const string orderNumber = "SM-DEMO-1001";
        if (await context.Orders.AnyAsync(x => x.OrderNumber == orderNumber, cancellationToken))
        {
            return;
        }

        var laptop = products["SM-LAPTOP-14"];
        var mouse = products["SM-MOUSE-WL"];
        var items = new List<OrderItem>
        {
            CreateOrderItem(laptop, 1),
            CreateOrderItem(mouse, 1)
        };

        var order = new Order
        {
            Id = Guid.Parse("55555555-5555-5555-5555-555555555555"),
            UserId = customer.Id,
            OrderNumber = orderNumber,
            Status = OrderStatus.Paid,
            CreatedAt = DateTime.UtcNow.AddDays(-3),
            TotalAmount = items.Sum(x => x.LineTotal),
            Items = items
        };

        await context.Orders.AddAsync(order, cancellationToken);
        logger.LogInformation("Development customer order seeded for {Email}", customer.Email);
    }

    private static Product CreateProduct(
        Guid id,
        string sku,
        string name,
        string description,
        decimal price,
        int stockQuantity,
        bool isActive)
    {
        var now = DateTime.UtcNow;
        return new Product
        {
            Id = id,
            SKU = sku,
            Name = name,
            Description = description,
            Price = price,
            StockQuantity = stockQuantity,
            IsActive = isActive,
            CreatedAt = now.AddDays(-7),
            UpdatedAt = now
        };
    }

    private static CartItem CreateCartItem(Product product, int quantity) => new()
    {
        Id = Guid.NewGuid(),
        ProductId = product.Id,
        Quantity = quantity,
        UnitPriceSnapshot = product.Price
    };

    private static OrderItem CreateOrderItem(Product product, int quantity) => new()
    {
        Id = Guid.NewGuid(),
        ProductId = product.Id,
        ProductNameSnapshot = product.Name,
        UnitPriceSnapshot = product.Price,
        Quantity = quantity,
        LineTotal = product.Price * quantity
    };

    private static readonly string[] DemoProductSkus =
    {
        "SM-LAPTOP-14",
        "SM-HEADSET-PRO",
        "SM-KEYBOARD-MECH",
        "SM-MOUSE-WL",
        "SM-DOCK-USBC",
        "SM-MONITOR-27",
        "SM-BACKPACK-TECH",
        "SM-WEBCAM-HD"
    };
}
