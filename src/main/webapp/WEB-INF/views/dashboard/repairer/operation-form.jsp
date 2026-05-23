<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="repairer.op.form.title" var="pageTitle"/>
<spring:message code="repairer.op.form.back" var="backLink"/>
<spring:message code="repairer.op.form.subtitle" var="subtitle"/>
<spring:message code="common.stores" var="storeLabel"/>
<spring:message code="repairer.ops.device" var="deviceLabel"/>
<spring:message code="repairer.ops.breakdown" var="breakdownLabel"/>
<spring:message code="repairer.ops.price" var="priceLabel"/>
<spring:message code="common.status" var="statusLabel"/>
<spring:message code="repairer.ops.comment" var="commentLabel"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="common.save" var="saveBtn"/>

<t:dashboardLayout title="${pageTitle}" activePage="operations">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Back link -->
            <div>
                <a href="${pageContext.request.contextPath}/repairer/operations"
                   class="inline-flex items-center gap-2 text-sm font-bold text-slate-400 hover:text-slate-700 transition-colors mb-4">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/></svg>
                    ${backLink}
                </a>
            </div>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border border-red-200 text-red-700 rounded-2xl px-5 py-4 text-sm font-medium">${error}</div>
            </c:if>

            <!-- Form Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-5 border-b border-slate-100">
                    <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">${operation.device}</h1>
                    <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${subtitle}</span>
                </div>

                <div class="p-8">
                    <form:form action="${pageContext.request.contextPath}/repairer/operations/${operation.id}/edit" method="post" modelAttribute="operationRequest">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${storeLabel}</label>
                                <form:select path="storeId" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                    <c:forEach var="store" items="${stores}">
                                        <form:option value="${store.id}">${store.name}</form:option>
                                    </c:forEach>
                                </form:select>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${deviceLabel}</label>
                                <form:input path="device" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${breakdownLabel}</label>
                                <form:input path="breakdown" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${priceLabel}</label>
                                <form:input path="price" type="number" step="0.01" min="0" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${statusLabel}</label>
                                <form:select path="status" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                    <c:forEach var="status" items="${statuses}">
                                        <form:option value="${status}">${status}</form:option>
                                    </c:forEach>
                                </form:select>
                            </div>
                            <div class="md:col-span-2">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${commentLabel}</label>
                                <form:textarea path="comment" rows="3" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none resize-none"/>
                            </div>
                        </div>

                        <div class="flex justify-end gap-3 mt-8">
                            <a href="${pageContext.request.contextPath}/repairer/operations"
                               class="px-4 py-3 rounded-xl border border-slate-200 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">${cancel}</a>
                            <button type="submit"
                                    class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">${saveBtn}</button>
                        </div>
                    </form:form>
                </div>
            </div>

        </div>

        <t:toast />

        <c:if test="${not empty success}">
            <script>document.addEventListener('DOMContentLoaded', () => showToast("${success}"));</script>
        </c:if>
    </jsp:body>
</t:dashboardLayout>
