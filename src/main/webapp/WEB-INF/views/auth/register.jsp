<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="auth.register.title" var="pageTitle"/>
<spring:message code="auth.register.badge" var="badge"/>
<spring:message code="auth.register.subtitle" var="subtitle"/>
<spring:message code="auth.register.section.personal" var="sectionPersonal"/>
<spring:message code="common.firstname" var="firstnameLabel"/>
<spring:message code="common.lastname" var="lastnameLabel"/>
<spring:message code="common.phone" var="phoneLabel"/>
<spring:message code="common.address" var="addressLabel"/>
<spring:message code="auth.register.section.account" var="sectionAccount"/>
<spring:message code="common.username" var="usernameLabel"/>
<spring:message code="common.email" var="emailLabel"/>
<spring:message code="common.password" var="passwordLabel"/>
<spring:message code="common.confirm.password" var="confirmPasswordLabel"/>
<spring:message code="auth.register.section.professional" var="sectionProfessional"/>
<spring:message code="auth.register.company.name" var="companyNameLabel"/>
<spring:message code="auth.register.tax.number" var="taxNumberLabel"/>
<spring:message code="auth.register.license" var="licenseLabel"/>
<spring:message code="common.website" var="websiteLabel"/>
<spring:message code="auth.register.company.desc" var="companyDescLabel"/>
<spring:message code="auth.register.company.desc.placeholder" var="companyDescPlaceholder"/>
<spring:message code="auth.register.already.account" var="alreadyAccount"/>
<spring:message code="auth.register.login" var="loginLink"/>
<spring:message code="auth.register.submit" var="submitBtn"/>

<t:homeLayout title="${pageTitle}">
    <div class="flex-grow flex items-center justify-center py-12 px-4">
        <div class="w-full max-w-2xl">
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-6 border-b border-slate-100">
                    <p class="text-[11px] font-bold uppercase tracking-[0.2em] text-red-600 mb-2">${badge}</p>
                    <h1 class="text-2xl font-bold text-slate-900">${pageTitle}</h1>
                    <p class="text-sm text-slate-500 mt-1">${subtitle}</p>
                </div>

                <div class="p-8">
                    <c:if test="${not empty error}">
                        <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl mb-6 text-sm">
                            ${error}
                        </div>
                    </c:if>

                    <form:form action="${pageContext.request.contextPath}/register" method="post" modelAttribute="registerRequest" enctype="multipart/form-data">
                        
                        <!-- Profile Image Section -->
                        <div class="mb-10 flex flex-col items-center">
                            <div class="relative group">
                                <div class="w-32 h-32 rounded-3xl overflow-hidden border-4 border-slate-50 shadow-xl bg-slate-100 flex items-center justify-center">
                                    <img id="profilePreview" src="https://ui-avatars.com/api/?name=User&background=0f172a&color=fff&size=128" class="w-full h-full object-cover" alt="Profile">
                                </div>
                                <label for="profileImageFile" class="absolute bottom-[-10px] right-[-10px] w-10 h-10 bg-red-600 text-white rounded-2xl flex items-center justify-center shadow-lg cursor-pointer hover:bg-red-700 transition-all">
                                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                                    <input type="file" id="profileImageFile" name="profileImageFile" class="hidden" accept="image/*" onchange="previewImage(this)">
                                </label>
                            </div>
                            <p class="text-[10px] font-bold text-slate-400 uppercase tracking-widest mt-4">Photo de profil (Optionnel)</p>
                        </div>

                        <!-- Section: Personal -->
                        <div class="mb-7">
                            <p class="text-[11px] font-bold text-slate-400 uppercase tracking-[0.15em] mb-4 pb-2 border-b border-slate-100">
                                ${sectionPersonal}
                            </p>
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="firstName">${firstnameLabel} *</label>
                                    <form:input path="firstName" id="firstName"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"
                                                required="required"/>
                                    <form:errors path="firstName" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="lastName">${lastnameLabel} *</label>
                                    <form:input path="lastName" id="lastName"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"
                                                required="required"/>
                                    <form:errors path="lastName" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="phoneNumber">${phoneLabel}</label>
                                    <form:input path="phoneNumber" id="phoneNumber"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                    <form:errors path="phoneNumber" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="address">${addressLabel}</label>
                                    <form:input path="address" id="address"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                    <form:errors path="address" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                            </div>
                        </div>

                        <!-- Section: Account -->
                        <div class="mb-7">
                            <p class="text-[11px] font-bold text-slate-400 uppercase tracking-[0.15em] mb-4 pb-2 border-b border-slate-100">
                                ${sectionAccount}
                            </p>
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="username">${usernameLabel} *</label>
                                    <form:input path="username" id="username"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"
                                                required="required"/>
                                    <form:errors path="username" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="email">${emailLabel} *</label>
                                    <form:input path="email" id="email" type="email"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"
                                                required="required"/>
                                    <form:errors path="email" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="password">${passwordLabel} *</label>
                                    <div class="relative">
                                        <form:password path="password" id="password"
                                                       class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white pr-12"
                                                       required="required" placeholder="Min. 6 caractères"/>
                                        <button type="button" onclick="togglePwd('password', this)"
                                                class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 transition-colors">
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                            </svg>
                                        </button>
                                    </div>
                                    <form:errors path="password" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="confirmPassword">${confirmPasswordLabel} *</label>
                                    <div class="relative">
                                        <form:password path="confirmPassword" id="confirmPassword"
                                                       class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white pr-12"
                                                       required="required" placeholder="Répétez le mot de passe"/>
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
                            </div>
                        </div>

                        <!-- Section: Professional -->
                        <div class="mb-7">
                            <p class="text-[11px] font-bold text-slate-400 uppercase tracking-[0.15em] mb-4 pb-2 border-b border-slate-100">
                                ${sectionProfessional}
                            </p>
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="companyName">${companyNameLabel}</label>
                                    <form:input path="companyName" id="companyName"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"
                                                required="required"/>
                                    <form:errors path="companyName" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="taxNumber">${taxNumberLabel}</label>
                                    <form:input path="taxNumber" id="taxNumber"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                    <form:errors path="taxNumber" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="businessLicense">${licenseLabel}</label>
                                    <form:input path="businessLicense" id="businessLicense"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                    <form:errors path="businessLicense" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="website">${websiteLabel}</label>
                                    <form:input path="website" id="website" type="url"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"
                                                placeholder="https://"/>
                                    <form:errors path="website" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                                <div class="sm:col-span-2">
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="companyDescription">${companyDescLabel}</label>
                                    <form:textarea path="companyDescription" id="companyDescription" rows="3"
                                                   class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white resize-none"
                                                   placeholder="${companyDescPlaceholder}"/>
                                    <form:errors path="companyDescription" cssClass="text-red-500 text-xs mt-1 block"/>
                                </div>
                            </div>
                        </div>

                        <div class="flex flex-col sm:flex-row items-center justify-between gap-4">
                            <p class="text-sm text-slate-500">
                                ${alreadyAccount}
                                <a href="${pageContext.request.contextPath}/login" class="text-red-600 hover:text-red-700 font-semibold">
                                    ${loginLink}
                                </a>
                            </p>
                            <button type="submit"
                                    class="bg-red-600 hover:bg-red-700 text-white font-bold py-2.5 px-8 rounded-xl transition-colors text-sm">
                                ${submitBtn}
                            </button>
                        </div>

                    </form:form>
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

        function previewImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    document.getElementById('profilePreview').src = e.target.result;
                }
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</t:homeLayout>
