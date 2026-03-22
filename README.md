# README: URL Shortener - Java Spring Boot Application

## Project Overview

This is a URL Shortener service similar to Bitly, built with Java Spring Boot and MySQL. It allows users to create short, memorable URLs that redirect to longer original URLs.

## Features

✅ Create short URLs from long URLs
✅ Redirect short URLs to original URLs
✅ Track click count for each short URL
✅ View URL information and statistics
✅ Update URL descriptions
✅ Delete short URLs
✅ URL expiration support
✅ Unique short code generation

## Technology Stack

- **Language**: Java 17
- **Framework**: Spring Boot 3.2.0
- **Database**: MySQL 8.0+
- **Build Tool**: Maven 3.6+
- **ORM**: Spring Data JPA / Hibernate

## Prerequisites

- Java 17 or higher
- Maven 3.6 or higher
- MySQL 8.0 or higher
- Git (optional)

## Database Setup

### Create the Database

```sql
CREATE DATABASE url_shortener;
```

### Tables

The application uses Hibernate to auto-create tables. On first run, it will create:

- `urls` table with columns: id, short_code, original_url, created_at, expires_at, click_count, description

## Installation & Setup

### 1. Clone or Download the Project

```bash
cd "c:\Users\bilas\Downloads\New folder"
```

### 2. Update MySQL Configuration

Edit `src/main/resources/application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/url_shortener?useSSL=false&serverTimezone=UTC
spring.datasource.username=<your_mysql_username>
spring.datasource.password=<your_mysql_password>
```

### 3. Build the Project

```bash
mvn clean install
```

### 4. Run the Application

```bash
mvn spring-boot:run
```

The application will start on `http://localhost:8080`

## API Endpoints

### Create a Short URL

**POST** `/api/shorten`

Request:
```json
{
  "originalUrl": "https://www.example.com/very/long/url",
  "description": "My awesome link"
}
```

Response:
```json
{
  "id": 1,
  "shortCode": "abc123",
  "shortUrl": "http://localhost:8080/abc123",
  "originalUrl": "https://www.example.com/very/long/url",
  "createdAt": "2024-03-22T10:30:00",
  "expiresAt": null,
  "clickCount": 0,
  "description": "My awesome link"
}
```

### Get URL Information

**GET** `/api/info/{shortCode}`

Example: `GET /api/info/abc123`

Response: (Same as above)

### Update URL Description

**PUT** `/api/info/{shortCode}`

Request:
```json
{
  "description": "Updated description"
}
```

Response: (Updated URL object)

### Delete a Short URL

**DELETE** `/api/{shortCode}`

Example: `DELETE /api/abc123`

### Redirect to Original URL

**GET** `/{shortCode}`

Example: `GET /abc123` - Redirects to the original URL and increments click count

## Project Structure

```
url-shortener/
├── src/
│   ├── main/
│   │   ├── java/com/urlshortener/
│   │   │   ├── URLShortenerApplication.java      # Main Spring Boot app
│   │   │   ├── controller/
│   │   │   │   └── UrlController.java            # REST API endpoints
│   │   │   ├── service/
│   │   │   │   └── UrlShortenerService.java      # Business logic
│   │   │   ├── repository/
│   │   │   │   └── ShortUrlRepository.java       # Database access
│   │   │   ├── model/
│   │   │   │   └── ShortUrl.java                 # Entity/Domain model
│   │   │   ├── dto/
│   │   │   │   ├── CreateUrlRequest.java         # Request DTO
│   │   │   │   └── UrlResponse.java              # Response DTO
│   │   │   └── config/                            # Configuration classes
│   │   └── resources/
│   │       ├── application.properties             # Main config
│   │       └── application-test.properties        # Test config
│   └── test/
│       └── java/com/urlshortener/
├── pom.xml                                        # Maven configuration
└── README.md                                      # This file
```

## Testing

### Run Tests

```bash
mvn test
```

### Test with cURL

```bash
# Create a short URL
curl -X POST http://localhost:8080/api/shorten \
  -H "Content-Type: application/json" \
  -d '{"originalUrl":"https://www.google.com","description":"Google"}'

# Get URL info
curl http://localhost:8080/api/info/abc123

# Access short URL (redirect)
curl -L http://localhost:8080/abc123

# Delete URL
curl -X DELETE http://localhost:8080/api/abc123
```

## Configuration

### MySQL Connection

Update in `application.properties`:
- `spring.datasource.url`: Database URL
- `spring.datasource.username`: DB username
- `spring.datasource.password`: DB password

### Server Port

Default: `8080`

To change: Add `server.port=<new_port>` in `application.properties`

## Troubleshooting

### Connection refused error
- Ensure MySQL is running
- Verify database URL and credentials in `application.properties`
- Check MySQL port (default: 3306)

### Port already in use
```bash
# Change port in application.properties or use:
mvn spring-boot:run -Dspring-boot.run.arguments="--server.port=9090"
```

### Build fails
```bash
mvn clean install -DskipTests
```

## Future Enhancements

- [ ] User authentication & authorization
- [ ] Custom short codes
- [ ] Analytics dashboard
- [ ] URL QR code generation
- [ ] API rate limiting
- [ ] Caching with Redis
- [ ] URL batch operations
- [ ] Frontend UI

## Developer Guide

### Adding a New Endpoint

1. Add method in `UrlController.java`
2. Add business logic in `UrlShortenerService.java`
3. Create DTO classes as needed
4. Add tests in `/src/test/java`

### Database Changes

1. Modify `ShortUrl.java` entity
2. Hibernate will auto-update schema (if `ddl-auto=update`)
3. Run tests to verify

## Contributing

This is a sample project. Feel free to modify and extend it!

## License

MIT License - Feel free to use for personal or commercial projects

## Support

For issues or questions, refer to Spring Boot documentation:
- https://spring.io/projects/spring-boot
- https://spring.io/projects/spring-data-jpa
