package cinema;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/** All SQL lives here. Every value is a bound parameter, so input can never change a query. */
public final class MovieStore {
    private MovieStore() {}

    /** Lists movies, optionally only those in one genre (null for all). */
    public static List<Movie> list(String genre) throws SQLException {
        String sql = "select m.* from movie m";
        if (genre != null) {
            sql += " join genremovie gm on gm.movieID = m.movieID join genre g on g.genreID = gm.genreID where g.genreTitle = ?";
        }
        try (Connection con = Db.connect(); PreparedStatement ps = con.prepareStatement(sql + " order by m.movieTitle")) {
            if (genre != null) ps.setString(1, genre);
            List<Movie> movies = new ArrayList<>();
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) movies.add(read(rs));
            }
            for (Movie movie : movies) movie.genres = genresOf(con, movie.id);
            return movies;
        }
    }

    /** Loads one movie with its genres, actors, times and reviews, or null if it does not exist. */
    public static Movie find(int id) throws SQLException {
        try (Connection con = Db.connect(); PreparedStatement ps = con.prepareStatement("select * from movie where movieID = ?")) {
            ps.setInt(1, id);
            Movie movie;
            try (ResultSet rs = ps.executeQuery()) {
                if (!rs.next()) return null;
                movie = read(rs);
            }
            movie.genres = genresOf(con, id);
            movie.actors = strings(con, "select a.actorName from actor a join actorMovie am on am.actorID = a.actorID where am.movieID = ?", id);
            movie.times = strings(con, "select concat(movieDate, ' ', time_format(movieTime, '%H:%i')) from timeslots where movieID = ? order by movieDate, movieTime", id);
            try (PreparedStatement reviews = con.prepareStatement("select username, rating, comments from reviews where movieID = ?")) {
                reviews.setInt(1, id);
                try (ResultSet rs = reviews.executeQuery()) {
                    while (rs.next()) {
                        Movie.Review review = new Movie.Review();
                        review.username = rs.getString(1);
                        review.rating = rs.getInt(2);
                        review.comments = rs.getString(3);
                        movie.reviews.add(review);
                    }
                }
            }
            return movie;
        }
    }

    /** Creates the movie when id is 0, otherwise updates it. Returns its id. */
    public static int save(Movie movie) throws SQLException {
        try (Connection con = Db.connect()) {
            con.setAutoCommit(false);
            try {
                String sql = movie.id == 0
                        ? "insert into movie (movieTitle, sypnosis, duration, releasedate) values (?, ?, ?, ?)"
                        : "update movie set movieTitle = ?, sypnosis = ?, duration = ?, releasedate = ? where movieID = ?";
                try (PreparedStatement ps = con.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
                    ps.setString(1, movie.title);
                    ps.setString(2, movie.synopsis);
                    ps.setInt(3, movie.duration);
                    ps.setString(4, movie.releaseDate);
                    if (movie.id != 0) ps.setInt(5, movie.id);
                    ps.executeUpdate();
                    if (movie.id == 0) {
                        try (ResultSet keys = ps.getGeneratedKeys()) {
                            keys.next();
                            movie.id = keys.getInt(1);
                        }
                    }
                }
                update(con, "delete from genremovie where movieID = ?", movie.id);
                for (String genre : movie.genres) {
                    update(con, "insert into genremovie (genreID, movieID) select genreID, ? from genre where genreTitle = ?", movie.id, genre);
                }
                con.commit();
                return movie.id;
            } catch (SQLException e) {
                con.rollback();
                throw e;
            }
        }
    }

    public static void delete(int id) throws SQLException {
        run("delete from movie where movieID = ?", id);
    }

    public static void addReview(int movieId, String username, int rating, String comments) throws SQLException {
        run("insert into reviews (movieID, username, rating, comments) values (?, ?, ?, ?)", movieId, username, rating, comments);
    }

    public static List<String> genres() throws SQLException {
        try (Connection con = Db.connect()) {
            return strings(con, "select genreTitle from genre order by genreTitle");
        }
    }

    public static void addGenre(String title) throws SQLException {
        run("insert into genre (genreTitle) values (?)", title);
    }

    public static void deleteGenre(String title) throws SQLException {
        run("delete from genre where genreTitle = ?", title);
    }

    public static boolean validLogin(String username, String password) throws SQLException {
        try (Connection con = Db.connect()) {
            List<String> hashes = strings(con, "select passwordHash from accounts where username = ?", username);
            return !hashes.isEmpty() && Passwords.matches(password, hashes.get(0));
        }
    }

    private static Movie read(ResultSet rs) throws SQLException {
        Movie movie = new Movie();
        movie.id = rs.getInt("movieID");
        movie.title = rs.getString("movieTitle");
        movie.synopsis = rs.getString("sypnosis");
        movie.duration = rs.getInt("duration");
        movie.releaseDate = rs.getString("releasedate");
        return movie;
    }

    private static List<String> genresOf(Connection con, int movieId) throws SQLException {
        return strings(con, "select g.genreTitle from genre g join genremovie gm on gm.genreID = g.genreID where gm.movieID = ? order by g.genreTitle", movieId);
    }

    private static List<String> strings(Connection con, String sql, Object... values) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            for (int i = 0; i < values.length; i++) ps.setObject(i + 1, values[i]);
            List<String> found = new ArrayList<>();
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) found.add(rs.getString(1));
            }
            return found;
        }
    }

    private static void run(String sql, Object... values) throws SQLException {
        try (Connection con = Db.connect()) {
            update(con, sql, values);
        }
    }

    private static void update(Connection con, String sql, Object... values) throws SQLException {
        try (PreparedStatement ps = con.prepareStatement(sql)) {
            for (int i = 0; i < values.length; i++) ps.setObject(i + 1, values[i]);
            ps.executeUpdate();
        }
    }
}
