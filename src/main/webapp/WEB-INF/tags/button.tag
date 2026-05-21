<%@tag description="Standard Button" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@attribute name="variant" required="false" description="primary, secondary, ghost, dark" %>
<%@attribute name="type" required="false" %>
<%@attribute name="href" required="false" %>
<%@attribute name="cssClass" required="false" %>
<%@attribute name="onclick" required="false" %>
<%@attribute name="id" required="false" %>

<c:set var="baseClasses" value="px-8 py-3 rounded-xl font-bold uppercase tracking-widest text-xs transition-all flex items-center justify-center whitespace-nowrap active:scale-95" />
<c:set var="variantClasses">
    <c:choose>
        <c:when test="${variant == 'secondary'}">bg-slate-100 text-slate-600 hover:bg-slate-200</c:when>
        <c:when test="${variant == 'ghost'}">text-slate-400 hover:text-red-600</c:when>
        <c:when test="${variant == 'dark'}">bg-slate-900 text-white hover:bg-red-600 shadow-lg shadow-slate-200</c:when>
        <c:otherwise>bg-red-600 text-white hover:bg-red-700 shadow-lg shadow-red-100</c:otherwise>
    </c:choose>
</c:set>

<c:choose>
    <c:when test="${not empty href}">
        <a href="${href}" id="${id}" class="${baseClasses} ${variantClasses} ${cssClass}" onclick="${onclick}">
            <jsp:doBody />
        </a>
    </c:when>
    <c:otherwise>
        <button type="${not empty type ? type : 'button'}" id="${id}" class="${baseClasses} ${variantClasses} ${cssClass}" onclick="${onclick}">
            <jsp:doBody />
        </button>
    </c:otherwise>
</c:choose>
