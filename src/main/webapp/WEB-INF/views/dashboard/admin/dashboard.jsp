<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<spring:message code="admin.dashboard.title" var="pageTitle"/>
<spring:message code="admin.dashboard.system" var="systemView"/>
<spring:message code="admin.dashboard.owners" var="ownersLabel"/>
<spring:message code="admin.dashboard.repairers" var="repairersLabel"/>
<spring:message code="admin.dashboard.server.info" var="serverInfoLabel"/>
<spring:message code="admin.dashboard.runtime" var="runtime"/>
<spring:message code="admin.dashboard.processors" var="processors"/>
<spring:message code="admin.dashboard.os" var="os"/>
<spring:message code="admin.dashboard.ram" var="ram"/>
<spring:message code="admin.dashboard.free.mb" var="freeMb"/>
<spring:message code="admin.dashboard.quick.links" var="quickLinks"/>
<spring:message code="admin.dashboard.manage.owners" var="manageOwners"/>

<t:dashboardLayout title="${pageTitle}" activePage="adminDashboard">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Header Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6">
                <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">${pageTitle}</h1>
                <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${systemView}</span>
            </div>

            <!-- Stats Row -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-5">

                <!-- Owners Count -->
                <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6 flex items-center gap-4">
                    <div class="w-12 h-12 rounded-2xl bg-blue-50 flex items-center justify-center flex-shrink-0">
                        <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 21V5a2 2 0 00-2-2H7a2 2 0 00-2 2v16m14 0h2m-2 0h-5m-9 0H3m2 0h5M9 7h1m-1 4h1m4-4h1m-1 4h1m-5 10v-5a1 1 0 011-1h2a1 1 0 011 1v5m-4 0h4"/>
                        </svg>
                    </div>
                    <div>
                        <div class="text-3xl font-extrabold text-slate-900">${serverInfo.ownerCount}</div>
                        <div class="text-xs font-bold text-slate-400 uppercase tracking-widest mt-1">${ownersLabel}</div>
                    </div>
                </div>

                <!-- Repairers Count -->
                <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6 flex items-center gap-4">
                    <div class="w-12 h-12 rounded-2xl bg-violet-50 flex items-center justify-center flex-shrink-0">
                        <svg class="w-6 h-6 text-violet-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z"/>
                        </svg>
                    </div>
                    <div>
                        <div class="text-3xl font-extrabold text-slate-900">${serverInfo.repairerCount}</div>
                        <div class="text-xs font-bold text-slate-400 uppercase tracking-widest mt-1">${repairersLabel}</div>
                    </div>
                </div>

            </div>

            <!-- Server Info Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6">
                <div class="mb-5">
                    <h2 class="text-lg font-extrabold text-slate-900 tracking-tight mb-1">${serverInfoLabel}</h2>
                    <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${runtime}</span>
                </div>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-0 divide-y divide-slate-100 md:divide-y-0 border border-slate-100 rounded-2xl overflow-hidden">
                    <div class="flex items-center justify-between px-5 py-4 bg-slate-50/50">
                        <span class="text-[11px] font-bold text-slate-500 uppercase tracking-wider">Java</span>
                        <span class="text-sm font-bold text-slate-900">${serverInfo.javaVersion}</span>
                    </div>
                    <div class="flex items-center justify-between px-5 py-4 bg-white border-t md:border-t-0 md:border-l border-slate-100">
                        <span class="text-[11px] font-bold text-slate-500 uppercase tracking-wider">${processors}</span>
                        <span class="text-sm font-bold text-slate-900">${serverInfo.availableProcessors}</span>
                    </div>
                    <div class="flex items-center justify-between px-5 py-4 bg-white border-t border-slate-100">
                        <span class="text-[11px] font-bold text-slate-500 uppercase tracking-wider">${os}</span>
                        <span class="text-sm font-bold text-slate-900">${serverInfo.osName} ${serverInfo.osVersion} (${serverInfo.osArch})</span>
                    </div>
                    <div class="flex items-center justify-between px-5 py-4 bg-slate-50/50 border-t border-l-0 md:border-l border-slate-100">
                        <span class="text-[11px] font-bold text-slate-500 uppercase tracking-wider">${ram}</span>
                        <span class="text-sm font-bold text-slate-900">${serverInfo.usedMemoryMB} MB / ${serverInfo.totalMemoryMB} MB
                            <span class="text-xs text-slate-400 font-medium">(${serverInfo.freeMemoryMB} ${freeMb})</span>
                        </span>
                    </div>
                </div>
            </div>

            <!-- Quick Links Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6">
                <div class="mb-5">
                    <h2 class="text-lg font-extrabold text-slate-900 tracking-tight mb-1">${quickLinks}</h2>
                    <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${pageTitle}</span>
                </div>
                <div class="flex flex-wrap gap-3">
                    <a href="${pageContext.request.contextPath}/admin/owners"
                       class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M17 20h5v-2a3 3 0 00-5.356-1.857M17 20H7m10 0v-2c0-.656-.126-1.283-.356-1.857M7 20H2v-2a3 3 0 015.356-1.857M7 20v-2c0-.656.126-1.283.356-1.857m0 0a5.002 5.002 0 019.288 0M15 7a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                        ${manageOwners}
                    </a>
                </div>
            </div>

        </div>

        <t:toast />

        <c:if test="${not empty success}">
            <script>document.addEventListener('DOMContentLoaded', () => showToast("${success}"));</script>
        </c:if>
    </jsp:body>
</t:dashboardLayout>
