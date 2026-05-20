<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<spring:message code="home.title"          var="homeTitle" />
<spring:message code="home.hero.badge"     var="heroBadge" />
<spring:message code="home.hero.tagline"   var="heroTagline" />
<spring:message code="home.subtitle"       var="searchHint" />
<spring:message code="home.feature.status" var="featureStatus" />
<spring:message code="home.feature.notes"  var="featureNotes" />
<spring:message code="home.feature.secure" var="featureSecure" />

<t:homeLayout title="${homeTitle}">
    <jsp:body>

        <!-- ═══ HERO ═══ -->
        <section class="min-h-[calc(100vh-96px)] flex flex-col items-center justify-center px-6 py-20 relative overflow-hidden">

            <!-- Background: soft red radial + dot grid -->
            <div class="absolute inset-x-0 top-0 h-[70%] bg-gradient-to-b from-red-50/70 to-transparent pointer-events-none"></div>
            <div class="absolute inset-0 pointer-events-none opacity-[0.035]"
                 style="background-image: radial-gradient(#000 1px, transparent 1px); background-size: 22px 22px;"></div>

            <div class="relative z-10 w-full max-w-lg mx-auto text-center">

                <!-- Live badge -->
                <div class="inline-flex items-center gap-2 bg-white/80 backdrop-blur border border-slate-200 rounded-full px-4 py-2 mb-8 shadow-sm">
                    <span class="w-1.5 h-1.5 rounded-full bg-red-500 animate-pulse flex-shrink-0"></span>
                    <span class="text-[10px] font-black uppercase tracking-[0.25em] text-slate-500">${heroBadge}</span>
                </div>

                <!-- Headline -->
                <h1 class="text-5xl md:text-[64px] font-black text-slate-900 tracking-tight leading-[1.05] mb-5">
                    ${homeTitle}
                </h1>
                <p class="text-slate-400 text-sm font-medium mb-10 leading-relaxed">${heroTagline}</p>

                <!-- Search bar -->
                <form action="${pageContext.request.contextPath}/tracking" method="POST"
                      class="flex items-center bg-white border-2 border-slate-200 rounded-2xl shadow-lg hover:border-slate-300 focus-within:border-red-500 focus-within:shadow-red-100/60 focus-within:shadow-xl transition-all duration-200">
                    <span class="ps-4 text-slate-300 flex-shrink-0">
                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                        </svg>
                    </span>
                    <input type="text" name="code" value="${currentCode}" placeholder="RMS-0001"
                           required autocomplete="off" autocapitalize="characters"
                           class="flex-1 bg-transparent py-4 px-4 text-base font-bold text-slate-900 outline-none placeholder:font-normal placeholder:text-slate-300 min-w-0">
                    <button type="submit"
                            class="shrink-0 m-2 px-6 py-3 bg-slate-900 hover:bg-red-600 active:scale-95 text-white text-[10px] font-black uppercase tracking-[0.2em] rounded-xl transition-all whitespace-nowrap">
                        <spring:message code="home.check" />
                    </button>
                </form>

                <!-- Input hint -->
                <p class="text-[10px] text-slate-300 font-bold uppercase tracking-[0.2em] mt-3">${searchHint}</p>

                <!-- Error -->
                <c:if test="${not empty error}">
                    <p class="mt-4 text-[10px] font-bold text-red-500 uppercase tracking-widest">
                        <spring:message code="${error}" />
                    </p>
                </c:if>

                <!-- Feature pills -->
                <div class="flex items-center justify-center gap-3 mt-14 flex-wrap">
                    <div class="flex items-center gap-2 bg-white border border-slate-200 rounded-full px-4 py-2 shadow-sm">
                        <svg class="w-3.5 h-3.5 text-emerald-500 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                        <span class="text-[10px] font-black text-slate-500 uppercase tracking-widest whitespace-nowrap">${featureStatus}</span>
                    </div>
                    <div class="flex items-center gap-2 bg-white border border-slate-200 rounded-full px-4 py-2 shadow-sm">
                        <svg class="w-3.5 h-3.5 text-blue-500 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 8h10M7 12h4m1 8l-4-4H5a2 2 0 01-2-2V6a2 2 0 012-2h14a2 2 0 012 2v8a2 2 0 01-2 2h-3l-4 4z"/>
                        </svg>
                        <span class="text-[10px] font-black text-slate-500 uppercase tracking-widest whitespace-nowrap">${featureNotes}</span>
                    </div>
                    <div class="flex items-center gap-2 bg-white border border-slate-200 rounded-full px-4 py-2 shadow-sm">
                        <svg class="w-3.5 h-3.5 text-slate-400 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zm10-10V7a4 4 0 00-8 0v4h8z"/>
                        </svg>
                        <span class="text-[10px] font-black text-slate-500 uppercase tracking-widest whitespace-nowrap">${featureSecure}</span>
                    </div>
                </div>

            </div>
        </section>

        <!-- ═══ RESULTS ═══ -->
        <c:if test="${not empty repair}">
            <section class="max-w-3xl mx-auto px-6 pb-24 space-y-6 animate-in fade-in slide-in-from-bottom-4 duration-500">

                <!-- Divider -->
                <div class="flex items-center gap-4">
                    <div class="flex-1 h-px bg-slate-100"></div>
                    <span class="text-[10px] font-black text-slate-300 uppercase tracking-widest">${repair.trackingCode}</span>
                    <div class="flex-1 h-px bg-slate-100"></div>
                </div>

                <!-- Client + global status -->
                <div class="bg-white border border-slate-200 rounded-2xl px-6 py-5 flex items-center justify-between gap-4 shadow-sm">
                    <div>
                        <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-1">
                            <spring:message code="home.customer" />
                        </span>
                        <h2 class="text-lg font-black text-slate-900 capitalize">${repair.client.name}</h2>
                        <span class="text-[10px] font-mono text-slate-400">${repair.client.phoneNumber}</span>
                    </div>
                    <div class="text-end shrink-0">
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
                                <div class="min-w-0">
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

                <!-- Summary footer -->
                <div class="bg-slate-900 text-white rounded-2xl p-6 flex flex-col sm:flex-row justify-between items-center gap-6">
                    <div class="text-center sm:text-start">
                        <span class="text-[10px] font-bold text-slate-500 uppercase tracking-widest block mb-1">
                            <spring:message code="home.registry.code" />
                        </span>
                        <span class="text-sm font-mono font-bold text-white uppercase tracking-wider">${repair.trackingCode}</span>
                    </div>
                    <div class="h-px w-full sm:h-10 sm:w-px bg-slate-700"></div>
                    <div class="text-center sm:text-end">
                        <span class="text-[10px] font-bold text-slate-500 uppercase tracking-widest block mb-1">
                            <spring:message code="home.total.estimated" />
                        </span>
                        <span class="text-3xl font-black text-white">
                            <fmt:formatNumber value="${repair.totalPrice}" minFractionDigits="0"/>
                            <span class="text-base text-slate-500 ms-1">DH</span>
                        </span>
                    </div>
                </div>

            </section>
        </c:if>

    </jsp:body>
</t:homeLayout>
