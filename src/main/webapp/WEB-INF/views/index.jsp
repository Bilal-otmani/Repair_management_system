<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<spring:message code="home.title" var="homeTitle" />
<t:homeLayout title="${homeTitle}">
    <jsp:body>
        <div class="max-w-3xl mx-auto px-6 py-16 md:py-28">

            <!-- Hero + Search -->
            <div class="text-center mb-20">
                <!-- Tracking icon -->
                <div class="inline-flex items-center justify-center w-20 h-20 rounded-3xl bg-red-50 border border-red-100 mb-8">
                    <svg class="w-10 h-10 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.75" d="M17.657 16.657L13.414 20.9a1.998 1.998 0 01-2.827 0l-4.244-4.243a8 8 0 1111.314 0z"/>
                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.75" d="M15 11a3 3 0 11-6 0 3 3 0 016 0z"/>
                    </svg>
                </div>

                <p class="text-sm text-slate-400 mb-10 font-medium">
                    <spring:message code="home.subtitle" />
                </p>

                <!-- Search bar -->
                <form action="${pageContext.request.contextPath}/tracking" method="POST"
                      class="flex items-center max-w-md mx-auto bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden focus-within:border-red-400 focus-within:ring-4 focus-within:ring-red-50 transition-all">
                    <input type="text" name="code" value="${currentCode}" placeholder="RMS-XXXX" required
                           class="flex-1 bg-transparent py-4 px-5 text-base font-bold text-slate-900 outline-none placeholder:font-normal placeholder:text-slate-300">
                    <button type="submit"
                            class="shrink-0 m-1.5 px-5 py-3 bg-slate-900 hover:bg-red-600 text-white text-[10px] font-black uppercase tracking-[0.2em] rounded-xl transition-colors">
                        <spring:message code="home.check" />
                    </button>
                </form>

                <c:if test="${not empty error}">
                    <p class="mt-5 text-[10px] font-bold text-red-600 uppercase tracking-widest">
                        <spring:message code="${error}" />
                    </p>
                </c:if>
            </div>

            <!-- Results -->
            <c:if test="${not empty repair}">
                <div class="space-y-6 animate-in fade-in slide-in-from-bottom-4 duration-500">

                    <!-- Client + global status -->
                    <div class="bg-white border border-slate-200 rounded-2xl px-6 py-5 flex items-center justify-between gap-4 shadow-sm">
                        <div>
                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-1">
                                <spring:message code="home.customer" />
                            </span>
                            <h2 class="text-lg font-black text-slate-900 capitalize">${repair.client.name}</h2>
                            <span class="text-[10px] font-mono text-slate-400">${repair.client.phoneNumber}</span>
                        </div>
                        <div class="text-end">
                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-2">
                                <spring:message code="home.status" />
                            </span>
                            <t:statusBadge status="${repair.statusGlobal}" />
                        </div>
                    </div>

                    <!-- Device Cards -->
                    <div class="space-y-4">
                        <c:forEach var="device" items="${repair.repairDevices}">
                            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">

                                <!-- Device header -->
                                <div class="px-6 pt-5 pb-4 flex items-start justify-between gap-4">
                                    <div>
                                        <h4 class="text-sm font-black text-slate-900 uppercase tracking-wide">${device.deviceName}</h4>
                                        <span class="text-[10px] font-medium text-slate-400 uppercase tracking-tighter">
                                            ${not empty device.imei ? device.imei : 'NO SN'}
                                        </span>
                                        <p class="text-sm text-slate-500 leading-relaxed mt-2">${device.issue}</p>
                                    </div>

                                    <!-- Device status badge -->
                                    <div class="shrink-0">
                                        <c:choose>
                                            <c:when test="${device.status == 0}">
                                                <span class="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-amber-50 border border-amber-100 text-amber-600 text-[10px] font-black uppercase tracking-widest whitespace-nowrap">
                                                    <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/></svg>
                                                    <spring:message code="device.status.diagnostics" />
                                                </span>
                                            </c:when>
                                            <c:when test="${device.status == 1}">
                                                <span class="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-blue-50 border border-blue-100 text-blue-600 text-[10px] font-black uppercase tracking-widest whitespace-nowrap">
                                                    <svg class="w-3 h-3 animate-spin" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/></svg>
                                                    <spring:message code="device.status.progress" />
                                                </span>
                                            </c:when>
                                            <c:when test="${device.status == 2}">
                                                <span class="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-emerald-50 border border-emerald-100 text-emerald-600 text-[10px] font-black uppercase tracking-widest whitespace-nowrap">
                                                    <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M5 13l4 4L19 7"/></svg>
                                                    <spring:message code="device.status.ready" />
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-xl bg-rose-50 border border-rose-100 text-rose-600 text-[10px] font-black uppercase tracking-widest whitespace-nowrap">
                                                    <svg class="w-3 h-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/></svg>
                                                    <spring:message code="device.status.notfixed" />
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>

                                <!-- Notes timeline -->
                                <c:if test="${not empty device.notes}">
                                    <div class="border-t border-slate-100 px-6 py-4 bg-slate-50/50">
                                        <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-3">
                                            <spring:message code="device.note.updates" />
                                        </span>
                                        <div class="relative space-y-3 before:absolute before:start-[5px] before:top-1.5 before:bottom-1.5 before:w-px before:bg-slate-200">
                                            <c:forEach var="note" items="${device.notes}">
                                                <div class="flex gap-3 ps-5 relative">
                                                    <span class="absolute start-0 top-1 w-2.5 h-2.5 rounded-full bg-white border-2 border-slate-300 flex-shrink-0"></span>
                                                    <div>
                                                        <span class="text-[10px] font-mono text-slate-400 block mb-0.5">${note.formattedTime}</span>
                                                        <span class="text-xs text-slate-600 font-medium leading-relaxed whitespace-pre-wrap">${note.content}</span>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </div>
                                </c:if>

                            </div>
                        </c:forEach>
                    </div>

                    <!-- Summary Footer -->
                    <div class="bg-slate-900 text-white rounded-2xl p-6 flex flex-col sm:flex-row justify-between items-center gap-6">
                        <div class="text-center sm:text-start">
                            <span class="text-[10px] font-bold text-slate-400 uppercase tracking-widest block mb-1">
                                <spring:message code="home.registry.code" />
                            </span>
                            <span class="text-sm font-mono font-bold text-white uppercase tracking-wider">${repair.trackingCode}</span>
                        </div>
                        <div class="h-px w-full sm:h-12 sm:w-px bg-slate-700"></div>
                        <div class="text-center sm:text-end">
                            <span class="text-[10px] font-bold text-slate-400 uppercase tracking-widest block mb-1">
                                <spring:message code="home.total.estimated" />
                            </span>
                            <span class="text-3xl font-black text-white">
                                <fmt:formatNumber value="${repair.totalPrice}" minFractionDigits="0"/> <span class="text-lg text-slate-400">DH</span>
                            </span>
                        </div>
                    </div>

                </div>
            </c:if>
        </div>
    </jsp:body>
</t:homeLayout>
