package ma.aabs.repair_management_system.repair.exception;

import lombok.extern.slf4j.Slf4j;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.servlet.ModelAndView;
import org.springframework.web.servlet.resource.NoResourceFoundException;

import java.util.Map;

@ControllerAdvice
@Slf4j
public class GlobalExceptionHandler {

    @ExceptionHandler(ResourceNotFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public ModelAndView handleNotFound(ResourceNotFoundException ex) {
        log.error("Resource not found: {}", ex.getMessage());
        ModelAndView mav = new ModelAndView("errors/404");
        mav.addObject("message", ex.getMessage());
        return mav;
    }

    @ExceptionHandler(NoResourceFoundException.class)
    @ResponseStatus(HttpStatus.NOT_FOUND)
    public ModelAndView handlePageNotFound(NoResourceFoundException ex) {
        log.error("Not found: {}", ex.getMessage());
        ModelAndView mav = new ModelAndView("errors/404");
        mav.addObject("message", ex.getMessage());
        return mav;
    }

    @ExceptionHandler(ValidationException.class)
    @ResponseStatus(HttpStatus.BAD_REQUEST)
    public ModelAndView handleValidation(ValidationException ex) {
        log.error("Validation error: {}", ex.getMessage());
        ModelAndView mav = new ModelAndView("errors/400");
        mav.addObject("message", ex.getMessage());
        return mav;
    }

    @ExceptionHandler(PaymentValidationException.class)
    @ResponseStatus(HttpStatus.BAD_REQUEST)
    public ResponseEntity<Map<String, String>> handlePaymentValidation(PaymentValidationException ex) {
        log.error("Payment validation error: {}", ex.getMessage());
        return ResponseEntity.badRequest().body(Map.of("message", ex.getMessage()));
    }

    @ExceptionHandler(PdfGenerationException.class)
    @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
    public ModelAndView handlePdfError(PdfGenerationException ex) {
        log.error("PDF Generation error: {}", ex.getMessage(), ex.getCause());
        ModelAndView mav = new ModelAndView("errors/500");
        mav.addObject("title", "Document Error");
        mav.addObject("message", "We encountered an issue while generating your PDF. Please try again later.");
        return mav;
    }

    @ExceptionHandler(Exception.class)
    @ResponseStatus(HttpStatus.INTERNAL_SERVER_ERROR)
    public ModelAndView handleGeneralError(Exception ex) {
        log.error("Unhandled exception occurred", ex);
        ModelAndView mav = new ModelAndView("errors/500");
        mav.addObject("title", "Unexpected Error");
        mav.addObject("message", "Something went wrong on our end.");
        return mav;
    }
}
