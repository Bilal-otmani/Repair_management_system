<%@tag description="Status Badge" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@attribute name="status" required="true" type="java.lang.Integer" %>
<%@attribute name="scope" required="false" type="java.lang.String" %>
<c:choose>
    <c:when test="${scope == 'device'}">
        <c:choose>
            <c:when test="${status == 1}">
                <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-amber-100 bg-amber-50 text-amber-700 text-[10px] font-bold uppercase tracking-wider">
                    <spring:message code="workshop.status.repairing" />
                </span>
            </c:when>
            <c:when test="${status == 2}">
                <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-emerald-100 bg-emerald-50 text-emerald-700 text-[10px] font-bold uppercase tracking-wider">
                    <spring:message code="workshop.status.fixed" />
                </span>
            </c:when>
            <c:when test="${status == 3}">
                <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-slate-200 bg-slate-100 text-slate-600 text-[10px] font-bold uppercase tracking-wider">
                    <spring:message code="workshop.status.notfixed" />
                </span>
            </c:when>
            <c:otherwise>
                <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-red-100 bg-red-50 text-red-600 text-[10px] font-bold uppercase tracking-wider">
                    <spring:message code="repair.status.pending" />
                </span>
            </c:otherwise>
        </c:choose>
    </c:when>
    <c:when test="${status == 1}">
        <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-emerald-100 bg-emerald-50 text-emerald-700 text-[10px] font-bold uppercase tracking-wider">
            <spring:message code="repair.status.completed" />
        </span>
    </c:when>
    <c:when test="${status == 2}">
        <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-slate-200 bg-slate-100 text-slate-600 text-[10px] font-bold uppercase tracking-wider">
            <spring:message code="repair.status.canceled" />
        </span>
    </c:when>
    <c:when test="${status == 3}">
        <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-indigo-100 bg-indigo-50 text-indigo-600 text-[10px] font-bold uppercase tracking-wider">
            <spring:message code="repair.status.delivered" />
        </span>
    </c:when>
    <c:otherwise>
        <span class="inline-flex items-center px-4 py-1.5 rounded-full border border-red-100 bg-red-50 text-red-600 text-[10px] font-bold uppercase tracking-wider">
            <spring:message code="repair.status.pending" />
        </span>
    </c:otherwise>
</c:choose>
