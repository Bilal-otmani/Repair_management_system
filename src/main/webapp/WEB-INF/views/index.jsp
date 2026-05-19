<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<t:homeLayout title="Track Repair">
    <jsp:body>
        <div class="max-w-2xl mx-auto px-6 py-12 md:py-24">
            <!-- Simplified Search -->
            <div class="text-center mb-16">
                <h1 class="text-2xl font-bold text-slate-900 mb-2">Track Repair</h1>
                <p class="text-sm text-slate-500 mb-8">Enter your code to view device status</p>
                
                <form action="${pageContext.request.contextPath}/tracking" method="POST" class="relative max-w-sm mx-auto">
                    <input type="text" name="code" value="${currentCode}" placeholder="RMS-XXXX" required
                           class="w-full bg-transparent border-b-2 border-slate-200 py-3 px-1 text-center text-xl font-bold text-slate-900 focus:border-red-600 outline-none transition-colors placeholder:text-slate-200">
                    <button type="submit" class="mt-6 text-[10px] font-black uppercase tracking-[0.2em] text-slate-400 hover:text-red-600 transition-colors">
                        Check Status &rarr;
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
                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest text-center block mb-1">Customer</span>
                            <h2 class="text-xl font-bold text-slate-900 capitalize">${repair.client.name}</h2>
                        </div>
                        <div class="text-right">
                            <span class="text-[10px] font-black text-slate-400 uppercase tracking-widest block mb-1">Status</span>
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
                                            <c:when test="${device.status == 0}">Diagnostics</c:when>
                                            <c:when test="${device.status == 1}">In Progress</c:when>
                                            <c:when test="${device.status == 2}">Ready for Pickup</c:when>
                                            <c:otherwise>Not Fixed</c:otherwise>
                                        </c:choose>
                                    </span>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Simplified Summary Footer -->
                    <div class="bg-slate-50 rounded-2xl p-8 flex flex-col sm:flex-row justify-between items-center gap-6">
                        <div class="text-center sm:text-left">
                            <span class="text-[10px] font-bold text-slate-400 uppercase tracking-widest block mb-1">Registry Code</span>
                            <span class="text-xs font-mono font-bold text-slate-900 uppercase">${repair.trackingCode}</span>
                        </div>
                        <div class="text-center sm:text-right">
                            <span class="text-[10px] font-bold text-slate-400 uppercase tracking-widest block mb-1">Total Estimated</span>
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
