<%@ include file="WEB-INF/includes/top.jspf" %>
<%
    Movie movie = null;
    try {
        movie = MovieStore.find(Integer.parseInt(request.getParameter("id")));
    } catch (NumberFormatException e) {
        // Not a number: handled as "not found" below.
    }
    if (movie == null) {
        response.sendError(404);
        return;
    }
%>
<%@ include file="WEB-INF/includes/header.jspf" %>
<section class="container moviedetails">
    <div class="card mb-3 deepmoviebox">
        <h2 class="card-header"><%= Html.esc(movie.title) %></h2>
        <div class="card-body deepmovieimg">
            <img src="movieimg/<%= movie.id %>.jpg" onerror="this.onerror=null;this.src='poster.svg'" alt="">
        </div>
        <p class="card-body"><%= Html.esc(movie.synopsis) %></p>
        <ul class="list-group list-group-flush">
            <li class="list-group-item"><strong>Genres:</strong> <%= Html.esc(String.join(", ", movie.genres)) %></li>
            <li class="list-group-item"><strong>Cast:</strong> <%= Html.esc(String.join(", ", movie.actors)) %></li>
            <li class="list-group-item"><strong>Duration:</strong> <%= movie.duration %> mins</li>
            <li class="list-group-item"><strong>Release date:</strong> <%= Html.esc(movie.releaseDate) %></li>
            <li class="list-group-item"><strong>Showing:</strong> <%= Html.esc(String.join(", ", movie.times)) %></li>
        </ul>
    </div>
    <form class="card mb-3 review" method="post" action="review.jsp">
        <h3 class="card-header">Review</h3>
        <div class="card-body">
            <input type="hidden" name="csrf" value="<%= csrf %>">
            <input type="hidden" name="id" value="<%= movie.id %>">
            <label for="name">Nickname</label>
            <input class="form-control" id="name" name="name" maxlength="50" required>
            <label for="ratings">Rating: <output id="show">3</output></label>
            <input id="ratings" name="rating" type="range" min="1" max="5" value="3" oninput="show.value = value">
            <label for="comments">Comments</label>
            <textarea class="form-control" id="comments" name="comments" rows="6" maxlength="2000" required></textarea>
            <button class="btn btn-primary mt-3">Submit</button>
        </div>
    </form>
    <% for (Movie.Review review : movie.reviews) { %>
    <div class="commented card mb-3">
        <h4 class="card-header"><%= Html.esc(review.username) %></h4>
        <div class="card-body">
            <h5><%= review.rating %> / 5</h5>
            <p><%= Html.esc(review.comments) %></p>
        </div>
    </div>
    <% } %>
</section>
</body>
</html>
