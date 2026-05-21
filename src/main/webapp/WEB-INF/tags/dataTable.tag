<%@tag description="DataTable Container Wrapper" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@attribute name="cssClass" required="false" %>
<div class="bg-white rounded-2xl border border-slate-200 overflow-hidden shadow-sm ${cssClass}">
    <div class="overflow-x-auto">
        <table class="w-full text-left border-collapse">
            <jsp:doBody />
        </table>
    </div>
</div>
