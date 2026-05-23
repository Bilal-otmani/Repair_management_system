<%@tag description="Pagination Component" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@attribute name="page" required="true" type="org.springframework.data.domain.Page" %>
<%@attribute name="query" required="false" %>
<%@attribute name="status" required="false" %>
<%@attribute name="storeId" required="false" %>
<%@attribute name="repairerId" required="false" %>
<%@attribute name="sort" required="false" %>
<%@attribute name="dir" required="false" %>

<c:if test="${page.totalPages > 1}">
    <div class="px-8 py-4 bg-slate-50 border-t border-slate-200 flex items-center justify-between">
        <div class="text-xs font-bold text-slate-400 uppercase tracking-widest">
            ${page.number * page.size + 1} - ${page.number * page.size + page.numberOfElements} / ${page.totalElements}
        </div>
        <div class="flex items-center space-x-2">
            <c:if test="${page.hasPrevious()}">
                <a href="?page=${page.number - 1}&size=${page.size}&query=${query}&status=${status}&storeId=${storeId}&repairerId=${repairerId}&sort=${sort},${dir}"
                   class="p-2 bg-white border border-slate-200 rounded-lg text-slate-600 hover:text-red-600 transition-colors">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"></path></svg>
                </a>
            </c:if>
            
            <c:set var="current" value="${page.number}" />
            <c:set var="total" value="${page.totalPages}" />
            <c:set var="start" value="${current - 2 > 0 ? current - 2 : 0}" />
            <c:set var="end" value="${current + 2 < total - 1 ? current + 2 : total - 1}" />

            <c:if test="${start > 0}">
                <a href="?page=0&size=${page.size}&query=${query}&status=${status}&storeId=${storeId}&repairerId=${repairerId}&sort=${sort}&dir=${dir}" 
                   class="px-3.5 py-2 rounded-lg text-xs font-bold bg-white border border-slate-200 text-slate-600 hover:bg-slate-50 transition-all">1</a>
                <c:if test="${start > 1}">
                    <span class="px-2 text-slate-400 text-xs font-bold">...</span>
                </c:if>
            </c:if>

            <c:forEach var="i" begin="${start}" end="${end}">
                <a href="?page=${i}&size=${page.size}&query=${query}&status=${status}&storeId=${storeId}&repairerId=${repairerId}&sort=${sort}&dir=${dir}" 
                   class="px-3.5 py-2 rounded-lg text-xs font-bold transition-all ${page.number == i ? 'bg-red-600 text-white shadow-lg shadow-red-100' : 'bg-white border border-slate-200 text-slate-600 hover:bg-slate-50'}">
                    ${i + 1}
                </a>
            </c:forEach>

            <c:if test="${end < total - 1}">
                <c:if test="${end < total - 2}">
                    <span class="px-2 text-slate-400 text-xs font-bold">...</span>
                </c:if>
                <a href="?page=${total - 1}&size=${page.size}&query=${query}&status=${status}&storeId=${storeId}&repairerId=${repairerId}&sort=${sort}&dir=${dir}" 
                   class="px-3.5 py-2 rounded-lg text-xs font-bold bg-white border border-slate-200 text-slate-600 hover:bg-slate-50 transition-all">${total}</a>
            </c:if>

            <c:if test="${page.hasNext()}">
                <a href="?page=${page.number + 1}&size=${page.size}&query=${query}&status=${status}&storeId=${storeId}&repairerId=${repairerId}&sort=${sort}&dir=${dir}" 
                   class="p-2 bg-white border border-slate-200 rounded-lg text-slate-600 hover:text-red-600 transition-colors">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"></path></svg>
                </a>
            </c:if>
        </div>
    </div>
</c:if>
