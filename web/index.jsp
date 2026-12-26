<%@ include file="WEB-INF/includes/top.jspf" %>
<%
    String genre = request.getParameter("genre");
    List<Movie> movies = MovieStore.list(genre);
%>
<%@ include file="WEB-INF/includes/header.jspf" %>
<section class="container moviedetails">
    <div class="card text-white bg-success mb-3 filtercard">
        <div class="card-header">FILTER BY GENRE</div>
        <form class="card-body" method="get" action="index.jsp">
            <% for (String name : MovieStore.genres()) { %>
            <button class="btn btn-secondary genre" name="genre" value="<%= Html.esc(name) %>"><%= Html.esc(name) %></button>
            <% } %>
            <a class="btn btn-secondary genre" href="index.jsp">All</a>
        </form>
    </div>
    <% for (Movie movie : movies) { %>
    <a class="movies" href="movie.jsp?id=<%= movie.id %>">
        <img src="movieimg/<%= movie.id %>.jpg" onerror="this.onerror=null;this.src='poster.svg'" alt="">
        <h4><%= Html.esc(movie.title) %></h4>
        <p><%= movie.duration %> mins</p>
    </a>
    <% } %>
    <% if (movies.isEmpty()) { %><p>No movies found.</p><% } %>
</section>
</body>
</html>
