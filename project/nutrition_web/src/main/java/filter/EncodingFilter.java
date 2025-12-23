package filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebFilter("/*")
public class EncodingFilter implements Filter {
    
	@Override
	public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
	        throws IOException, ServletException {
	    
	    HttpServletRequest req = (HttpServletRequest) request;
	    HttpServletResponse res = (HttpServletResponse) response;
	    
	    // 记录请求
	    System.out.println("🔗 过滤器: 请求URI = " + req.getRequestURI() + 
	                      ", 请求方法 = " + req.getMethod());
	    
	    // 设置字符编码
	    req.setCharacterEncoding("UTF-8");
	    res.setCharacterEncoding("UTF-8");
	    res.setContentType("text/html;charset=UTF-8");
	    
	    // 继续执行过滤器链
	    chain.doFilter(req, res);
	    
	    System.out.println("🔗 过滤器: 请求完成 " + req.getRequestURI());
	}
}