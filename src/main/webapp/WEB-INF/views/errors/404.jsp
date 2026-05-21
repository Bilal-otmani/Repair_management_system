<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<t:dashboardLayout title="404 - Not Found">
    <jsp:body>
        <div class="min-h-[70vh] flex flex-col items-center justify-center px-6 text-center">
            <div class="w-24 h-24 bg-red-50 rounded-full flex items-center justify-center mb-8">
                <svg class="w-12 h-12 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9.172 9.172a4 4 0 015.656 0M9 10h.01M15 10h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                </svg>
            </div>
            <h1 class="text-6xl font-black text-slate-900 mb-4 tracking-tighter">404</h1>
            <h2 class="text-2xl font-bold text-slate-700 mb-6 capitalize">Resource Not Found</h2>
            <p class="text-slate-500 max-w-md mb-10 font-medium">
                ${not empty message ? message : "The page or record you are looking for has been moved or doesn't exist in our terminal."}
            </p>
            <a href="${pageContext.request.contextPath}/dashboard/repairs" class="btn-primary px-10 py-4 rounded-2xl shadow-xl shadow-red-100 uppercase tracking-widest text-xs font-bold">
                Return to Database
            </a>
        </div>
    </jsp:body>
</t:dashboardLayout>
