# Cinema Web App

A Java (JSP) and MySQL web app for browsing movies, reading and posting reviews, and managing listings. I first built it in 2018 for a web development module at Singapore Polytechnic.

## Features

- Browse movies and filter them by genre
- See each movie's cast, showtimes and reviews, and post a review
- Admin area to add, edit and delete movies, posters and genres

## Security

The 2018 version was open to SQL injection and had passwords in the code. I reworked it with AI help in 2026:

- Every query uses bound parameters
- Passwords are stored as salted PBKDF2 hashes
- User text is escaped, which prevents script injection
- Admin pages check the login, and forms that change data need a session token
- Posters are checked to be real images and saved under the movie's id
- Database settings come from environment variables

## Setup

Needs Java 17+, Tomcat 10.1 and MySQL or MariaDB.

1. Run `database.sql`.
2. Create a database user with select, insert, update and delete rights on `spmovy`.
3. Compile the code and add the [MariaDB Java driver](https://mariadb.com/downloads/connectors/) to `web/WEB-INF/lib`:

   ```
   javac -d web/WEB-INF/classes src/*.java
   ```

4. Copy `web` to Tomcat's `webapps/ROOT`.
5. Set these variables, then start Tomcat:

   ```
   DB_URL=jdbc:mariadb://localhost:3306/spmovy
   DB_USER=your_user
   DB_PASSWORD=your_password
   ```

6. Create an admin password hash, then add the account:

   ```
   java -cp web/WEB-INF/classes cinema.Passwords
   ```

   ```sql
   insert into accounts values ('your_name', 'paste_the_hash_here');
   ```

## Limitations

- It lists showtimes but does not sell tickets.
- Login attempts are not rate limited, so it is not ready for public hosting.
- Uploaded posters are lost if the app is redeployed.

## Credits

Styling uses Bootswatch and jQuery, both under the MIT licence.
