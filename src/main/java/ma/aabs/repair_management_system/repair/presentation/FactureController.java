package ma.aabs.repair_management_system.repair.presentation;

import lombok.RequiredArgsConstructor;
import ma.aabs.repair_management_system.repair.exception.ResourceNotFoundException;
import ma.aabs.repair_management_system.repair.service.facade.FactureService;
import ma.aabs.repair_management_system.repair.service.facade.PdfService;
import org.springframework.http.ContentDisposition;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.ModelAndView;

@RestController
@RequestMapping("/dashboard/factures")
@RequiredArgsConstructor
public class FactureController {

    private final FactureService factureService;
    private final PdfService pdfService;

    @GetMapping("/pdf/{repairId}")
    public ResponseEntity<byte[]> getFacturePdf(@PathVariable String repairId) {
        byte[] pdf = pdfService.generateInvoicePdf(repairId);
        HttpHeaders headers = new HttpHeaders();
        headers.setContentType(MediaType.APPLICATION_PDF);
        headers.setContentDisposition(ContentDisposition.inline().filename("invoice-" + repairId + ".pdf").build());
        return ResponseEntity.ok().headers(headers).body(pdf);
    }

    @GetMapping("/repair/{repairId}")
    public ModelAndView viewFactureByRepair(@PathVariable String repairId) {
        var facture = factureService.findByRepairId(repairId)
                .orElseThrow(() -> new ResourceNotFoundException("Facture for repair " + repairId + " not found."));

        ModelAndView mav = new ModelAndView("dashboard/factures/view");
        mav.addObject("facture", facture);
        return mav;
    }
}
