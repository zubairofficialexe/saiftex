# Saif Textiles Web App

A responsive Java web application for **Saif Textiles**, built with:

- OpenJDK 21
- Maven 3.9.14
- Apache Tomcat 11.0.21
- Jakarta Servlet 6.1 / JSP 4.0
- Bootstrap 5.3.8

## What this project does

- Mobile-friendly textile business website
- Inquiry form for yarn and monthly-volume requests
- Admin dashboard for viewing inquiries
- CSV export from the dashboard
- Responsive layout for phones, tablets, and desktops

## Project structure

- `src/main/webapp/index.jsp` — public website
- `src/main/webapp/admin.jsp` — admin login + dashboard
- `src/main/java/.../InquiryServlet.java` — saves inquiries
- `src/main/java/.../AdminServlet.java` — dashboard, login, export
- `src/main/java/.../InquiryRepository.java` — in-memory storage

## Run locally

```bash
mvn clean package
```

This creates:

```bash
target/saif-textiles.war
```

Copy the WAR to your Tomcat `webapps/` folder and start Tomcat.

## Admin login

Default password:

```text
saif2024
```

Change it in `AdminServlet.java` before production use.

## Important note

This version stores inquiries in memory. They remain available while Tomcat is running, but they will reset after a server restart. For production, connect the repository to MySQL, PostgreSQL, or another database.
