<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="admin.owners.title" var="pageTitle"/>
<spring:message code="admin.owners.subtitle" var="subtitle"/>
<spring:message code="admin.owners.add" var="addBtn"/>
<spring:message code="common.search" var="search"/>
<spring:message code="admin.owners.search.placeholder" var="searchPlaceholder"/>
<spring:message code="admin.owners.filter.account" var="accountLabel"/>
<spring:message code="common.all" var="all"/>
<spring:message code="common.active" var="active"/>
<spring:message code="common.blocked" var="blocked"/>
<spring:message code="common.per.page" var="perPage"/>
<spring:message code="admin.owners.col.owner" var="colOwner"/>
<spring:message code="admin.owners.col.contact" var="colContact"/>
<spring:message code="admin.owners.col.company" var="colCompany"/>
<spring:message code="admin.owners.col.resources" var="colResources"/>
<spring:message code="admin.owners.col.account" var="colAccount"/>
<spring:message code="common.actions" var="actions"/>
<spring:message code="common.stores" var="storesLabel"/>
<spring:message code="common.repairers" var="repairersLabel"/>
<spring:message code="admin.owners.none" var="noneFound"/>
<spring:message code="admin.owners.create.title" var="createTitle"/>
<spring:message code="admin.owners.create.subtitle" var="createSubtitle"/>
<spring:message code="admin.owners.create.btn" var="createBtn"/>
<spring:message code="common.username" var="usernameLabel"/>
<spring:message code="common.email" var="emailLabel"/>
<spring:message code="common.phone" var="phoneLabel"/>
<spring:message code="common.firstname" var="firstnameLabel"/>
<spring:message code="common.lastname" var="lastnameLabel"/>
<spring:message code="common.password" var="passwordLabel"/>
<spring:message code="common.confirm.password" var="confirmPasswordLabel"/>
<spring:message code="common.company" var="companyLabel"/>
<spring:message code="common.tax.number" var="taxNumberLabel"/>
<spring:message code="common.license" var="licenseLabel"/>
<spring:message code="common.website" var="websiteLabel"/>
<spring:message code="common.address" var="addressLabel"/>
<spring:message code="common.description" var="descriptionLabel"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="common.confirm.delete" var="confirmDelete"/>
<spring:message code="common.irreversible" var="irreversible"/>
<spring:message code="common.delete" var="deleteBtn"/>

