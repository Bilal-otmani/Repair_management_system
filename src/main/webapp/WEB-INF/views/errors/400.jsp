<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<t:dashboardLayout title="400 - Bad Request">
    <jsp:body>
        <div class="min-h-[70vh] flex flex-col items-center justify-center px-6 text-center">
            <div class="w-24 h-24 bg-amber-50 rounded-full flex items-center justify-center mb-8">
                <svg class="w-12 h-12 text-amber-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"></path>
                </svg>
            </div>
            <h1 class="text-6xl font-black text-slate-900 mb-4 tracking-tighter">400</h1>
            <h2 class="text-2xl font-bold text-slate-700 mb-6 capitalize">Validation Error</h2>
            <p class="text-slate-500 max-w-md mb-10 font-medium">
                ${not empty message ? message : "The request parameters are invalid or missing required technical data."}
            </p>
            <a href="${pageContext.request.contextPath}/dashboard/repairs" class="btn-primary px-10 py-4 rounded-2xl shadow-xl shadow-red-100 uppercase tracking-widest text-xs font-bold">
                Return to Database
            </a>
        </div>
    </jsp:body>
</t:dashboardLayout>
