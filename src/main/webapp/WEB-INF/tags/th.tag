<%@tag description="Table Header Cell with Sorting" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@attribute name="label" required="true" %>
<%@attribute name="align" required="false" description="center, right" %>
<%@attribute name="sortProp" required="false" description="The property to sort by" %>
<%@attribute name="currentSort" required="false" %>
<%@attribute name="currentDir" required="false" %>
<%@attribute name="query" required="false" %>
<%@attribute name="status" required="false" %>

<th class="px-8 py-5 text-xs font-bold text-slate-500 uppercase tracking-wider ${align == 'center' ? 'text-center' : (align == 'right' ? 'text-right' : '')}">
    <c:choose>
        <c:when test="${not empty sortProp}">
            <a href="?query=${not empty query ? query : ''}&status=${not empty status ? status : ''}&sort=${sortProp},${currentSort == sortProp && currentDir == 'desc' ? 'asc' : 'desc'}"
               class="flex items-center ${align == 'center' ? 'justify-center' : (align == 'right' ? 'justify-end' : '')} space-x-1 group hover:text-red-600 transition-colors cursor-pointer">
                <span>${label}</span>
                <c:choose>
                    <c:when test="${currentSort == sortProp && currentDir == 'asc'}">
                        <svg class="w-3 h-3 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M5 15l7-7 7 7"></path></svg>
                    </c:when>
                    <c:otherwise>
                        <svg class="w-3 h-3 ${currentSort == sortProp ? 'text-red-600' : 'text-slate-300 group-hover:text-red-400'}" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M19 9l-7 7-7-7"></path></svg>
                    </c:otherwise>
                </c:choose>
            </a>
        </c:when>
        <c:otherwise>
            ${label}
        </c:otherwise>
    </c:choose>
</th>
