<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="admin.owner.form.title" var="pageTitle"/>
<spring:message code="admin.owner.form.back" var="backLink"/>
<spring:message code="common.blocked" var="blocked"/>
<spring:message code="common.active" var="active"/>
<spring:message code="common.username" var="usernameLabel"/>
<spring:message code="common.email" var="emailLabel"/>
<spring:message code="common.phone" var="phoneLabel"/>
<spring:message code="common.firstname" var="firstnameLabel"/>
<spring:message code="common.lastname" var="lastnameLabel"/>
<spring:message code="common.company" var="companyLabel"/>
<spring:message code="common.new.password" var="newPasswordLabel"/>
<spring:message code="admin.owner.form.password.hint" var="passwordHint"/>
<spring:message code="common.confirm.password" var="confirmPasswordLabel"/>
<spring:message code="common.tax.number" var="taxNumberLabel"/>
<spring:message code="common.license" var="licenseLabel"/>
<spring:message code="common.website" var="websiteLabel"/>
<spring:message code="common.address" var="addressLabel"/>
<spring:message code="common.description" var="descriptionLabel"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="common.save" var="saveBtn"/>

<t:dashboardLayout title="${pageTitle}" activePage="adminOwners">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Back link + header -->
            <div>
                <a href="${pageContext.request.contextPath}/admin/owners"
                   class="inline-flex items-center gap-2 text-sm font-bold text-slate-400 hover:text-slate-700 transition-colors mb-4">
                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/></svg>
                    ${backLink}
                </a>
            </div>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border border-red-200 text-red-700 rounded-2xl px-5 py-4 text-sm font-medium">${error}</div>
            </c:if>

            <!-- Form Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-5 border-b border-slate-100 flex items-center justify-between">
                    <div>
                        <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">${owner.firstName} ${owner.lastName}</h1>
                        <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${owner.username}</span>
                    </div>
                    <c:choose>
                        <c:when test="${owner.blocked}">
                            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-red-50 text-red-700 border border-red-100">${blocked}</span>
                        </c:when>
                        <c:otherwise>
                            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-emerald-50 text-emerald-700 border border-emerald-100">${active}</span>
                        </c:otherwise>
                    </c:choose>
                </div>

                <div class="p-8">
                    <form:form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/edit" method="post" modelAttribute="ownerRequest" enctype="multipart/form-data">
                        <!-- Profile Image Section -->
                        <div class="mb-10 flex flex-col items-center">
                            <div class="relative group">
                                <div class="w-32 h-32 rounded-3xl overflow-hidden border-4 border-slate-50 shadow-xl bg-slate-100 flex items-center justify-center">
                                    <c:choose>
                                        <c:when test="${not empty owner.profileImage}">
                                            <img id="profilePreview" src="${pageContext.request.contextPath}/uploads/profiles/${owner.profileImage}" class="w-full h-full object-cover" alt="Profile">
                                        </c:when>
                                        <c:otherwise>
                                            <img id="profilePreview" src="https://ui-avatars.com/api/?name=${owner.firstName}+${owner.lastName}&background=random&size=128" class="w-full h-full object-cover" alt="Profile">
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <label for="profileImageFile" class="absolute bottom-[-10px] right-[-10px] w-10 h-10 bg-red-600 text-white rounded-2xl flex items-center justify-center shadow-lg cursor-pointer hover:bg-red-700 transition-all">
                                    <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                                    <input type="file" id="profileImageFile" name="profileImageFile" class="hidden" accept="image/*" onchange="previewImage(this)">
                                </label>
                            </div>
                            <p class="text-[10px] font-bold text-slate-400 uppercase tracking-widest mt-4">Photo de profil</p>
                        </div>

                        <div class="grid grid-cols-1 md:grid-cols-3 gap-5">
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${usernameLabel}</label>
                                <form:input path="username" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${emailLabel}</label>
                                <form:input path="email" type="email" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${phoneLabel}</label>
                                <form:input path="phoneNumber" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${firstnameLabel}</label>
                                <form:input path="firstName" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${lastnameLabel}</label>
                                <form:input path="lastName" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${companyLabel}</label>
                                <form:input path="companyName" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${newPasswordLabel}</label>
                                <form:password path="password" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                                <p class="text-[10px] text-slate-400 mt-1 font-medium">${passwordHint}</p>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${confirmPasswordLabel}</label>
                                <form:password path="confirmPassword" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${taxNumberLabel}</label>
                                <form:input path="taxNumber" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${licenseLabel}</label>
                                <form:input path="businessLicense" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${websiteLabel}</label>
                                <form:input path="website" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div class="md:col-span-3">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${addressLabel}</label>
                                <form:input path="address" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div class="md:col-span-3">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${descriptionLabel}</label>
                                <form:textarea path="companyDescription" rows="3" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none resize-none"/>
                            </div>
                        </div>

                        <div class="flex justify-end gap-3 mt-8">
                            <a href="${pageContext.request.contextPath}/admin/owners"
                               class="px-4 py-3 rounded-xl border border-slate-200 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">${cancel}</a>
                            <button type="submit"
                                    class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">${saveBtn}</button>
                        </div>
                    </form:form>
                </div>
            </div>

        </div>

        <t:toast />

        <script>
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

        <c:if test="${not empty success}">
            <script>document.addEventListener('DOMContentLoaded', () => showToast("${success}"));</script>
        </c:if>
    </jsp:body>
</t:dashboardLayout>
