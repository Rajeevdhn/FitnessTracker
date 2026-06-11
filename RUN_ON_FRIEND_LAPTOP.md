# Run Fitness Tracker On Another Laptop

## What to Copy

Copy this folder to your friend's laptop:

```text
FitnessTracker
```

You can send `FitnessTracker.zip` if it contains the same project, then extract it.

## Required Software

Install these on your friend's laptop:

1. Java JDK 11 or newer
2. Gradle
3. MySQL Server

Check from Command Prompt or PowerShell:

```powershell
java -version
gradle -version
mysql --version
```

## Database Setup

Open MySQL and run the schema file:

```powershell
mysql -u root -p < schema.sql
```

The project reads database settings from environment variables:

```powershell
$env:DB_HOST="localhost"
$env:DB_PORT="3306"
$env:DB_NAME="fitness_tracker_db"
$env:DB_USER="root"
$env:DB_PASSWORD="your_mysql_password"
```

Replace `your_mysql_password` with your friend's MySQL root password.

## Run The App

From inside the `FitnessTracker` folder:

```powershell
gradle run
```

Then open:

```text
http://localhost:8080/
```

## If Port 8080 Is Busy

Run it on another port:

```powershell
$env:PORT="9090"
gradle run
```

Then open:

```text
http://localhost:9090/
```

## Static Landing Page Only

If you only want to show the simple landing page, open this file directly in a browser:

```text
Index.html
```

That page does not need Java, Gradle, or MySQL.
