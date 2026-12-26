<%@ include file="WEB-INF/includes/top.jspf" %>
<%@ include file="WEB-INF/includes/admin.jspf" %>
<%
    if ("POST".equals(request.getMethod())) {
        if (!csrf.equals(request.getParameter("csrf"))) {
            response.sendError(403);
            return;
        }
        String added = request.getParameter("add");
        String deleted = request.getParameter("delete");
        if (deleted != null) MovieStore.deleteGenre(deleted);
        else if (added != null && !added.isBlank() && added.length() <= 64) MovieStore.addGenre(added);
        response.sendRedirect("genres.jsp");
        return;
    }
%>
<%@ include file="WEB-INF/includes/header.jspf" %>
<section class="genrebody">
    <form class="card mt-4 mb-3 card-body" method="post">
        <input type="hidden" name="csrf" value="<%= csrf %>">
        <label>New genre <input class="form-control" name="add" maxlength="64" required></label>
        <button class="btn btn-success">Add</button>
    </form>
    <form class="card card-body" method="post">
        <input type="hidden" name="csrf" value="<%= csrf %>">
        <p>Select a genre to delete it.</p>
        <% for (String genre : MovieStore.genres()) { %>
        <button class="btn btn-secondary mb-2" name="delete" value="<%= Html.esc(genre) %>"><%= Html.esc(genre) %></button>
        <% } %>
    </form>
</section>
</body>
</html>
