<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<spring:message code="home.title" var="homeTitle" />
<t:homeLayout title="${homeTitle}">
    <jsp:body>
        <!-- Hero Section -->
        <div class="relative overflow-hidden bg-white border-b border-slate-100">
            <div class="absolute inset-0 bg-[radial-gradient(#e5e7eb_1px,transparent_1px)] [background-size:16px_16px] [mask-image:radial-gradient(ellipse_50%_50%_at_50%_50%,#000_70%,transparent_100%)]"></div>
            <div class="max-w-7xl mx-auto px-6 pt-20 pb-24 md:pt-32 md:pb-40 relative">
                <div class="text-center max-w-3xl mx-auto">
                    <span class="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-red-50 border border-red-100 text-red-600 text-[10px] font-black uppercase tracking-widest mb-6">
                        <span class="w-1.5 h-1.5 rounded-full bg-red-600 animate-pulse"></span>
                        <spring:message code="home.contact.support" />
                    </span>
                    <h1 class="text-4xl md:text-6xl font-black text-slate-900 tracking-tight mb-8 leading-[1.1]">
                        <spring:message code="home.hero.title" />
                    </h1>
                    <p class="text-lg text-slate-500 mb-10 leading-relaxed">
                        <spring:message code="home.hero.description" />
                    </p>
                    <div class="flex flex-wrap items-center justify-center gap-4">
                        <a href="#tracking" class="px-8 py-4 bg-slate-900 hover:bg-red-600 text-white text-xs font-black uppercase tracking-widest rounded-2xl transition-all shadow-xl shadow-slate-200">
                            <spring:message code="home.hero.track.btn" />
                        </a>
                        <a href="https://wa.me/#" class="px-8 py-4 bg-white border border-slate-200 hover:border-emerald-500 hover:text-emerald-600 text-slate-600 text-xs font-black uppercase tracking-widest rounded-2xl transition-all flex items-center gap-2">
                            <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413Z"/></svg>
                            WhatsApp
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Services Section -->
        <div class="py-24 bg-white">
            <div class="max-w-7xl mx-auto px-6">
                <div class="text-center mb-16">
                    <h2 class="text-3xl font-black text-slate-900 uppercase tracking-tight mb-4">
                        <spring:message code="home.services.title" />
                    </h2>
                    <div class="w-12 h-1 bg-red-600 mx-auto rounded-full"></div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-8">
                    <!-- Phone Repair -->
                    <div class="group p-8 rounded-3xl bg-slate-50 border border-slate-100 hover:bg-white hover:border-red-100 hover:shadow-2xl hover:shadow-red-50 transition-all duration-500">
                        <div class="w-14 h-14 rounded-2xl bg-white border border-slate-100 flex items-center justify-center mb-6 group-hover:scale-110 group-hover:bg-red-50 group-hover:border-red-100 transition-all">
                            <svg class="w-7 h-7 text-slate-400 group-hover:text-red-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12 18h.01M8 21h8a2 2 0 002-2V5a2 2 0 00-2-2H8a2 2 0 00-2 2v14a2 2 0 002 2z"/>
                            </svg>
                        </div>
                        <h3 class="text-lg font-black text-slate-900 mb-4 uppercase tracking-wide">
                            <spring:message code="home.service.phone.title" />
                        </h3>
                        <p class="text-sm text-slate-500 leading-relaxed">
                            <spring:message code="home.service.phone.desc" />
                        </p>
                    </div>

                    <!-- Laptop Repair -->
                    <div class="group p-8 rounded-3xl bg-slate-50 border border-slate-100 hover:bg-white hover:border-blue-100 hover:shadow-2xl hover:shadow-blue-50 transition-all duration-500">
                        <div class="w-14 h-14 rounded-2xl bg-white border border-slate-100 flex items-center justify-center mb-6 group-hover:scale-110 group-hover:bg-blue-50 group-hover:border-blue-100 transition-all">
                            <svg class="w-7 h-7 text-slate-400 group-hover:text-blue-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M9.75 17L9 20l-1 1h8l-1-1-.75-3M3 13h18M5 17h14a2 2 0 002-2V5a2 2 0 00-2-2H5a2 2 0 00-2 2v10a2 2 0 002 2z"/>
                            </svg>
                        </div>
                        <h3 class="text-lg font-black text-slate-900 mb-4 uppercase tracking-wide">
                            <spring:message code="home.service.laptop.title" />
                        </h3>
                        <p class="text-sm text-slate-500 leading-relaxed">
                            <spring:message code="home.service.laptop.desc" />
                        </p>
                    </div>

                    <!-- Tablet Repair -->
                    <div class="group p-8 rounded-3xl bg-slate-50 border border-slate-100 hover:bg-white hover:border-amber-100 hover:shadow-2xl hover:shadow-amber-50 transition-all duration-500">
                        <div class="w-14 h-14 rounded-2xl bg-white border border-slate-100 flex items-center justify-center mb-6 group-hover:scale-110 group-hover:bg-amber-50 group-hover:border-amber-100 transition-all">
                            <svg class="w-7 h-7 text-slate-400 group-hover:text-amber-600 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.5" d="M12 18h.01M7 21h10a2 2 0 002-2V5a2 2 0 00-2-2H7a2 2 0 00-2 2v14a2 2 0 002 2z"/>
                            </svg>
                        </div>
                        <h3 class="text-lg font-black text-slate-900 mb-4 uppercase tracking-wide">
                            <spring:message code="home.service.tablet.title" />
                        </h3>
                        <p class="text-sm text-slate-500 leading-relaxed">
                            <spring:message code="home.service.tablet.desc" />
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Tracking Section -->
        <div id="tracking" class="py-24 bg-slate-50 scroll-mt-24">
            <div class="max-w-3xl mx-auto px-6">
                <!-- Search Box -->
                <div class="text-center mb-16">
                    <div class="inline-flex items-center justify-center w-16 h-16 rounded-2xl bg-white border border-slate-200 shadow-sm text-slate-900 mb-6">
                        <svg class="w-8 h-8" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="1.75" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/>
                        </svg>
                    </div>
                    <h2 class="text-2xl font-black text-slate-900 uppercase tracking-tight mb-4">
                        <spring:message code="home.title" />
                    </h2>
                    <p class="text-sm text-slate-400 font-medium max-w-sm mx-auto">
                        <spring:message code="home.subtitle" />
                    </p>
                </div>

                <form action="${pageContext.request.contextPath}/tracking#tracking" method="POST"
                      class="flex items-center bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden focus-within:border-red-400 focus-within:ring-4 focus-within:ring-red-50 transition-all mb-10">
                    <input type="text" name="code" value="${currentCode}" placeholder="RMS-XXXX" required
                           class="flex-1 bg-transparent py-5 px-6 text-base font-bold text-slate-900 outline-none placeholder:font-normal placeholder:text-slate-300">
                    <button type="submit"
                            class="shrink-0 m-1.5 px-6 py-3.5 bg-slate-900 hover:bg-red-600 text-white text-[10px] font-black uppercase tracking-[0.2em] rounded-xl transition-colors">
                        <spring:message code="home.check" />
                    </button>
                </form>

                <c:if test="${not empty error}">
                    <div class="p-4 bg-rose-50 border border-rose-100 rounded-2xl text-center mb-10">
                        <p class="text-[10px] font-black text-rose-600 uppercase tracking-widest">
                            <spring:message code="${error}" />
                        </p>
                    </div>
                </c:if>

                <!-- Tracking Results -->
                <c:if test="${not empty repair}">
                    <div class="space-y-6 animate-in fade-in slide-in-from-bottom-4 duration-500">
                        <!-- Client + global status -->
                        <div class="bg-white border border-slate-200 rounded-3xl px-8 py-6 flex flex-col sm:flex-row items-center justify-between gap-6 shadow-sm">
                            <div class="text-center sm:text-start">
                                <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-1">
                                    <spring:message code="home.customer" />
                                </span>
                                <h2 class="text-xl font-black text-slate-900 capitalize">${repair.client.name}</h2>
                                <span class="text-[11px] font-mono font-bold text-slate-400">${repair.client.phoneNumber}</span>
                            </div>
                            <div class="h-px w-full sm:h-10 sm:w-px bg-slate-100"></div>
                            <div class="text-center sm:text-end">
                                <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-2">
                                    <spring:message code="home.status" />
                                </span>
                                <t:statusBadge status="${repair.statusGlobal}" />
                            </div>
                        </div>

                        <!-- Device Cards -->
                        <div class="space-y-4">
                            <c:forEach var="device" items="${repair.repairDevices}">
                                <div class="bg-white border border-slate-200 rounded-3xl shadow-sm overflow-hidden">
                                    <div class="px-8 pt-6 pb-5 flex flex-col sm:flex-row items-start justify-between gap-6">
                                        <div class="flex-1">
                                            <h4 class="text-sm font-black text-slate-900 uppercase tracking-wide mb-1">${device.deviceName}</h4>
                                            <span class="inline-block px-2 py-0.5 rounded bg-slate-100 text-[9px] font-mono font-black text-slate-500 uppercase">
                                                ${not empty device.imei ? device.imei : 'NO SN'}
                                            </span>
                                            <p class="text-sm text-slate-500 leading-relaxed mt-4 bg-slate-50 p-4 rounded-2xl border border-slate-100 italic">
                                                "${device.issue}"
                                            </p>
                                        </div>
                                        <div class="shrink-0 w-full sm:w-auto">
                                            <c:choose>
                                                <c:when test="${device.status == 0}">
                                                    <span class="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-amber-50 border border-amber-100 text-amber-600 text-[10px] font-black uppercase tracking-widest w-full justify-center sm:justify-start">
                                                        <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"/></svg>
                                                        <spring:message code="device.status.diagnostics" />
                                                    </span>
                                                </c:when>
                                                <c:when test="${device.status == 1}">
                                                    <span class="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-blue-50 border border-blue-100 text-blue-600 text-[10px] font-black uppercase tracking-widest w-full justify-center sm:justify-start">
                                                        <svg class="w-3.5 h-3.5 animate-spin" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M4 4v5h.582m15.356 2A8.001 8.001 0 004.582 9m0 0H9m11 11v-5h-.581m0 0a8.003 8.003 0 01-15.357-2m15.357 2H15"/></svg>
                                                        <spring:message code="device.status.progress" />
                                                    </span>
                                                </c:when>
                                                <c:when test="${device.status == 2}">
                                                    <span class="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-emerald-50 border border-emerald-100 text-emerald-600 text-[10px] font-black uppercase tracking-widest w-full justify-center sm:justify-start">
                                                        <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M5 13l4 4L19 7"/></svg>
                                                        <spring:message code="device.status.ready" />
                                                    </span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="inline-flex items-center gap-1.5 px-4 py-2 rounded-xl bg-rose-50 border border-rose-100 text-rose-600 text-[10px] font-black uppercase tracking-widest w-full justify-center sm:justify-start">
                                                        <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/></svg>
                                                        <spring:message code="device.status.notfixed" />
                                                    </span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <c:if test="${not empty device.notes}">
                                        <div class="border-t border-slate-100 px-8 py-5 bg-slate-50/50">
                                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-4">
                                                <spring:message code="device.note.updates" />
                                            </span>
                                            <div class="relative space-y-4 before:absolute before:start-[5px] before:top-1.5 before:bottom-1.5 before:w-px before:bg-slate-200">
                                                <c:forEach var="note" items="${device.notes}">
                                                    <div class="flex gap-4 ps-6 relative">
                                                        <span class="absolute start-0 top-1 w-2.5 h-2.5 rounded-full bg-white border-2 border-slate-300 flex-shrink-0"></span>
                                                        <div>
                                                            <span class="text-[10px] font-mono font-bold text-slate-400 block mb-0.5">${note.formattedTime}</span>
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
                        <div class="bg-slate-900 text-white rounded-3xl p-8 flex flex-col sm:flex-row justify-between items-center gap-8">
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
        </div>

        <!-- How it Works -->
        <div class="py-24 bg-white">
            <div class="max-w-7xl mx-auto px-6">
                <div class="text-center mb-16">
                    <h2 class="text-3xl font-black text-slate-900 uppercase tracking-tight mb-4">
                        <spring:message code="home.how.title" />
                    </h2>
                    <div class="w-12 h-1 bg-red-600 mx-auto rounded-full"></div>
                </div>

                <div class="grid grid-cols-1 md:grid-cols-3 gap-12">
                    <div class="text-center">
                        <div class="w-16 h-16 rounded-2xl bg-slate-50 border border-slate-100 flex items-center justify-center mx-auto mb-6 text-2xl font-black text-slate-900">1</div>
                        <h3 class="text-lg font-black text-slate-900 uppercase mb-4 tracking-wide"><spring:message code="home.how.step1.title" /></h3>
                        <p class="text-sm text-slate-500 leading-relaxed"><spring:message code="home.how.step1.desc" /></p>
                    </div>
                    <div class="text-center relative">
                        <!-- Hidden on mobile, arrow on desktop -->
                        <div class="hidden md:block absolute -left-6 top-8 text-slate-200">
                            <svg class="w-12 h-12" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/></svg>
                        </div>
                        <div class="w-16 h-16 rounded-2xl bg-slate-50 border border-slate-100 flex items-center justify-center mx-auto mb-6 text-2xl font-black text-slate-900">2</div>
                        <h3 class="text-lg font-black text-slate-900 uppercase mb-4 tracking-wide"><spring:message code="home.how.step2.title" /></h3>
                        <p class="text-sm text-slate-500 leading-relaxed"><spring:message code="home.how.step2.desc" /></p>
                        <div class="hidden md:block absolute -right-6 top-8 text-slate-200">
                            <svg class="w-12 h-12" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7"/></svg>
                        </div>
                    </div>
                    <div class="text-center">
                        <div class="w-16 h-16 rounded-2xl bg-slate-50 border border-slate-100 flex items-center justify-center mx-auto mb-6 text-2xl font-black text-slate-900">3</div>
                        <h3 class="text-lg font-black text-slate-900 uppercase mb-4 tracking-wide"><spring:message code="home.how.step3.title" /></h3>
                        <p class="text-sm text-slate-500 leading-relaxed"><spring:message code="home.how.step3.desc" /></p>
                    </div>
                </div>
            </div>
        </div>

        <!-- CTA Section -->
        <div class="pb-24 pt-12">
            <div class="max-w-4xl mx-auto px-6">
                <div class="bg-red-600 rounded-[3rem] p-12 text-center relative overflow-hidden">
                    <div class="absolute inset-0 bg-black/10"></div>
                    <div class="relative z-10">
                        <h2 class="text-3xl font-black text-white mb-6 uppercase tracking-tight"><spring:message code="home.contact.title" /></h2>
                        <a href="https://wa.me/#" class="inline-flex items-center gap-3 px-8 py-4 bg-white text-red-600 text-xs font-black uppercase tracking-widest rounded-2xl hover:scale-105 transition-all">
                            <svg class="w-5 h-5" fill="currentColor" viewBox="0 0 24 24"><path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413Z"/></svg>
                            <spring:message code="home.contact.whatsapp" />
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </jsp:body>
</t:homeLayout>
