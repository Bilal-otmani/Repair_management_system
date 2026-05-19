<%@tag description="Form Input Field" pageEncoding="utf-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<%@taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@attribute name="path" required="true" %>
<%@attribute name="label" required="true" %>
<%@attribute name="placeholder" required="false" %>
<%@attribute name="type" required="false" %>
<%@attribute name="step" required="false" %>
<%@attribute name="cssClass" required="false" %>
<%@attribute name="smallLabel" required="false" type="java.lang.Boolean" %>

<div class="space-y-3 ${cssClass}">
    <label class="block font-bold ${smallLabel ? 'text-[10px] text-slate-400 tracking-widest' : 'text-xs text-slate-500 tracking-wide'} uppercase">
        ${label}
    </label>
    <form:input path="${path}" 
                type="${not empty type ? type : 'text'}" 
                step="${step}"
                placeholder="${placeholder}" 
                class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
    <form:errors path="${path}" class="text-[9px] font-bold text-red-600 uppercase tracking-wider mt-2 ml-2 block" />
</div>
