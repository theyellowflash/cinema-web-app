<%@ include file="WEB-INF/includes/top.jspf" %>
<%@ page import="java.awt.image.BufferedImage, java.io.File, java.time.LocalDate, java.time.format.DateTimeParseException, javax.imageio.ImageIO, jakarta.servlet.http.Part" %>
<%@ include file="WEB-INF/includes/admin.jspf" %>
<%@ include file="WEB-INF/includes/post.jspf" %>
<%
    Movie movie = new Movie();
    try {
        movie.id = Integer.parseInt(request.getParameter("id"));
        movie.duration = Integer.parseInt(request.getParameter("duration"));
        movie.releaseDate = LocalDate.parse(request.getParameter("releaseDate")).toString();
    } catch (NumberFormatException | DateTimeParseException e) {
        response.sendError(400);
        return;
    }
    movie.title = request.getParameter("title");
    movie.synopsis = request.getParameter("synopsis");
    if (movie.title == null || movie.title.isBlank() || movie.title.length() > 64 || movie.synopsis == null) {
        response.sendError(400);
        return;
    }
    String[] genres = request.getParameterValues("genre");
    if (genres != null) movie.genres = Arrays.asList(genres);

    // Read the poster as an image first, so nothing else can be uploaded.
    Part poster = request.getPart("poster");
    BufferedImage image = null;
    if (poster != null && poster.getSize() > 0) {
        image = ImageIO.read(poster.getInputStream());
        if (image == null) {
            response.sendError(400, "The poster must be a JPEG or PNG image");
            return;
        }
    }

    int id = MovieStore.save(movie);
    if (image != null) {
        // The file name is the movie's id, never text from the form.
        File folder = new File(application.getRealPath("/movieimg"));
        folder.mkdirs();
        BufferedImage rgb = new BufferedImage(image.getWidth(), image.getHeight(), BufferedImage.TYPE_INT_RGB);
        rgb.createGraphics().drawImage(image, 0, 0, null);
        ImageIO.write(rgb, "jpg", new File(folder, id + ".jpg"));
    }
    response.sendRedirect("admin.jsp");
%>