<t:dashboardLayout title="${pageTitle}" activePage="adminOwners">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Header Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6">
                <div class="flex flex-col lg:flex-row lg:items-start justify-between gap-5">
                    <div class="min-w-0">
                        <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">${pageTitle}</h1>
                        <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${subtitle}</span>
                    </div>
                    <button type="button" onclick="openModal('createOwnerModal')"
                            class="inline-flex items-center justify-center gap-2 w-full sm:w-auto px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">
                        <span class="text-lg leading-none">+</span>
                        <span>${addBtn}</span>
                    </button>
                </div>

                <!-- Filter Bar -->
                <div class="mt-5 grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-3 items-end">
                    <div class="sm:col-span-2">
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${search}</label>
                        <input id="ownersSearch" type="text" placeholder="${searchPlaceholder}"
                               class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                    </div>
                    <div>
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${accountLabel}</label>
                        <select id="ownersAccountFilter"
                                class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                            <option value="">${all}</option>
                            <option value="active">${active}</option>
                            <option value="blocked">${blocked}</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${perPage}</label>
                        <select id="ownersPageSize"
                                class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                            <option value="5">5</option>
                            <option value="10" selected>10</option>
                            <option value="25">25</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Owners Table -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="overflow-x-auto">
                    <table id="ownersTable" class="min-w-full">
                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-200">
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colOwner}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colContact}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colCompany}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colResources}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colAccount}</th>
                                <th class="px-6 py-3 text-right text-[11px] font-bold text-slate-500 uppercase tracking-wider">${actions}</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100">
                            <c:forEach var="owner" items="${owners}">
                                <tr class="group hover:bg-slate-50 transition-colors" data-row="true" data-account="${owner.blocked ? 'blocked' : 'active'}">
                                    <td class="px-6 py-4">
                                        <div class="text-sm font-bold text-slate-900">${owner.firstName} ${owner.lastName}</div>
                                        <div class="text-xs text-slate-400 mt-0.5">${owner.username}</div>
                                    </td>
                                    <td class="px-6 py-4">
                                        <div class="text-sm font-bold text-slate-900">${owner.email}</div>
                                        <div class="text-xs text-slate-400 mt-0.5">${owner.phoneNumber}</div>
                                    </td>
                                    <td class="px-6 py-4">
                                        <div class="text-sm font-bold text-slate-900">${owner.companyName}</div>
                                        <div class="text-xs text-slate-400 mt-0.5">${owner.taxNumber}</div>
                                    </td>
                                    <td class="px-6 py-4">
                                        <div class="flex flex-col gap-1">
                                            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-sky-50 text-sky-700 border border-sky-100">
                                                ${fn:length(owner.stores)} ${storesLabel}
                                            </span>
                                            <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-sky-50 text-sky-700 border border-sky-100">
                                                ${fn:length(owner.repairers)} ${repairersLabel}
                                            </span>
                                        </div>
                                    </td>
                                    <td class="px-6 py-4">
                                        <c:choose>
                                            <c:when test="${owner.blocked}">
                                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-red-50 text-red-700 border border-red-100">${blocked}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-emerald-50 text-emerald-700 border border-emerald-100">${active}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex justify-end gap-2">
                                            <a href="${pageContext.request.contextPath}/admin/owners/${owner.id}/edit"
                                               class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-500 hover:text-slate-700 hover:bg-slate-50 rounded-xl transition-colors" title="Modifier">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/></svg>
                                            </a>
                                            <c:choose>
                                                <c:when test="${owner.blocked}">
                                                    <form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/unblock" method="post" class="inline">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button type="submit" class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-emerald-500 hover:text-emerald-700 hover:bg-emerald-50 hover:border-emerald-100 rounded-xl transition-colors" title="Débloquer">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 11V7a4 4 0 118 0m-4 8v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2z"/></svg>
                                                        </button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/block" method="post" class="inline">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button type="submit" class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-amber-500 hover:text-amber-700 hover:bg-amber-50 hover:border-amber-100 rounded-xl transition-colors" title="Bloquer">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zM10 7a4 4 0 118 0v3H6V7z"/></svg>
                                                        </button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                            <button type="button"
                                                    onclick="openDeleteModal('${pageContext.request.contextPath}/admin/owners/${owner.id}/delete', '${owner.firstName} ${owner.lastName}')"
                                                    class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-400 hover:text-red-600 hover:bg-red-50 hover:border-red-100 rounded-xl transition-colors" title="Supprimer">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty owners}">
                                <tr>
                                    <td colspan="6" class="px-8 py-24 text-center">
                                        <p class="text-sm font-bold text-slate-300">${noneFound}</p>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                <div class="px-6 py-4 border-t border-slate-100 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <span id="ownersResultLabel" class="text-xs font-bold text-slate-400"></span>
                    <div id="ownersPagination" class="flex items-center gap-2"></div>
                </div>
            </div>

        </div>

        <!-- Create Owner Modal -->
        <div id="createOwnerModal" class="hidden fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/60 backdrop-blur-sm">
            <div class="bg-white w-full max-w-2xl rounded-3xl shadow-2xl overflow-hidden max-h-[90vh] flex flex-col">
                <div class="px-8 py-5 border-b border-slate-100 flex items-center justify-between flex-shrink-0">
                    <div>
                        <h3 class="text-lg font-black text-slate-900 tracking-tight">${createTitle}</h3>
                        <p class="text-[10px] font-bold text-slate-400 uppercase tracking-widest mt-0.5">${createSubtitle}</p>
                    </div>
                    <button onclick="closeModal('createOwnerModal')" class="p-2 hover:bg-slate-100 rounded-xl text-slate-400 hover:text-slate-700 transition-all">
                        <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/></svg>
                    </button>
                </div>
                <div class="p-8 overflow-y-auto">
                    <form:form action="${pageContext.request.contextPath}/admin/owners" method="post" modelAttribute="ownerRequest">
                        <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${usernameLabel} <span class="text-red-500">*</span></label>
                                <form:input path="username" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${emailLabel} <span class="text-red-500">*</span></label>
                                <form:input path="email" type="email" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${phoneLabel}</label>
                                <form:input path="phoneNumber" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${firstnameLabel} <span class="text-red-500">*</span></label>
                                <form:input path="firstName" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${lastnameLabel} <span class="text-red-500">*</span></label>
                                <form:input path="lastName" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${passwordLabel} <span class="text-red-500">*</span></label>
                                <form:password path="password" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${confirmPasswordLabel} <span class="text-red-500">*</span></label>
                                <form:password path="confirmPassword" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${companyLabel}</label>
                                <form:input path="companyName" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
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
                        <div class="flex justify-end gap-3 mt-6">
                            <button type="button" onclick="closeModal('createOwnerModal')"
                                    class="px-4 py-3 rounded-xl border border-slate-200 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">${cancel}</button>
                            <button type="submit"
                                    class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">${createBtn}</button>
                        </div>
                    </form:form>
                </div>
            </div>
        </div>

        <!-- Delete Modal -->
        <div id="deleteModal" class="hidden fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/60 backdrop-blur-sm">
            <div class="bg-white w-full max-w-md rounded-3xl shadow-2xl overflow-hidden">
                <div class="px-8 pt-8 pb-6 text-center">
                    <div class="w-14 h-14 rounded-2xl bg-red-50 border border-red-100 flex items-center justify-center mx-auto mb-5">
                        <svg class="w-7 h-7 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                    </div>
                    <h3 class="text-lg font-black text-slate-900 tracking-tight mb-1">${confirmDelete}</h3>
                    <p id="deleteItemName" class="text-xs font-bold text-red-600 uppercase tracking-widest mb-3"></p>
                    <p class="text-sm text-slate-500 leading-relaxed">${irreversible}</p>
                </div>
                <div class="px-8 pb-8 flex items-center gap-3">
                    <button onclick="closeDeleteModal()" class="flex-1 px-4 py-3 rounded-xl border border-slate-200 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">${cancel}</button>
                    <form id="deleteForm" method="post" class="flex-1">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                        <button type="submit" class="w-full px-4 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-bold text-center transition-colors">${deleteBtn}</button>
                    </form>
                </div>
            </div>
        </div>

        <t:toast />

        <c:if test="${not empty success}">
            <script>document.addEventListener('DOMContentLoaded', () => showToast("${success}"));</script>
        </c:if>
        <c:if test="${not empty error}">
            <script>document.addEventListener('DOMContentLoaded', () => showToast("${error}", 'error'));</script>
        </c:if>

        <script>
            function openModal(id) {
                document.getElementById(id).classList.remove('hidden');
                document.body.classList.add('overflow-hidden');
            }
            function closeModal(id) {
                document.getElementById(id).classList.add('hidden');
                document.body.classList.remove('overflow-hidden');
            }
            function openDeleteModal(action, name) {
                document.getElementById('deleteItemName').textContent = name;
                document.getElementById('deleteForm').action = action;
                document.getElementById('deleteModal').classList.remove('hidden');
                document.body.classList.add('overflow-hidden');
            }
            function closeDeleteModal() {
                document.getElementById('deleteModal').classList.add('hidden');
                document.body.classList.remove('overflow-hidden');
            }
            document.addEventListener('keydown', e => { if (e.key === 'Escape') { closeDeleteModal(); document.querySelectorAll('[id$="Modal"]').forEach(m => { m.classList.add('hidden'); }); document.body.classList.remove('overflow-hidden'); } });

            document.addEventListener('DOMContentLoaded', function () {
                setupClientTable({
                    tableId: 'ownersTable',
                    searchId: 'ownersSearch',
                    pageSizeId: 'ownersPageSize',
                    resultLabelId: 'ownersResultLabel',
                    paginationId: 'ownersPagination',
                    filters: [
                        { id: 'ownersAccountFilter', dataKey: 'account' }
                    ]
                });
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
