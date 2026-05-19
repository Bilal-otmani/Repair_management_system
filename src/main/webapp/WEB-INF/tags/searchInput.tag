<%@tag description="Search Input" pageEncoding="utf-8"%>
<%@attribute name="name" required="true" %>
<%@attribute name="value" required="false" %>
<%@attribute name="placeholder" required="false" %>
<div class="relative w-full md:w-64">
    <input type="text" name="${name}" value="${value}" placeholder="${placeholder}" 
           class="w-full pl-10 pr-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none">
    <div class="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400">
        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path></svg>
    </div>
</div>
