<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<c:set var="isNew" value="${empty repairer}"/>
<spring:message code="owner.repairer.form.back" var="backLink"/>
<spring:message code="common.username" var="usernameLabel"/>
<spring:message code="common.email" var="emailLabel"/>
<spring:message code="common.phone" var="phoneLabel"/>
<spring:message code="common.firstname" var="firstnameLabel"/>
<spring:message code="common.lastname" var="lastnameLabel"/>
<spring:message code="common.specialization" var="specializationLabel"/>
<spring:message code="owner.repairer.form.experience" var="experienceLabel"/>
<spring:message code="owner.repairer.form.hourly.rate" var="hourlyRateLabel"/>
<spring:message code="common.certification" var="certificationLabel"/>
<spring:message code="owner.repairer.form.assigned.stores" var="assignedStoresLabel"/>
<spring:message code="owner.repairer.form.no.stores" var="noStoresMsg"/>
<spring:message code="common.repairers" var="repairersLabel"/>
<spring:message code="common.address" var="addressLabel"/>
<spring:message code="common.skills" var="skillsLabel"/>
<spring:message code="owner.repairer.form.password.info" var="passwordInfo"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="owner.repairer.form.create.btn" var="createBtn"/>
<spring:message code="owner.repairer.form.save.btn" var="saveBtn"/>
<spring:message code="common.active" var="active"/>
<spring:message code="common.blocked" var="blocked"/>
<c:choose>
    <c:when test="${isNew}">
        <spring:message code="owner.repairers.add" var="pageTitle"/>
    </c:when>
    <c:otherwise>
        <c:set var="pageTitle">Modifier ${repairer.firstName} ${repairer.lastName}</c:set>
    </c:otherwise>
</c:choose>
<c:choose>
    <c:when test="${isNew}">
        <c:set var="formAction" value="${pageContext.request.contextPath}/owner/repairers"/>
    </c:when>
    <c:otherwise>
        <c:set var="formAction" value="${pageContext.request.contextPath}/owner/repairers/${repairer.id}/edit"/>
    </c:otherwise>
</c:choose>

