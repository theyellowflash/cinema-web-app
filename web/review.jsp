<%@ include file="WEB-INF/includes/top.jspf" %>
<%@ include file="WEB-INF/includes/post.jspf" %>
<%
    int id;
    int rating;
    try {
        id = Integer.parseInt(request.getParameter("id"));
        rating = Integer.parseInt(request.getParameter("rating"));
    } catch (NumberFormatException e) {
        response.sendError(400);
        return;
    }
    String name = request.getParameter("name");
    String comments = request.getParameter("comments");
    if (rating < 1 || rating > 5 || name == null || name.isBlank() || name.length() > 50
            || comments == null || comments.isBlank() || comments.length() > 2000) {
        response.sendError(400);
        return;
    }
    MovieStore.addReview(id, name, rating, comments);
    response.sendRedirect("movie.jsp?id=" + id);
%>
