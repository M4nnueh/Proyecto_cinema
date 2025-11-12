<%
    HttpSession ses = request.getSession(false);

    if (ses != null) {
        ses.invalidate();
    }

    response.sendRedirect("index.jsp");
%>
