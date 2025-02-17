package com.order.management;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.servlet.ModelAndView;

@ControllerAdvice
public class GlobalExceptionHandler {
	
	@ExceptionHandler(MethodArgumentNotValidException.class)
	@ResponseBody
	public ResponseEntity<String> handleValidationException(MethodArgumentNotValidException ex) {
		return ResponseEntity.badRequest().body("Validation error: " + ex.getMessage());
	}

    @ExceptionHandler(Exception.class)
    public ModelAndView handleException(Exception ex, Model model) {
        // Log the exception for debugging purposes (you can use SLF4J/Log4j for this)
        ex.printStackTrace();

        // Return the error view with a generic message
        ModelAndView mav = new ModelAndView();
        mav.addObject("errorMessage", "Something went wrong. Please try again later.");
        mav.setViewName("error"); // This is the name of your error JSP page (error.jsp)

        return mav;
    }
}


