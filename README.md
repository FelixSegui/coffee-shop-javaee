# Coffee Ordering & Farm Tipping System (Java EE)

A web shop for ordering coffee where customers can add a **tip that goes straight to the farm** that grew the beans. Built as a multi-module Java EE application with an EJB business layer, JPA persistence against SQL Server, a JSP/Servlet web front end and a separate REST API with its own client.

Group project (IS project) in the course SYSA14 at Lund University (spring 2024), five students, built in about four weeks.

## Features

- Browse products and see a **top-sellers list** on the start page
- **Shopping cart** with add, update and clear
- **Checkout with a tip** to the coffee farm; the farm's total tips are updated on every order, with a confirmation dialog
- **Order history** per customer, grouped by category, with a detail view for each order
- **REST API** (`/RestServlet/*`) for products and resellers (GET, POST, PUT), used by a separate web client for reseller management (CRUD)
- Local weather widget using the OpenWeatherMap API

## Architecture

```
TippingSystemEAR
├── TippingSystemEJBProject        Business layer
│   ├── ics.ejb.tippingSystem      JPA entities: Customer, Order, OrderProduct, Product, Farm, Reseller, Cart
│   ├── ...facade                  Facade session bean: single entry point for the web tier
│   └── ics.eao.tippingSystem      Entity Access Objects (one per entity, local interfaces)
└── TippingSystemEJBWebProject     Web tier
    ├── TippingSystemServlet       Controller for the shop pages (JSP)
    └── RestServlet                REST endpoints (JSON)

RestClientTippingSystemEAR
└── TippingSystemRestClient_Project   Standalone web client that consumes the REST API
```

**Tech:** Java EE / Jakarta EE (EJB 3, JPA with Hibernate), Servlets and JSP, JavaScript (jQuery/AJAX), SQL Server, WildFly 31, Eclipse Enterprise.

## My contribution

I made 70 of the 179 commits, more than anyone else in the team. My main areas:

- The **tipping flow**: adding a tip at checkout and updating the farm's tip total when the order is created
- **Cart** logic (add, update, clear) and the order and checkout pages
- **Order history** page with categories and a detail view
- The **top-sellers** list on the start page
- Facade and EAO methods for orders, products and farms

Written by hand in 2024, essentially without AI assistance.

## Running it locally

1. Install **WildFly 31** and **Eclipse IDE for Enterprise Java**, and import all projects into one workspace.
2. Create a SQL Server database and register it in WildFly as the datasource `java:jboss/datasources/jdbc/dsLabs` (see `TippingSystemEJBProject/ejbModule/META-INF/persistence.xml`).
3. To use the weather widget, replace `YOUR_OPENWEATHERMAP_API_KEY` in `TippingSystemEJBWebProject/src/main/webapp/js/RestClientWeather.js` with your own key.
4. Deploy `TippingSystemEAR` (and optionally `RestClientTippingSystemEAR`) to WildFly, then open
   `http://localhost:8080/TippingSystemEJBWebProject/`.

The REST API is served at `http://localhost:8080/TippingSystemEJBWebProject/RestServlet/`.
