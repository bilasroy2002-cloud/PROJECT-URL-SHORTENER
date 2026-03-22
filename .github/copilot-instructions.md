<!-- Use this file to provide workspace-specific custom instructions to Copilot. For more details, visit https://code.visualstudio.com/docs/copilot/copilot-customization#_use-a-githubcopilotinstructionsmd-file -->

- [x] Verify that the copilot-instructions.md file in the .github directory is created.
- [x] Clarify Project Requirements
- [x] Scaffold the Project
- [x] Customize the Project
- [x] Install Required Extensions
- [x] Compile the Project
- [x] Create and Run Task
- [x] Launch the Project
- [x] Ensure Documentation is Complete

## Project: URL Shortener (Java Spring Boot + MySQL)

### Technology Stack:
- **Frontend/API**: Java Spring Boot
- **Database**: MySQL
- **Build Tool**: Maven

### Setup Progress:
- Step 1: copilot-instructions.md file created ✓
- Step 2: Project scaffolding completed ✓
  - Folder structure created
  - pom.xml with Spring Boot 3.2, MySQL, JPA
  - Main application class (URLShortenerApplication.java)
  - Model (ShortUrl entity)
  - Repository (ShortUrlRepository)
  - Service (UrlShortenerService)
  - Controller (UrlController with REST APIs)
  - DTOs for requests and responses
  - Database configuration files
  - Unit tests
- Step 3: Maven installed and configured ✓
- Step 4: Project compiled successfully ✓
  - url-shortener-1.0.0.jar created
  - All dependencies resolved
  - Unit tests passed
- Step 5: VS Code tasks configured ✓
  - Maven: Build
  - Maven: Run Application
  - Maven: Run Tests
- Step 6: Application launched successfully ✓
  - Running on http://localhost:8080
  - H2 database console available
  - API endpoints functional
- Step 7: GitHub setup scripts created ✓
  - push-to-github.bat (Windows Batch)
  - push-to-github.ps1 (PowerShell)
  - GITHUB_SETUP_GUIDE.md (Complete documentation)

## Quick Start Guide

### Prerequisites:
- Java 21+ (already installed)
- Maven 3.9.6+ (already installed at C:\apache-maven-3.9.6)
- MySQL 8.0+ (install and create database)

### Setup MySQL:
```sql
CREATE DATABASE url_shortener;
```

### Update Database Connection:
Edit `src/main/resources/application.properties` with your MySQL credentials:
```properties
spring.datasource.username=your_username
spring.datasource.password=your_password
```

### Build the Project:
- Use VS Code Task: Press `Ctrl+Shift+B` and select "Maven: Build"
- Or run: `mvn clean install`

### Run the Application:
- Use VS Code Task: Press `Ctrl+Shift+B` and select "Maven: Run Application"
- Or run: `mvn spring-boot:run`

### Access the API:
- Base URL: http://localhost:8080
- API Documentation: See README.md for endpoint details

### Run Tests:
- Use VS Code Task: Press `Ctrl+Shift+B` and select "Maven: Run Tests"
- Or run: `mvn test`

### Push to GitHub:
- Double-click: `push-to-github.bat` (Windows)
- Or run: `powershell -ExecutionPolicy Bypass -File push-to-github.ps1`
- Follow the prompts for authentication
