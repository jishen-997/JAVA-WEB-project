package filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebFilter("*.jsp")
public class JspRedirectFilter implements Filter {
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        String requestURI = req.getRequestURI();
        
        // 如果是直接访问功能页面，重定向到对应的Servlet
        if (requestURI.endsWith("/diet.jsp")) {
            String foodId = req.getParameter("foodId");
            if (foodId != null && !foodId.trim().isEmpty()) {
                res.sendRedirect(req.getContextPath() + "/diet?foodId=" + foodId);
            } else {
                res.sendRedirect(req.getContextPath() + "/diet");
            }
            return;
        } else if (requestURI.endsWith("/food.jsp")) {
            res.sendRedirect(req.getContextPath() + "/food");
            return;
        } else if (requestURI.endsWith("/profile.jsp")) {
            res.sendRedirect(req.getContextPath() + "/updateProfile");
            return;
        }
        
        // 对于其他JSP页面，继续执行
        chain.doFilter(request, response);
    }
}