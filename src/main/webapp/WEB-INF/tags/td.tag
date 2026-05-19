<%@tag description="Table Data Cell" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@attribute name="align" required="false" description="center, right" %>
<%@attribute name="cssClass" required="false" %>
<td class="px-8 py-6 ${align == 'center' ? 'text-center' : (align == 'right' ? 'text-right' : '')} ${cssClass}">
    <jsp:doBody />
</td>
