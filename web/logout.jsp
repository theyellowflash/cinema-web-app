<%@ include file="WEB-INF/includes/top.jspf" %>
<%@ include file="WEB-INF/includes/post.jspf" %>
<%
    session.invalidate();
    response.sendRedirect("index.jsp");
%>
