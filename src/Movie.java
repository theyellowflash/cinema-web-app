package cinema;

import java.util.ArrayList;
import java.util.List;

public class Movie {
    public int id;
    public String title;
    public String synopsis;
    public int duration;
    public String releaseDate;
    public List<String> genres = new ArrayList<>();
    public List<String> actors = new ArrayList<>();
    public List<String> times = new ArrayList<>();
    public List<Review> reviews = new ArrayList<>();

    public static class Review {
        public String username;
        public int rating;
        public String comments;
    }
}
