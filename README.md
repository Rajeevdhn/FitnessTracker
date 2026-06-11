# Fitness Tracker

A Java web application for registering users, maintaining fitness profiles, and tracking workout sessions. The app runs on embedded Tomcat and uses MySQL for storage.

## Requirements

- Java JDK 11 or newer
- Gradle
- MySQL Server

## Database Setup

Create the database and tables:

```powershell
mysql -u root -p < schema.sql
```

## Configuration

Set these environment variables before running the app:

```powershell
$env:DB_HOST="localhost"
$env:DB_PORT="3306"
$env:DB_NAME="fitness_tracker_db"
$env:DB_USER="root"
$env:DB_PASSWORD="your_mysql_password"
```

If you do not set them, the app defaults to:

- `DB_HOST=localhost`
- `DB_PORT=3306`
- `DB_NAME=fitness_tracker_db`
- `DB_USER=root`
- blank database password

## Run

```powershell
gradle run
```

Open:

```text
http://localhost:8080/
```

To use a different web port:

```powershell
$env:PORT="9090"
gradle run
```
