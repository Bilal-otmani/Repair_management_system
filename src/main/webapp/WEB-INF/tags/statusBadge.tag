<%@tag description="Status Badge" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@attribute name="status" required="true" type="java.lang.Integer" %>
<c:choose>
    <c:when test="${status == 1}">
        <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-emerald-100 bg-emerald-50 text-emerald-700 text-[10px] font-bold uppercase tracking-wider">
            Completed
        </span>
    </c:when>
    <c:when test="${status == 2}">
        <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-slate-200 bg-slate-100 text-slate-600 text-[10px] font-bold uppercase tracking-wider">
            Canceled
        </span>
    </c:when>
    <c:otherwise>
        <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-red-100 bg-red-50 text-red-600 text-[10px] font-bold uppercase tracking-wider">
            Pending
        </span>
    </c:otherwise>
</c:choose>
