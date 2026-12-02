workspace "PetStock" "C4 model of PetStock, by Nexora." {

    !impliedRelationships false

    model {
        administrador = person "Administrador de Tienda" "Dueño o administrador de una tienda de mascotas que gestiona catálogo, compras, inventario, ventas, caja y reportes."
        visitante = person "Visitante" "Persona interesada en conocer PetStock a través del Landing Page."

        petstock = softwareSystem "PetStock" "Permite gestionar catálogo, proveedores, compras, inventario, ventas, caja, clientes y reportes de una tienda de mascotas." {
            landingPage = container "Landing Page" "Sitio web estático que presenta el modelo de negocio de PetStock." "HTML5, CSS, JavaScript"
            webApplication = container "Web Application" "Permite gestionar catálogo, inventario, ventas, compras, caja y reportes." "Vue, PrimeVue"
            restfulApi = container "RESTful API" "Expone los servicios de negocio de PetStock mediante endpoints REST." "ASP.NET Core, Entity Framework Core"
            database = container "Base de Datos" "Almacena productos, proveedores, compras, ventas, caja, clientes y usuarios." "MySQL / PostgreSQL" "Database"
        }

        whatsapp = softwareSystem "WhatsApp Business API" "Servicio externo utilizado para el envío de solicitudes de reposición a proveedores." "External"
        exchangeRateApi = softwareSystem "ExchangeRate-API" "Servicio externo que publica el tipo de cambio entre monedas." "External"

        # System context relationships
        administrador -> petstock "Gestiona operaciones diarias de la tienda"
        visitante -> petstock "Consulta información del producto"
        petstock -> whatsapp "Envía solicitudes de reposición" "HTTPS/API"
        petstock -> exchangeRateApi "Consulta el tipo de cambio PEN/USD" "HTTPS/JSON"

        # Container relationships
        administrador -> webApplication "Usa" "HTTPS"
        visitante -> landingPage "Visita" "HTTPS"
        landingPage -> webApplication "Redirige a" "HTTPS"
        webApplication -> restfulApi "Consume" "JSON/HTTPS"
        webApplication -> exchangeRateApi "Consulta el tipo de cambio PEN/USD" "HTTPS/JSON"
        restfulApi -> database "Lee y escribe" "SQL/TCP"
        restfulApi -> whatsapp "Envía solicitudes" "HTTPS/API"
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
