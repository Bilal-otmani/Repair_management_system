<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="auth.profile.title" var="pageTitle"/>
<spring:message code="auth.profile.role.admin" var="roleAdmin"/>
<spring:message code="auth.profile.role.owner" var="roleOwner"/>
<spring:message code="auth.profile.role.repairer" var="roleRepairer"/>
<spring:message code="auth.profile.role.user" var="roleUser"/>
<spring:message code="auth.profile.not.set" var="notSet"/>
<spring:message code="auth.profile.not.set.f" var="notSetF"/>
<spring:message code="common.username" var="usernameLabel"/>
<spring:message code="common.phone" var="phoneLabel"/>
<spring:message code="common.address" var="addressLabel"/>
<spring:message code="auth.profile.section.edit" var="sectionEdit"/>
<spring:message code="auth.profile.edit.heading" var="editHeading"/>
<spring:message code="common.firstname" var="firstnameLabel"/>
<spring:message code="common.lastname" var="lastnameLabel"/>
<spring:message code="common.professional.info" var="professionalInfo"/>
<spring:message code="common.company" var="companyLabel"/>
<spring:message code="common.tax.number" var="taxNumberLabel"/>
<spring:message code="common.license" var="licenseLabel"/>
<spring:message code="common.website" var="websiteLabel"/>
<spring:message code="common.description" var="descriptionLabel"/>
<spring:message code="common.specialization" var="specializationLabel"/>
<spring:message code="auth.profile.availability" var="availabilityLabel"/>
<spring:message code="auth.profile.available" var="available"/>
<spring:message code="auth.profile.unavailable" var="unavailable"/>
<spring:message code="common.certification" var="certificationLabel"/>
<spring:message code="common.skills" var="skillsLabel"/>
<spring:message code="auth.profile.save" var="saveBtn"/>
<spring:message code="auth.profile.security" var="securityLabel"/>
<spring:message code="auth.profile.change.password" var="changePasswordHeading"/>
<spring:message code="common.current.password" var="currentPasswordLabel"/>
<spring:message code="common.new.password" var="newPasswordLabel"/>
<spring:message code="auth.profile.confirm.password" var="confirmLabel"/>
<spring:message code="auth.profile.change.password.btn" var="changePasswordBtn"/>

