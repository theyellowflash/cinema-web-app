<%@ include file="WEB-INF/includes/top.jspf" %>
<%@ include file="WEB-INF/includes/admin.jspf" %>
<%
    List<String> genres = MovieStore.genres();
    List<Movie> movies = new ArrayList<>();
    movies.add(new Movie()); // blank form for a new movie
    movies.addAll(MovieStore.list(null));
%>
<%@ include file="WEB-INF/includes/header.jspf" %>
<section class="scontainer">
    <% for (Movie movie : movies) { %>
    <div class="card mb-3 reallycool">
        <form class="card-body" method="post" action="savemovie.jsp" enctype="multipart/form-data">
            <h4><%= movie.id == 0 ? "New movie" : Html.esc(movie.title) %></h4>
            <input type="hidden" name="csrf" value="<%= csrf %>">
            <input type="hidden" name="id" value="<%= movie.id %>">
            <label>Title <input class="form-control" name="title" maxlength="64" value="<%= Html.esc(movie.title) %>" required></label>
            <label>Synopsis <textarea class="form-control" name="synopsis" rows="5" required><%= Html.esc(movie.synopsis) %></textarea></label>
            <label>Duration (mins) <input class="form-control" name="duration" type="number" min="1" max="999" value="<%= movie.id == 0 ? "" : movie.duration %>" required></label>
            <label>Release date <input class="form-control" name="releaseDate" type="date" value="<%= Html.esc(movie.releaseDate) %>" required></label>
            <label>Poster <input class="form-control-file" name="poster" type="file" accept="image/jpeg,image/png"></label>
            <% for (String genre : genres) { %>
            <label class="mr-2"><input type="checkbox" name="genre" value="<%= Html.esc(genre) %>" <%= movie.genres.contains(genre) ? "checked" : "" %>> <%= Html.esc(genre) %></label>
            <% } %>
            <button class="btn btn-primary btn-block">Save</button>
        </form>
        <% if (movie.id != 0) { %>
        <form class="card-footer" method="post" action="deletemovie.jsp">
            <input type="hidden" name="csrf" value="<%= csrf %>">
            <input type="hidden" name="id" value="<%= movie.id %>">
            <button class="btn btn-danger btn-block">Delete</button>
        </form>
        <% } %>
    </div>
    <% } %>
</section>
</body>
</html>
