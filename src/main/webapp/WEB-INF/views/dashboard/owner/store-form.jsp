<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<c:set var="isNew" value="${empty store}"/>
<spring:message code="owner.stores.add" var="newStoreHeading"/>
<spring:message code="owner.store.form.back" var="backLink"/>
<spring:message code="common.name" var="nameLabel"/>
<spring:message code="common.city" var="cityLabel"/>
<spring:message code="common.phone" var="phoneLabel"/>
<spring:message code="common.status" var="statusLabel"/>
<spring:message code="owner.store.form.max.repairers" var="maxRepairersLabel"/>
<spring:message code="common.address" var="addressLabel"/>
<spring:message code="owner.store.form.active" var="activeOption"/>
<spring:message code="owner.store.form.inactive" var="inactiveOption"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="owner.store.form.add.btn" var="addBtn"/>
<spring:message code="owner.store.form.save.btn" var="saveBtn"/>
<c:choose>
    <c:when test="${isNew}">
        <spring:message code="owner.stores.add" var="pageTitle"/>
    </c:when>
    <c:otherwise>
        <c:set var="pageTitle">Modifier ${store.name}</c:set>
    </c:otherwise>
</c:choose>
<c:choose>
    <c:when test="${isNew}">
        <c:set var="formAction" value="${pageContext.request.contextPath}/owner/stores"/>
    </c:when>
    <c:otherwise>
        <c:set var="formAction" value="${pageContext.request.contextPath}/owner/stores/${store.id}/edit"/>
    </c:otherwise>
</c:choose>

<t:dashboardLayout title="${pageTitle}" activePage="stores">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Back link -->
            <a href="${pageContext.request.contextPath}/owner/stores"
               class="inline-flex items-center gap-2 text-sm font-bold text-slate-400 hover:text-slate-700 transition-colors">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
                </svg>
                ${backLink}
            </a>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border border-red-200 text-red-700 rounded-2xl px-5 py-4 text-sm font-medium">${error}</div>
            </c:if>

            <!-- Form Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-5 border-b border-slate-100">
                    <p class="text-[11px] font-bold uppercase tracking-[0.2em] text-red-600 mb-1">
                        <c:choose>
                            <c:when test="${isNew}">${newStoreHeading}</c:when>
                            <c:otherwise>Modification</c:otherwise>
                        </c:choose>
                    </p>
                    <h1 class="text-2xl font-extrabold text-slate-900 tracking-tight">
                        <c:choose>
                            <c:when test="${isNew}">${newStoreHeading}</c:when>
                            <c:otherwise>${store.name}</c:otherwise>
                        </c:choose>
                    </h1>
                </div>

                <div class="p-8">
                    <form:form action="${formAction}" method="post" modelAttribute="storeRequest">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">
                                    ${nameLabel} <span class="text-red-500">*</span>
                                </label>
                                <form:input path="name"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                                <form:errors path="name" cssClass="text-red-500 text-xs mt-1 block"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${cityLabel}</label>
                                <form:input path="city"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${phoneLabel}</label>
                                <form:input path="phoneNumber"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${statusLabel}</label>
                                <form:select path="active"
                                             class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                    <form:option value="true">${activeOption}</form:option>
                                    <form:option value="false">${inactiveOption}</form:option>
                                </form:select>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">
                                    ${maxRepairersLabel} <span class="text-red-500">*</span>
                                </label>
                                <form:input path="maxRepairers" type="number" min="1" placeholder="ex: 5"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                                <form:errors path="maxRepairers" cssClass="text-red-500 text-xs mt-1 block"/>
                            </div>
                            <div class="md:col-span-2">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${addressLabel}</label>
                                <form:textarea path="address" rows="3"
                                               class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none resize-none"/>
                            </div>
                        </div>

                        <div class="flex justify-end gap-3 mt-8">
                            <a href="${pageContext.request.contextPath}/owner/stores"
                               class="px-4 py-3 rounded-xl border border-slate-200 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">
                                ${cancel}
                            </a>
                            <button type="submit"
                                    class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">
                                <c:choose>
                                    <c:when test="${isNew}">${addBtn}</c:when>
                                    <c:otherwise>${saveBtn}</c:otherwise>
                                </c:choose>
                            </button>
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
