<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="auth.reset.title" var="pageTitle"/>
<spring:message code="auth.reset.badge" var="badge"/>
<spring:message code="auth.reset.heading" var="heading"/>
<spring:message code="auth.reset.subtitle" var="subtitle"/>
<spring:message code="common.new.password" var="newPasswordLabel"/>
<spring:message code="auth.reset.new.placeholder" var="newPlaceholder"/>
<spring:message code="common.confirm.password" var="confirmPasswordLabel"/>
<spring:message code="auth.reset.confirm.placeholder" var="confirmPlaceholder"/>
<spring:message code="auth.reset.submit" var="submitBtn"/>
<spring:message code="auth.forgot.back.login" var="backLogin"/>

<t:homeLayout title="${pageTitle}">
    <div class="flex-grow flex items-center justify-center py-12 px-4">
        <div class="w-full max-w-md">
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-6 border-b border-slate-100">
                    <p class="text-[11px] font-bold uppercase tracking-[0.2em] text-red-600 mb-2">${badge}</p>
                    <h1 class="text-2xl font-bold text-slate-900">${heading}</h1>
                    <p class="text-sm text-slate-500 mt-1">${subtitle}</p>
                </div>
                <div class="p-8">
                    <c:if test="${not empty error}">
                        <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl mb-5 text-sm">
                            ${error}
                        </div>
                    </c:if>

                    <form:form action="${pageContext.request.contextPath}/reset-password" method="post" modelAttribute="resetPasswordRequest">
                        <form:hidden path="token"/>

                        <div class="mb-5">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="newPassword">
                                ${newPasswordLabel}
                            </label>
                            <div class="relative">
                                <form:password path="newPassword" id="newPassword"
                                               class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white pr-12"
                                               required="required" minlength="6" placeholder="${newPlaceholder}"/>
                                <button type="button" onclick="togglePwd('newPassword', this)"
                                        class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 transition-colors">
                                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                    </svg>
                                </button>
                            </div>
                            <form:errors path="newPassword" cssClass="text-red-500 text-xs mt-1 block"/>
                        </div>

                        <div class="mb-6">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="confirmPassword">
                                ${confirmPasswordLabel}
                            </label>
                            <div class="relative">
                                <form:password path="confirmPassword" id="confirmPassword"
                                               class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white pr-12"
                                               required="required" minlength="6" placeholder="${confirmPlaceholder}"/>
                                <button type="button" onclick="togglePwd('confirmPassword', this)"
                                        class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 transition-colors">
                                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                    </svg>
                                </button>
                            </div>
                            <form:errors path="confirmPassword" cssClass="text-red-500 text-xs mt-1 block"/>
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

    <script>
        const EYE_OPEN = '<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/></svg>';
        const EYE_OFF  = '<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13.875 18.825A10.05 10.05 0 0112 19c-4.478 0-8.268-2.943-9.543-7a9.97 9.97 0 011.563-3.029m5.858.908a3 3 0 114.243 4.243M9.878 9.878l4.242 4.242M9.88 9.88l-3.29-3.29m7.532 7.532l3.29 3.29M3 3l3.59 3.59m0 0A9.953 9.953 0 0112 5c4.478 0 8.268 2.943 9.543 7a10.025 10.025 0 01-4.132 5.411m0 0L21 21"/></svg>';
        function togglePwd(id, btn) {
            const input = document.getElementById(id);
            const isHidden = input.type === 'password';
            input.type = isHidden ? 'text' : 'password';
            btn.innerHTML = isHidden ? EYE_OFF : EYE_OPEN;
        }
    </script>
</t:homeLayout>
