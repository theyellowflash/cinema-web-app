<%@ include file="WEB-INF/includes/top.jspf" %>
<%
    boolean failed = false;
    if ("POST".equals(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        if (csrf.equals(request.getParameter("csrf")) && username != null && password != null
                && MovieStore.validLogin(username, password)) {
            request.changeSessionId();
            session.setAttribute("admin", true);
            response.sendRedirect("admin.jsp");
            return;
        }
        failed = true;
    }
%>
<%@ include file="WEB-INF/includes/header.jspf" %>
<form class="container card mt-5" style="max-width: 24rem" method="post" action="login.jsp">
    <div class="card-body">
        <h3>Admin login</h3>
        <% if (failed) { %><p class="text-danger">Wrong username or password.</p><% } %>
        <input type="hidden" name="csrf" value="<%= csrf %>">
        <label for="username">Username</label>
        <input class="form-control" id="username" name="username" required>
        <label for="password">Password</label>
        <input class="form-control" id="password" name="password" type="password" required>
        <button class="btn btn-primary mt-3">Log in</button>
    </div>
</form>
</body>
</html>
