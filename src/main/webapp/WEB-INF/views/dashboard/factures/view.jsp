<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<spring:message code="facture.title" var="pageTitle" />

<t:dashboardLayout title="${pageTitle}" activePage="repairs">
    <jsp:body>
        <div class="max-w-4xl mx-auto py-12 px-6">
            <!-- Header -->
            <div class="flex justify-between items-start mb-12 border-b border-slate-100 pb-10">
                <div>
                    <a href="${pageContext.request.contextPath}/dashboard/repairs" class="text-xs font-bold text-slate-400 hover:text-slate-900 transition-colors mb-6 inline-block">
                        &larr; <spring:message code="facture.back" />
                    </a>
                    <h1 class="text-4xl font-extrabold text-slate-900 tracking-tight mb-2"><spring:message code="facture.title" /></h1>
                    <p class="text-sm font-bold text-slate-400 uppercase tracking-widest">ID: #${facture.id.substring(0, 8).toUpperCase()}</p>
                </div>
                <div class="text-end">
                    <div class="p-3 bg-red-50 border border-red-100 rounded-2xl mb-4 inline-block">
                        <img src="${pageContext.request.contextPath}/images/logo.png" alt="REPMAN" class="w-16">
                    </div>
                    <p class="text-xs font-bold text-slate-900">REPMAN System Inc.</p>
                    <p class="text-xs text-slate-400">${facture.date.toLocalDate()}</p>
                </div>
            </div>

            <!-- Details Grid -->
            <div class="grid grid-cols-1 md:grid-cols-2 gap-12 mb-12">
                <div class="space-y-4">
                    <spring:message code="facture.client.details" var="clientDetails" />
                    <t:sectionHeader title="${clientDetails}" />
                    <p class="text-sm font-bold text-slate-900 capitalize">${facture.repair.client.name}</p>
                    <p class="text-xs text-slate-500">${facture.repair.client.phoneNumber}</p>
                </div>
                <div class="space-y-4">
                    <spring:message code="facture.repair.ref" var="repairRef" />
                    <t:sectionHeader title="${repairRef}" />
                    <p class="text-sm font-bold text-slate-900"><spring:message code="facture.tracking" /> #${facture.repair.trackingCode.toUpperCase()}</p>
                    <p class="text-xs text-slate-500"><spring:message code="facture.technician" /> ${facture.repair.repairman.id.substring(0, 8).toUpperCase()}</p>
                </div>
            </div>

            <!-- Items Table -->
            <spring:message code="facture.device" var="colDevice" />
            <spring:message code="facture.issue" var="colIssue" />
            <spring:message code="facture.price" var="colPrice" />
            <t:dataTable cssClass="mb-12">
                <thead>
                    <tr class="bg-slate-50 border-b border-slate-200">
                        <t:th label="${colDevice}" />
                        <t:th label="${colIssue}" />
                        <t:th label="${colPrice}" align="right" />
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100">
                    <c:forEach var="item" items="${facture.repair.repairDevices}">
                        <tr>
                            <t:td cssClass="capitalize font-bold text-slate-900">${item.deviceName}</t:td>
                            <t:td cssClass="text-slate-500">${item.issue}</t:td>
                            <t:td align="right" cssClass="font-bold text-slate-900"><fmt:formatNumber value="${item.price}" minFractionDigits="2"/> DH</t:td>
                        </tr>
                    </c:forEach>
                </tbody>
            </t:dataTable>

            <!-- Summary -->
            <div class="flex justify-end">
                <div class="w-full md:w-64 space-y-4">
                    <div class="flex justify-between items-center pb-4 border-b border-slate-100">
                        <span class="text-sm text-slate-500"><spring:message code="facture.subtotal" /></span>
                        <span class="text-sm font-bold text-slate-900"><fmt:formatNumber value="${facture.totalAmount}" minFractionDigits="2"/> DH</span>
                    </div>
                    <div class="flex justify-between items-center pb-4 border-b border-slate-100">
                        <span class="text-sm text-slate-500"><spring:message code="facture.tax" /></span>
                        <span class="text-sm font-bold text-slate-900">0.00 DH</span>
                    </div>
                    <div class="flex justify-between items-center pt-2">
                        <span class="text-lg font-extrabold text-slate-900"><spring:message code="facture.total" /></span>
                        <span class="text-2xl font-black text-red-600"><fmt:formatNumber value="${facture.totalAmount}" minFractionDigits="2"/> DH</span>
                    </div>

                    <c:choose>
                        <c:when test="${facture.paid}">
                            <div class="mt-8 px-6 py-3 bg-emerald-50 border border-emerald-100 rounded-xl text-center">
                                <span class="text-xs font-bold text-emerald-700 uppercase tracking-widest"><spring:message code="facture.paid" /></span>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="mt-8 px-6 py-3 bg-red-50 border border-red-100 rounded-xl text-center">
                                <span class="text-xs font-bold text-red-700 uppercase tracking-widest"><spring:message code="facture.unpaid" /></span>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Actions -->
            <div class="mt-16 flex justify-center space-x-4 rtl:space-x-reverse">
                <button onclick="window.print()" class="px-8 py-3 border border-slate-200 rounded-xl text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">
                    <spring:message code="facture.print" />
                </button>
                <t:button href="${pageContext.request.contextPath}/dashboard/repairs" cssClass="shadow-red-100 text-sm">
                    <spring:message code="facture.done" />
                </t:button>
            </div>
        </div>
    </jsp:body>
</t:dashboardLayout>
