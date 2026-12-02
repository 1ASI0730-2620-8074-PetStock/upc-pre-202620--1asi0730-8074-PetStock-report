workspace "PetStock" "C4 model of PetStock, by Nexora." {

    !impliedRelationships false

    model {
        administrador = person "Administrador de Tienda" "Dueño o administrador de una tienda de mascotas que gestiona catálogo, compras, inventario, ventas, caja y reportes."
        visitante = person "Visitante" "Persona interesada en conocer PetStock a través del Landing Page."

        petstock = softwareSystem "PetStock" "Permite gestionar catálogo, proveedores, compras, inventario, ventas, caja, clientes y reportes de una tienda de mascotas." {
            landingPage = container "Landing Page" "Sitio web estático que presenta el modelo de negocio de PetStock." "HTML5, CSS, JavaScript"
            webApplication = container "Web Application" "Permite gestionar catálogo, inventario, ventas, compras, caja y reportes." "Vue, PrimeVue"
            restfulApi = container "RESTful API" "Expone los servicios de negocio de PetStock mediante endpoints REST." "ASP.NET Core, Entity Framework Core" {
                iamController = component "Identity & Access Controller" "Registro de usuarios e inicio de sesión." "ASP.NET Core Controller"
                catalogController = component "Catalog & Supplier Controller" "Categorías, productos y proveedores." "ASP.NET Core Controller"
                purchasingController = component "Purchasing & Receiving Controller" "Órdenes de compra y recepción de mercadería." "ASP.NET Core Controller"
                inventoryController = component "Inventory & Stock Controller" "Stock de productos y alertas de stock." "ASP.NET Core Controller"
                salesController = component "Sales & Checkout Controller" "Ventas y pagos." "ASP.NET Core Controller"
                cashController = component "Cash Management Controller" "Turnos de caja y cuadres." "ASP.NET Core Controller"
                customerController = component "Customer Controller" "Clientes e historial de compras." "ASP.NET Core Controller"
                analyticsController = component "Business Analytics Controller" "Reportes del negocio." "ASP.NET Core Controller"
                profileController = component "Profile & Configuration Controller" "Preferencias del usuario." "ASP.NET Core Controller"
                authService = component "Auth Service" "Valida credenciales con BCrypt y genera y valida tokens JWT." "Application Service"
                repositories = component "Repositories" "Centralizan el acceso a datos de todos los bounded contexts." "Entity Framework Core"
            }
            database = container "Base de Datos" "Almacena productos, proveedores, compras, ventas, caja, clientes y usuarios." "MySQL / PostgreSQL" "Database"
        }

        exchangeRateApi = softwareSystem "ExchangeRate-API" "Servicio externo que publica el tipo de cambio entre monedas." "External"

        # System context relationships
        administrador -> petstock "Gestiona operaciones diarias de la tienda"
        visitante -> petstock "Consulta información del producto"
        petstock -> exchangeRateApi "Consulta el tipo de cambio PEN/USD" "HTTPS/JSON"

        # Container relationships
        administrador -> webApplication "Usa" "HTTPS"
        visitante -> landingPage "Visita" "HTTPS"
        landingPage -> webApplication "Redirige a" "HTTPS"
        webApplication -> restfulApi "Consume" "JSON/HTTPS"
        webApplication -> exchangeRateApi "Consulta el tipo de cambio PEN/USD" "HTTPS/JSON"
        restfulApi -> database "Lee y escribe" "SQL/TCP"

        # Component relationships
        webApplication -> iamController "Registra usuarios e inicia sesión" "JSON/HTTPS"
        webApplication -> catalogController "Consume" "JSON/HTTPS"
        webApplication -> purchasingController "Consume" "JSON/HTTPS"
        webApplication -> inventoryController "Consume" "JSON/HTTPS"
        webApplication -> salesController "Consume" "JSON/HTTPS"
        webApplication -> cashController "Consume" "JSON/HTTPS"
        webApplication -> customerController "Consume" "JSON/HTTPS"
        webApplication -> analyticsController "Consume" "JSON/HTTPS"
        webApplication -> profileController "Consume" "JSON/HTTPS"
        iamController -> authService "Valida credenciales y genera el token"
        iamController -> repositories "Usa"
        catalogController -> repositories "Usa"
        purchasingController -> repositories "Usa"
        inventoryController -> repositories "Usa"
        salesController -> repositories "Usa"
        cashController -> repositories "Usa"
        customerController -> repositories "Usa"
        analyticsController -> repositories "Usa"
        profileController -> repositories "Usa"
        repositories -> database "Lee y escribe" "SQL/TCP"
    }

    views {
        systemContext petstock "Context" {
            include *
            autoLayout lr
        }

        container petstock "Containers" {
            include *
            autoLayout lr
        }

        component restfulApi "Components" {
            include *
            autoLayout lr
        }

        styles {
            element "Database" {
                shape Cylinder
            }
            element "External" {
                background #999999
                color #ffffff
            }
        }
    }

}
