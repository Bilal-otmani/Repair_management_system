<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<spring:message code="home.title" var="homeTitle" />
<t:homeLayout title="${homeTitle}">
    <jsp:body>
        <div class="max-w-2xl mx-auto px-6 py-12 md:py-24">
            <!-- Search -->
            <div class="text-center mb-16">
                <h1 class="text-2xl font-bold text-slate-900 mb-2"><spring:message code="home.title" /></h1>
                <p class="text-sm text-slate-500 mb-8"><spring:message code="home.subtitle" /></p>

                <form action="${pageContext.request.contextPath}/tracking" method="POST" class="relative max-w-sm mx-auto">
                    <input type="text" name="code" value="${currentCode}" placeholder="RMS-XXXX" required
                           class="w-full bg-transparent border-b-2 border-slate-200 py-3 px-1 text-center text-xl font-bold text-slate-900 focus:border-red-600 outline-none transition-colors placeholder:text-slate-200">
                    <button type="submit" class="mt-6 text-[10px] font-black uppercase tracking-[0.2em] text-slate-400 hover:text-red-600 transition-colors">
                        <spring:message code="home.check" /> &rarr;
                    </button>
                </form>

                <c:if test="${not empty error}">
                    <p class="mt-6 text-[10px] font-bold text-red-600 uppercase tracking-widest">${error}</p>
                </c:if>
            </div>

            <!-- Results -->
            <c:if test="${not empty repair}">
                <div class="space-y-12 animate-in fade-in slide-in-from-bottom-4 duration-500">
                    <!-- Client Info -->
                    <div class="flex items-end justify-between border-b border-slate-100 pb-6">
                        <div>
                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest text-center block mb-1"><spring:message code="home.customer" /></span>
                            <h2 class="text-xl font-bold text-slate-900 capitalize">${repair.client.name}</h2>
                        </div>
                        <div class="text-end">
                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest text-center block mb-1"><spring:message code="home.status" /></span>
                            <t:statusBadge status="${repair.statusGlobal}" />
                        </div>
                    </div>

                    <!-- Device List -->
                    <div class="space-y-8">
                        <c:forEach var="device" items="${repair.repairDevices}">
                            <div class="flex flex-col sm:flex-row sm:items-start gap-4 sm:gap-12">
                                <div class="w-full sm:w-48 shrink-0">
                                    <h4 class="text-sm font-bold text-slate-900 uppercase">${device.deviceName}</h4>
                                    <span class="text-[10px] font-medium text-slate-400 uppercase tracking-tighter">${not empty device.imei ? device.imei : 'NO SN'}</span>
                                </div>
                                <div class="flex-grow">
                                    <p class="text-sm text-slate-600 leading-relaxed mb-3">${device.issue}</p>
                                    <span class="inline-block text-[10px] font-black uppercase tracking-widest
                                        ${device.status == 2 ? 'text-emerald-600' : (device.status == 3 ? 'text-rose-600' : 'text-slate-400')}">
                                        <c:choose>
                                            <c:when test="${device.status == 0}"><spring:message code="device.status.diagnostics" /></c:when>
                                            <c:when test="${device.status == 1}"><spring:message code="device.status.progress" /></c:when>
                                            <c:when test="${device.status == 2}"><spring:message code="device.status.ready" /></c:when>
                                            <c:otherwise><spring:message code="device.status.notfixed" /></c:otherwise>
                                        </c:choose>
                                    </span>

                                    <!-- Notes / Updates timeline -->
                                    <c:if test="${not empty device.notes}">
                                        <div class="mt-4 pt-4 border-t border-slate-100">
                                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-2">
                                                <spring:message code="device.note.updates" />
                                            </span>
                                            <div class="space-y-2 relative before:absolute before:start-[5px] before:top-1 before:bottom-1 before:w-px before:bg-slate-100">
                                                <c:forEach var="note" items="${device.notes}">
                                                    <div class="flex gap-3 ps-5 relative">
                                                        <span class="absolute start-0 top-1.5 w-2.5 h-2.5 rounded-full bg-white border-2 border-slate-300 flex-shrink-0"></span>
                                                        <div>
                                                            <span class="text-[10px] font-mono text-slate-400 block">${note.formattedTime}</span>
                                                            <span class="text-xs text-slate-700 font-medium leading-relaxed">${note.content}</span>
                                                        </div>
                                                    </div>
                                                </c:forEach>
                                            </div>
                                        </div>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Summary Footer -->
                    <div class="bg-slate-50 rounded-2xl p-8 flex flex-col sm:flex-row justify-between items-center gap-6">
                        <div class="text-center sm:text-start">
                            <span class="text-[10px] font-bold text-slate-400 uppercase tracking-widest block mb-1"><spring:message code="home.registry.code" /></span>
                            <span class="text-xs font-mono font-bold text-slate-900 uppercase">${repair.trackingCode}</span>
                        </div>
                        <div class="text-center sm:text-end">
                            <span class="text-[10px] font-bold text-slate-400 uppercase tracking-widest block mb-1"><spring:message code="home.total.estimated" /></span>
                            <span class="text-2xl font-black text-slate-900">
                                <fmt:formatNumber value="${repair.totalPrice}" minFractionDigits="0"/> DH
                            </span>
                        </div>
                    </div>
                </div>
            </c:if>
        </div>
    </jsp:body>
</t:homeLayout>
