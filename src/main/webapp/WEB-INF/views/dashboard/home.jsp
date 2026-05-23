<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<spring:message code="nav.dashboard" var="pageTitle"/>

<t:dashboardLayout title="${pageTitle}" activePage="dashboard">
    <jsp:body>
        <div class="max-w-full mx-auto space-y-8">

            <!-- Clean Header -->
            <div class="flex flex-col md:flex-row md:items-end justify-between gap-4 border-b border-slate-100 pb-8">
                <div>
                    <h1 class="text-3xl font-bold text-slate-900 tracking-tight">Dashboard</h1>
                    <p class="text-slate-400 text-sm font-medium mt-1">Hello, <span class="text-slate-900 font-bold">${currentUser.firstName}</span>. Here's your shop overview.</p>
                </div>
                <div class="flex items-center gap-2">
                    <sec:authorize access="hasRole('OWNER')">
                        <a href="${pageContext.request.contextPath}/dashboard/repairs/create" class="px-5 py-2.5 bg-slate-900 text-white text-[11px] font-black uppercase tracking-widest rounded-xl hover:bg-red-600 transition-all">
                            + New Repair
                        </a>
                    </sec:authorize>
                </div>
            </div>

            <!-- Minimal Stats Row -->
            <div class="grid grid-cols-1 sm:grid-cols-3 gap-6">
                <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                    <p class="text-[11px] font-black text-slate-400 uppercase tracking-widest mb-2">Net Revenue</p>
                    <h3 class="text-3xl font-black text-slate-900"><fmt:formatNumber value="${stats.totalRevenue}" maxFractionDigits="0"/> <span class="text-xs font-bold text-slate-300 ml-1">DH</span></h3>
                </div>
                <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                    <p class="text-[11px] font-black text-slate-400 uppercase tracking-widest mb-2">Total Volume</p>
                    <h3 class="text-3xl font-black text-slate-900">${stats.totalRepairs} <span class="text-xs font-bold text-slate-300 ml-1">Repairs</span></h3>
                </div>
                <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                    <p class="text-[11px] font-black text-slate-400 uppercase tracking-widest mb-2">Technician Tips</p>
                    <h3 class="text-3xl font-black text-slate-900"><fmt:formatNumber value="${stats.totalTips}" maxFractionDigits="0"/> <span class="text-xs font-bold text-slate-300 ml-1">DH</span></h3>
                </div>
            </div>

            <!-- Chart & Status Section -->
            <div class="grid grid-cols-1 lg:grid-cols-3 gap-6">
                <!-- Repair Trend Chart -->
                <div class="lg:col-span-2 bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                    <div class="flex items-center justify-between mb-10">
                        <div>
                            <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest">Repair Volume</h4>
                            <p class="text-[10px] font-bold text-slate-400 uppercase mt-1">Monthly Intake Trend</p>
                        </div>
                        <span class="text-[10px] font-bold text-slate-400 bg-slate-50 px-3 py-1.5 rounded-full border border-slate-100">Live Trend</span>
                    </div>
                    <div class="h-[300px]">
                        <canvas id="trendChart"></canvas>
                    </div>
                </div>

                <!-- Status Breakdown -->
                <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                    <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest mb-10">Status Mix</h4>
                    <div class="h-[220px] mb-8">
                        <canvas id="statusChart"></canvas>
                    </div>
                    <div class="grid grid-cols-2 gap-y-4 gap-x-6">
                        <c:forEach var="entry" items="${stats.repairsByStatus}">
                            <div class="flex items-center justify-between border-b border-slate-50 pb-2">
                                <div class="flex items-center gap-2">
                                    <span class="w-2 h-2 rounded-full 
                                        ${entry.key == 'Completed' ? 'bg-emerald-500' : 
                                          entry.key == 'Pending' ? 'bg-red-500' : 
                                          entry.key == 'Delivered' ? 'bg-indigo-500' : 'bg-slate-400'}"></span>
                                    <span class="text-[11px] font-bold text-slate-500">${entry.key}</span>
                                </div>
                                <span class="text-[11px] font-black text-slate-900">${entry.value}</span>
                            </div>
                        </c:forEach>
                    </div>
                </div>
            </div>

            <!-- Performance Lists (Owner only) -->
            <sec:authorize access="hasRole('OWNER')">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                    <!-- Stores -->
                    <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                        <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest mb-8">Store Performance</h4>
                        <div class="space-y-5">
                            <c:forEach var="entry" items="${stats.revenueByStore}" varStatus="loop">
                                <c:if test="${loop.index < 5}">
                                    <div class="flex items-center justify-between group">
                                        <div class="flex items-center gap-3">
                                            <div class="w-8 h-8 rounded-lg bg-slate-50 border border-slate-100 flex items-center justify-center text-[10px] font-black text-slate-400 group-hover:bg-red-50 group-hover:text-red-600 transition-colors uppercase">
                                                ${fn:substring(entry.key, 0, 1)}
                                            </div>
                                            <span class="text-sm font-bold text-slate-700 group-hover:text-red-600 transition-colors">${entry.key}</span>
                                        </div>
                                        <span class="text-xs font-black text-slate-900"><fmt:formatNumber value="${entry.value}" maxFractionDigits="0"/> DH</span>
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>

                    <!-- Techs -->
                    <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                        <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest mb-8">Top Technicians</h4>
                        <div class="space-y-5">
                            <c:forEach var="entry" items="${stats.revenueByRepairer}" varStatus="loop">
                                <c:if test="${loop.index < 5}">
                                    <div class="flex items-center justify-between group">
                                        <div class="flex items-center gap-3">
                                            <img src="https://ui-avatars.com/api/?name=${fn:replace(entry.key, ' ', '+')}&background=f8fafc&color=0f172a&bold=true" class="w-8 h-8 rounded-lg border border-slate-100" alt="">
                                            <span class="text-sm font-bold text-slate-700 group-hover:text-red-600 transition-colors">${entry.key}</span>
                                        </div>
                                        <span class="text-xs font-black text-slate-900"><fmt:formatNumber value="${entry.value}" maxFractionDigits="0"/> DH</span>
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                </div>
            </sec:authorize>

        </div>

        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <script>
            document.addEventListener('DOMContentLoaded', function() {
                Chart.defaults.font.family = "'Inter', sans-serif";
                Chart.defaults.color = '#94a3b8';

                // Trend Chart (Bar Chart for Repair Volume)
                const trendCtx = document.getElementById('trendChart').getContext('2d');
                new Chart(trendCtx, {
                    type: 'bar',
                    data: {
                        labels: [<c:forEach var="m" items="${stats.monthlyRepairs}">"${m.key}",</c:forEach>],
                        datasets: [{
                            data: [<c:forEach var="m" items="${stats.monthlyRepairs}">${m.value},</c:forEach>],
                            backgroundColor: '#1e293b',
                            hoverBackgroundColor: '#ef4444',
                            borderRadius: 8,
                            barThickness: 12
                        }]
                    },
                    options: {
                        responsive: true, maintainAspectRatio: false,
                        plugins: { legend: { display: false } },
                        scales: {
                            y: { beginAtZero: true, grid: { color: '#f8fafc' }, border: { display: false }, ticks: { stepSize: 1, font: { weight: 'bold' } } },
                            x: { grid: { display: false }, border: { display: false }, ticks: { font: { weight: 'bold' } } }
                        }
                    }
                });

                // Status Chart
                const statusCtx = document.getElementById('statusChart').getContext('2d');
                new Chart(statusCtx, {
                    type: 'doughnut',
                    data: {
                        labels: [<c:forEach var="s" items="${stats.repairsByStatus}">"${s.key}",</c:forEach>],
                        datasets: [{
                            data: [<c:forEach var="s" items="${stats.repairsByStatus}">${s.value},</c:forEach>],
                            backgroundColor: ['#ef4444', '#10b981', '#64748b', '#6366f1'],
                            borderWidth: 6,
                            borderColor: '#fff',
                            hoverOffset: 15
                        }]
                    },
                    options: {
                        responsive: true, maintainAspectRatio: false,
                        cutout: '82%',
                        plugins: { legend: { display: false } }
                    }
                });
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
