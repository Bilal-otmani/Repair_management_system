<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="auth.forgot.title" var="pageTitle"/>
<spring:message code="auth.forgot.badge" var="badge"/>
<spring:message code="auth.forgot.heading" var="heading"/>
<spring:message code="auth.forgot.subtitle" var="subtitle"/>
<spring:message code="auth.forgot.email.label" var="emailLabel"/>
<spring:message code="auth.forgot.email.placeholder" var="emailPlaceholder"/>
<spring:message code="auth.forgot.submit" var="submitBtn"/>
<spring:message code="auth.forgot.back.login" var="backLogin"/>

<t:homeLayout title="${pageTitle}">
    <div class="flex-grow flex items-center justify-center py-12 px-4">
        <div class="w-full max-w-md">
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-6 border-b border-slate-100">
                    <p class="text-[11px] font-bold uppercase tracking-[0.2em] text-red-600 mb-2">${badge}</p>
                    <h1 class="text-2xl font-bold text-slate-900">${heading}</h1>
                    <p class="text-sm text-slate-500 mt-1">
                        ${subtitle}
                    </p>
                </div>
                <div class="p-8">
                    <c:if test="${not empty error}">
                        <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl mb-5 text-sm">
                            ${error}
                        </div>
                    </c:if>
                    <c:if test="${not empty success}">
                        <div class="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-xl mb-5 text-sm flex items-start gap-3">
                            <svg class="w-4 h-4 text-green-600 mt-0.5 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                            </svg>
                            <span>${success}</span>
                        </div>
                    </c:if>

                    <form:form action="${pageContext.request.contextPath}/forgot-password" method="post" modelAttribute="forgotPasswordRequest">
                        <div class="mb-6">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="email">
                                ${emailLabel}
                            </label>
                            <form:input path="email" id="email" type="email"
                                        class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"
                                        required="required" placeholder="${emailPlaceholder}"/>
                            <form:errors path="email" cssClass="text-red-500 text-xs mt-1 block"/>
                        </div>

                        <button type="submit"
                                class="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-2.5 px-4 rounded-xl transition-colors text-sm mb-5">
                            ${submitBtn}
                        </button>
                    </form:form>

                    <div class="text-center">
                        <a href="${pageContext.request.contextPath}/login"
                           class="text-sm text-slate-500 hover:text-slate-700 font-medium inline-flex items-center gap-1.5">
                            <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 19l-7-7m0 0l7-7m-7 7h18"/>
                            </svg>
                            ${backLogin}
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</t:homeLayout>