<t:dashboardLayout title="${pageTitle}" activePage="repairers">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Back link -->
            <a href="${pageContext.request.contextPath}/owner/repairers"
               class="inline-flex items-center gap-2 text-sm font-bold text-slate-400 hover:text-slate-700 transition-colors">
                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 19l-7-7 7-7"/>
                </svg>
                ${backLink}
            </a>

            <c:if test="${not empty error}">
                <div class="bg-red-50 border border-red-200 text-red-700 rounded-2xl px-5 py-4 text-sm font-medium">${error}</div>
            </c:if>

            <!-- Form Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-5 border-b border-slate-100 flex items-center justify-between">
                    <div>
                        <p class="text-[11px] font-bold uppercase tracking-[0.2em] text-red-600 mb-1">
                            <c:choose>
                                <c:when test="${isNew}">${pageTitle}</c:when>
                                <c:otherwise>Modification</c:otherwise>
                            </c:choose>
                        </p>
                        <h1 class="text-2xl font-extrabold text-slate-900 tracking-tight">
                            <c:choose>
                                <c:when test="${isNew}">${createBtn}</c:when>
                                <c:otherwise>${repairer.firstName} ${repairer.lastName}</c:otherwise>
                            </c:choose>
                        </h1>
                        <c:if test="${not isNew}">
                            <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${repairer.username}</span>
                        </c:if>
                    </div>
                    <c:if test="${not isNew}">
                        <c:choose>
                            <c:when test="${repairer.blocked}">
                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-red-50 text-red-700 border border-red-100">${blocked}</span>
                            </c:when>
                            <c:otherwise>
                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-emerald-50 text-emerald-700 border border-emerald-100">${active}</span>
                            </c:otherwise>
                        </c:choose>
                    </c:if>
                </div>

                <div class="p-8">
                    <!-- Info banner for create only -->
                    <c:if test="${isNew}">
                        <div class="bg-sky-50 border border-sky-100 rounded-xl px-4 py-3 mb-6 text-xs font-medium text-sky-700 flex items-center gap-2">
                            <svg class="w-4 h-4 text-sky-500 shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                            </svg>
                            ${passwordInfo}
                        </div>
                    </c:if>

                    <form:form action="${formAction}" method="post" modelAttribute="repairerRequest" enctype="multipart/form-data">
                        <!-- Profile Image Section -->
                        <div class="mb-10 flex flex-col items-center">
                            <div class="relative group">
                                <div class="w-32 h-32 rounded-3xl overflow-hidden border-4 border-slate-50 shadow-xl bg-slate-100 flex items-center justify-center">
                                    <c:choose>
                                        <c:when test="${not empty repairer.profileImage}">
                                            <img id="profilePreview" src="${pageContext.request.contextPath}/uploads/profiles/${repairer.profileImage}" class="w-full h-full object-cover" alt="Profile">
                                        </c:when>
                                        <c:otherwise>
                                            <img id="profilePreview" src="https://ui-avatars.com/api/?name=John+Wick&background=random&size=128" class="w-full h-full object-cover" alt="Profile">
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
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">
                                    ${usernameLabel} <span class="text-red-500">*</span>
                                </label>
                                <form:input path="username"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                                <form:errors path="username" cssClass="text-red-500 text-xs mt-1 block"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">
                                    ${emailLabel} <span class="text-red-500">*</span>
                                </label>
                                <form:input path="email" type="email"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                                <form:errors path="email" cssClass="text-red-500 text-xs mt-1 block"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${phoneLabel}</label>
                                <form:input path="phoneNumber"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">
                                    ${firstnameLabel} <span class="text-red-500">*</span>
                                </label>
                                <form:input path="firstName"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                                <form:errors path="firstName" cssClass="text-red-500 text-xs mt-1 block"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">
                                    ${lastnameLabel} <span class="text-red-500">*</span>
                                </label>
                                <form:input path="lastName"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                                <form:errors path="lastName" cssClass="text-red-500 text-xs mt-1 block"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${specializationLabel}</label>
                                <form:input path="specialization"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${experienceLabel}</label>
                                <form:input path="experienceYears" type="number" min="0"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${hourlyRateLabel}</label>
                                <form:input path="hourlyRate" type="number" step="0.01" min="0"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${certificationLabel}</label>
                                <form:input path="certification"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div class="md:col-span-3">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">
                                    ${assignedStoresLabel} <span class="text-red-500">*</span>
                                </label>
                                <div class="border border-slate-200 rounded-xl bg-slate-50 p-3 space-y-1 max-h-48 overflow-y-auto">
                                    <c:choose>
                                        <c:when test="${empty stores}">
                                            <p class="text-xs text-slate-400 py-2 text-center">${noStoresMsg}</p>
                                        </c:when>
                                        <c:otherwise>
                                            <c:forEach var="store" items="${stores}">
                                                <label class="flex items-start gap-3 text-sm cursor-pointer hover:bg-white p-2 rounded-lg transition-colors">
                                                    <form:checkbox path="storeIds" value="${store.id}" cssClass="mt-0.5 accent-red-600"/>
                                                    <span>
                                                        <span class="font-bold text-slate-800">${store.name}</span>
                                                        <span class="text-slate-400 ml-1">(${store.city})</span>
                                                        <span class="block text-[11px] font-medium text-slate-400">${fn:length(store.repairers)} / ${store.maxRepairers} ${repairersLabel}</span>
                                                    </span>
                                                </label>
                                            </c:forEach>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <form:errors path="storeIds" cssClass="text-red-500 text-xs mt-1 block"/>
                            </div>
                            <div class="md:col-span-3">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${addressLabel}</label>
                                <form:input path="address"
                                            class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div class="md:col-span-3">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${skillsLabel}</label>
                                <form:textarea path="skills" rows="3"
                                               class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none resize-none"/>
                            </div>
                        </div>

                        <div class="flex justify-end gap-3 mt-8">
                            <a href="${pageContext.request.contextPath}/owner/repairers"
                               class="px-4 py-3 rounded-xl border border-slate-200 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">
                                ${cancel}
                            </a>
                            <button type="submit"
                                    class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">
                                <c:choose>
                                    <c:when test="${isNew}">${createBtn}</c:when>
                                    <c:otherwise>${saveBtn}</c:otherwise>
                                </c:choose>
                            </button>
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
