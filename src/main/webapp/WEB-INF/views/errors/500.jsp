<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<t:dashboardLayout title="500 - Server Error">
    <jsp:body>
        <div class="min-h-[70vh] flex flex-col items-center justify-center px-6 text-center">
            <div class="w-24 h-24 bg-slate-100 rounded-full flex items-center justify-center mb-8">
                <svg class="w-12 h-12 text-slate-400" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 4a2 2 0 114 0v1a1 1 0 001 1h3a1 1 0 011 1v3a1 1 0 01-1 1h-1a2 2 0 100 4h1a1 1 0 011 1v3a1 1 0 01-1 1h-3a1 1 0 01-1-1v-1a2 2 0 10-4 0v1a1 1 0 01-1 1H7a1 1 0 01-1-1v-3a1 1 0 00-1-1H4a2 2 0 110-4h1a1 1 0 001-1V7a1 1 0 011-1h3a1 1 0 001-1V4z"></path>
                </svg>
            </div>
            <h1 class="text-6xl font-black text-slate-900 mb-4 tracking-tighter">500</h1>
            <h2 class="text-2xl font-bold text-slate-700 mb-6 capitalize">${not empty title ? title : "Server Error"}</h2>
            <p class="text-slate-500 max-w-md mb-10 font-medium">
                ${not empty message ? message : "Our systems encountered an unexpected technical breakdown. Our engineers are investigating."}
            </p>
            <div class="flex flex-col sm:flex-row items-center gap-4">
                <a href="javascript:location.reload()" class="bg-slate-900 text-white px-10 py-4 rounded-2xl shadow-xl shadow-slate-200 uppercase tracking-widest text-xs font-bold hover:bg-red-600 transition-colors">
                    Retry Request
                </a>
                <a href="${pageContext.request.contextPath}/dashboard/repairs" class="text-slate-400 hover:text-red-600 uppercase tracking-widest text-xs font-bold transition-colors">
                    Back to Terminal
                </a>
            </div>
        </div>
    </jsp:body>
</t:dashboardLayout>
