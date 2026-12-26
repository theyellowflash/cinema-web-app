package cinema;

public final class Html {
    private Html() {}

    /** Escapes text so that user input is shown as text and never runs as HTML or script. */
    public static String esc(Object value) {
        return value == null ? "" : value.toString()
                .replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\"", "&quot;").replace("'", "&#39;");
    }
}