<t:dashboardLayout title="${pageTitle}" activePage="profile">
    <div class="max-w-3xl mx-auto space-y-5">

        <!-- Flash messages -->
        <c:if test="${not empty success}">
            <div class="bg-green-50 border border-green-200 text-green-700 px-4 py-3 rounded-xl text-sm flex items-center gap-3">
                <svg class="w-4 h-4 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"/>
                </svg>
                ${success}
            </div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl text-sm">
                ${error}
            </div>
        </c:if>

        <!-- Avatar + identity card -->
        <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
            <div class="px-6 py-5 border-b border-slate-100 flex items-center gap-5">
                <div class="w-16 h-16 rounded-2xl overflow-hidden border border-slate-100 bg-slate-50 flex items-center justify-center shrink-0">
                    <c:choose>
                        <c:when test="${not empty user.profileImage}">
                            <img src="${pageContext.request.contextPath}/uploads/profiles/${user.profileImage}" class="w-full h-full object-cover" alt="Profile">
                        </c:when>
                        <c:otherwise>
                            <img src="https://ui-avatars.com/api/?name=${user.firstName}+${user.lastName}&background=0f172a&color=fff&size=128" class="w-full h-full object-cover" alt="Profile">
                        </c:otherwise>
                    </c:choose>
                </div>
                <div>
                    <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-0.5">
                        <c:choose>
                            <c:when test="${user.role == 'ADMIN'}">${roleAdmin}</c:when>
                            <c:when test="${user.role == 'OWNER'}">${roleOwner}</c:when>
                            <c:when test="${user.role == 'REPARATOR'}">${roleRepairer}</c:when>
                            <c:otherwise>${roleUser}</c:otherwise>
                        </c:choose>
                    </p>
                    <h2 class="text-lg font-bold text-slate-900">${user.firstName} ${user.lastName}</h2>
                    <p class="text-sm text-slate-500">${user.email}</p>
                </div>
            </div>
            <div class="grid grid-cols-2 sm:grid-cols-3 divide-x divide-slate-100 px-0">
                <div class="px-6 py-4">
                    <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-1">${usernameLabel}</p>
                    <p class="text-sm font-semibold text-slate-900"><sec:authentication property="name" /></p>
                </div>
                <div class="px-6 py-4">
                    <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-1">${phoneLabel}</p>
                    <p class="text-sm font-semibold text-slate-900">
                        <c:choose>
                            <c:when test="${not empty user.phoneNumber}">${user.phoneNumber}</c:when>
                            <c:otherwise><span class="text-slate-400 font-normal">${notSet}</span></c:otherwise>
                        </c:choose>
                    </p>
                </div>
                <div class="px-6 py-4 col-span-2 sm:col-span-1">
                    <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-1">${addressLabel}</p>
                    <p class="text-sm font-semibold text-slate-900">
                        <c:choose>
                            <c:when test="${not empty user.address}">${user.address}</c:when>
                            <c:otherwise><span class="text-slate-400 font-normal">${notSetF}</span></c:otherwise>
                        </c:choose>
                    </p>
                </div>
            </div>
        </div>

        <!-- Edit profile form -->
        <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
            <div class="px-6 py-4 border-b border-slate-100">
                <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-0.5">${sectionEdit}</p>
                <h3 class="text-base font-bold text-slate-900">${editHeading}</h3>
            </div>
            <div class="p-6">
                <form:form action="${pageContext.request.contextPath}/profile/update" method="post" modelAttribute="updateProfileRequest" enctype="multipart/form-data">
                    <!-- Profile Image Upload -->
                    <div class="mb-8 flex flex-col items-center sm:items-start sm:flex-row sm:gap-6">
                        <div class="relative group mb-4 sm:mb-0">
                            <div class="w-24 h-24 rounded-2xl overflow-hidden border-4 border-slate-50 shadow-lg bg-slate-100 flex items-center justify-center">
                                <c:choose>
                                    <c:when test="${not empty user.profileImage}">
                                        <img id="profilePreview" src="${pageContext.request.contextPath}/uploads/profiles/${user.profileImage}" class="w-full h-full object-cover" alt="Profile">
                                    </c:when>
                                    <c:otherwise>
                                        <img id="profilePreview" src="https://ui-avatars.com/api/?name=${user.firstName}+${user.lastName}&background=0f172a&color=fff&size=128" class="w-full h-full object-cover" alt="Profile">
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <label for="profileImageFile" class="absolute bottom-[-8px] right-[-8px] w-8 h-8 bg-red-600 text-white rounded-xl flex items-center justify-center shadow-lg cursor-pointer hover:bg-red-700 transition-all">
                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                                <input type="file" id="profileImageFile" name="profileImageFile" class="hidden" accept="image/*" onchange="previewImage(this)">
                            </label>
                        </div>
                        <div class="text-center sm:text-start pt-2">
                            <p class="text-[11px] font-bold text-slate-900 uppercase tracking-widest mb-1">Ma photo</p>
                            <p class="text-[10px] text-slate-400 font-medium leading-relaxed">Format JPG, PNG. Max 2MB.</p>
                        </div>
                    </div>

                    <div class="grid grid-cols-1 sm:grid-cols-2 gap-4 mb-4">
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="firstName">${firstnameLabel}</label>
                            <form:input path="firstName" id="firstName" value="${user.firstName}"
                                        class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="lastName">${lastnameLabel}</label>
                            <form:input path="lastName" id="lastName" value="${user.lastName}"
                                        class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="phoneNumber">${phoneLabel}</label>
                            <form:input path="phoneNumber" id="phoneNumber" value="${user.phoneNumber}"
                                        class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="address">${addressLabel}</label>
                            <textarea id="address" name="address" rows="1"
                                      class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white resize-none">${user.address}</textarea>
                        </div>
                    </div>

                    <!-- Owner-specific fields -->
                    <c:if test="${user.role == 'OWNER'}">
                        <div class="pt-4 mt-2 border-t border-slate-100">
                            <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-4">${professionalInfo}</p>
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="companyName">${companyLabel}</label>
                                    <form:input path="companyName" id="companyName" value="${owner.companyName}"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="taxNumber">${taxNumberLabel}</label>
                                    <form:input path="taxNumber" id="taxNumber" value="${owner.taxNumber}"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="businessLicense">${licenseLabel}</label>
                                    <form:input path="businessLicense" id="businessLicense" value="${owner.businessLicense}"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="website">${websiteLabel}</label>
                                    <form:input path="website" id="website" value="${owner.website}"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                </div>
                                <div class="sm:col-span-2">
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="companyDescription">${descriptionLabel}</label>
                                    <textarea id="companyDescription" name="companyDescription" rows="2"
                                              class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white resize-none">${owner.companyDescription}</textarea>
                                </div>
                            </div>
                        </div>
                    </c:if>

                    <!-- Repairer-specific fields -->
                    <c:if test="${user.role == 'REPARATOR'}">
                        <div class="pt-4 mt-2 border-t border-slate-100">
                            <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-4">${professionalInfo}</p>
                            <div class="grid grid-cols-1 sm:grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="specialization">${specializationLabel}</label>
                                    <form:input path="specialization" id="specialization" value="${repairer.specialization}"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="available">${availabilityLabel}</label>
                                    <form:select path="available" id="available"
                                                 class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white">
                                        <form:option value="true">${available}</form:option>
                                        <form:option value="false">${unavailable}</form:option>
                                    </form:select>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="certification">${certificationLabel}</label>
                                    <form:input path="certification" id="certification" value="${repairer.certification}"
                                                class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white"/>
                                </div>
                                <div>
                                    <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="skills">${skillsLabel}</label>
                                    <textarea id="skills" name="skills" rows="2"
                                              class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white resize-none">${repairer.skills}</textarea>
                                </div>
                            </div>
                        </div>
                    </c:if>

                    <div class="flex justify-end mt-5">
                        <button type="submit"
                                class="bg-red-600 hover:bg-red-700 text-white font-bold py-2.5 px-6 rounded-xl transition-colors text-sm">
                            ${saveBtn}
                        </button>
                    </div>
                </form:form>
            </div>
        </div>

        <!-- Change password card -->
        <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
            <div class="px-6 py-4 border-b border-slate-100">
                <p class="text-[11px] font-bold text-slate-400 uppercase tracking-wider mb-0.5">${securityLabel}</p>
                <h3 class="text-base font-bold text-slate-900">${changePasswordHeading}</h3>
            </div>
            <div class="p-6">
                <c:if test="${not empty passwordError}">
                    <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded-xl mb-5 text-sm">
                        ${passwordError}
                    </div>
                </c:if>
                <form:form action="${pageContext.request.contextPath}/profile/change-password" method="post" modelAttribute="changePasswordRequest">
                    <div class="grid grid-cols-1 sm:grid-cols-3 gap-4">
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="currentPassword">${currentPasswordLabel}</label>
                            <div class="relative">
                                <form:password path="currentPassword" id="currentPassword"
                                               class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white pr-12"
                                               required="required" placeholder="••••••••"/>
                                <button type="button" onclick="togglePwd('currentPassword', this)"
                                        class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 transition-colors">
                                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                    </svg>
                                </button>
                            </div>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="newPassword">${newPasswordLabel}</label>
                            <div class="relative">
                                <form:password path="newPassword" id="newPassword"
                                               class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white pr-12"
                                               required="required" placeholder="Min. 6 caractères"/>
                                <button type="button" onclick="togglePwd('newPassword', this)"
                                        class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 transition-colors">
                                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                    </svg>
                                </button>
                            </div>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2" for="confirmPassword">${confirmLabel}</label>
                            <div class="relative">
                                <form:password path="confirmPassword" id="confirmPassword"
                                               class="w-full border border-slate-200 rounded-xl px-4 py-2.5 text-sm text-slate-900 focus:outline-none focus:ring-2 focus:ring-red-500 focus:border-transparent bg-white pr-12"
                                               required="required" placeholder="Répétez"/>
                                <button type="button" onclick="togglePwd('confirmPassword', this)"
                                        class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600 transition-colors">
                                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/>
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/>
                                    </svg>
                                </button>
                            </div>
                        </div>
                    </div>
                    <div class="flex justify-end mt-5">
                        <button type="submit"
                                class="bg-slate-900 hover:bg-slate-800 text-white font-bold py-2.5 px-6 rounded-xl transition-colors text-sm">
                            ${changePasswordBtn}
                        </button>
                    </div>
                </form:form>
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
</t:dashboardLayout>
