package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;

public final class login_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html;charset=UTF-8");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <title>Login | GatePass</title>\n");
      out.write("\n");
      out.write("    <style>\n");
      out.write("        body {\n");
      out.write("            margin: 0;\n");
      out.write("            font-family: 'Segoe UI', sans-serif;\n");
      out.write("            background: #e9eff5;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .container {\n");
      out.write("            display: flex;\n");
      out.write("            height: 100vh;\n");
      out.write("        }\n");
      out.write("        .left-panel {\n");
      out.write("            flex: 65%;\n");
      out.write("            background: url('sageimage2.jpg') no-repeat center/cover;\n");
      out.write("            position: relative;\n");
      out.write("        }\n");
      out.write(".left-panel::after {\n");
      out.write("            content: \"\";\n");
      out.write("            position: absolute;\n");
      out.write("            inset: 0;\n");
      out.write("            background: rgba(0, 0, 0, 0.35);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("\n");
      out.write("        .right-panel {\n");
      out.write("            flex: 35%;\n");
      out.write("            background: #ffffffee;\n");
      out.write("            backdrop-filter: blur(8px);\n");
      out.write("            box-shadow: -5px 0 15px rgba(0,0,0,0.1);\n");
      out.write("            display: flex;\n");
      out.write("            flex-direction: column;\n");
      out.write("            align-items: center;\n");
      out.write("            justify-content: center;\n");
      out.write("            padding: 40px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .logo img {\n");
      out.write("            height: 90px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .university-name {\n");
      out.write("            margin-top: 12px;\n");
      out.write("            font-size: 20px;\n");
      out.write("            font-weight: 700;\n");
      out.write("            color: #333;\n");
      out.write("            text-align: center;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .address {\n");
      out.write("            font-size: 13px;\n");
      out.write("            color: #666;\n");
      out.write("            margin-top: 4px;\n");
      out.write("            margin-bottom: 20px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        h2 {\n");
      out.write("            margin-top: 10px;\n");
      out.write("            margin-bottom: 10px;\n");
      out.write("            color: #007BFF;\n");
      out.write("            font-size: 24px;\n");
      out.write("        }\n");
      out.write("        form {\n");
      out.write("            width: 100%;\n");
      out.write("            max-width: 320px;\n");
      out.write("        }\n");
      out.write("input[type=text], input[type=password], select {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 12px;\n");
      out.write("            margin: 12px 0;\n");
      out.write("            border-radius: 6px;\n");
      out.write("            border: 1px solid #b9c1cc;\n");
      out.write("            font-size: 15px;\n");
      out.write("            background: #f8f9fc;\n");
      out.write("            transition: 0.3s;\n");
      out.write("        }\n");
      out.write("        input:focus, select:focus {\n");
      out.write("            border-color: #007BFF;\n");
      out.write("            box-shadow: 0 0 5px rgba(0,123,255,0.4);\n");
      out.write("            outline: none;\n");
      out.write("        }\n");
      out.write("        input[type=submit] {\n");
      out.write("            width: 100%;\n");
      out.write("            padding: 12px;\n");
      out.write("            background: linear-gradient(45deg, #007BFF, #0056b3);\n");
      out.write("            color: white;\n");
      out.write("            border: none;\n");
      out.write("            border-radius: 6px;\n");
      out.write("            cursor: pointer;\n");
      out.write("            font-size: 16px;\n");
      out.write("            font-weight: 600;\n");
      out.write("            transition: 0.3s;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        input[type=submit]:hover {\n");
      out.write("            background: linear-gradient(45deg, #0056b3, #004099);\n");
      out.write("            transform: translateY(-2px);\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .links {\n");
      out.write("            margin-top: 18px;\n");
      out.write("            text-align: center;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .links a {\n");
      out.write("            color: #007BFF;\n");
      out.write("            text-decoration: none;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .links a:hover {\n");
      out.write("            text-decoration: underline;\n");
      out.write("        }\n");
      out.write("\n");
      out.write("        .error {\n");
      out.write("            margin-top: 12px;\n");
      out.write("            color: red;\n");
      out.write("            font-size: 14px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("\n");
      out.write("<body>\n");
      out.write("\n");
      out.write("<div class=\"container\">\n");
      out.write("\n");
      out.write("    <div class=\"left-panel\"></div>\n");
      out.write("\n");
      out.write("    <div class=\"right-panel\">\n");
      out.write("\n");
      out.write("        <div class=\"logo\">\n");
      out.write("            <img src=\"sage image11.jpg\" alt=\"SAGE Logo\" />\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <div class=\"university-name\">Sage University Indore</div>\n");
      out.write("        <div class=\"address\">Indore, Madhya Pradesh - 452020</div>\n");
      out.write("\n");
      out.write("        <h2>Sign In</h2>\n");
      out.write("\n");
      out.write("        <form action=\"LoginServlet\" method=\"post\">\n");
      out.write("            <input type=\"text\" name=\"id\" placeholder=\"User ID\" required />\n");
      out.write("            <input type=\"password\" name=\"password\" placeholder=\"Password\" required />\n");
      out.write("\n");
      out.write("            <select name=\"role\" required>\n");
      out.write("                <option value=\"\" disabled selected>Select Role</option>\n");
      out.write("                <option value=\"student\">Student</option>\n");
      out.write("                <option value=\"admin\">Admin</option>\n");
      out.write("            </select>\n");
      out.write("\n");
      out.write("            <input type=\"submit\" value=\"Sign In\" />\n");
      out.write("        </form>\n");
      out.write("\n");
      out.write("        <div class=\"links\">\n");
      out.write("            <a href=\"forget_Password.jsp\">Forgot Password?</a> |\n");
      out.write("            <a href=\"#\">Sign Up</a>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        <div class=\"error\">\n");
      out.write("            ");
      out.write((java.lang.String) org.apache.jasper.runtime.PageContextImpl.evaluateExpression("${errorMessage != null ? errorMessage : \"\"}", java.lang.String.class, (PageContext)_jspx_page_context, null));
      out.write("\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("</div>\n");
      out.write("\n");
      out.write("</body>\n");
      out.write("</html>\n");
    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
