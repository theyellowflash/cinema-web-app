<%@ include file="WEB-INF/includes/top.jspf" %>
<%@ include file="WEB-INF/includes/admin.jspf" %>
<%@ include file="WEB-INF/includes/post.jspf" %>
<%
    try {
        MovieStore.delete(Integer.parseInt(request.getParameter("id")));
    } catch (NumberFormatException e) {
        response.sendError(400);
        return;
    }
    response.sendRedirect("admin.jsp");
%>
