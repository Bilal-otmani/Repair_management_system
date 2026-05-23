<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="owner.repairers.title" var="pageTitle"/>
<spring:message code="owner.repairers.subtitle" var="subtitle"/>
<spring:message code="owner.repairers.generated.password.title" var="genPasswordTitle"/>
<spring:message code="owner.repairers.add" var="addBtn"/>
<spring:message code="common.search" var="search"/>
<spring:message code="owner.repairers.search.placeholder" var="searchPlaceholder"/>
<spring:message code="common.account" var="accountLabel"/>
<spring:message code="common.all" var="all"/>
<spring:message code="common.active" var="active"/>
<spring:message code="common.blocked" var="blocked"/>
<spring:message code="common.per.page" var="perPage"/>
<spring:message code="owner.repairers.col.repairer" var="colRepairer"/>
<spring:message code="owner.repairers.col.specialization" var="colSpecialization"/>
<spring:message code="owner.repairers.col.stores" var="colStores"/>
<spring:message code="owner.repairers.col.rate" var="colRate"/>
<spring:message code="owner.repairers.col.account" var="colAccount"/>
<spring:message code="common.actions" var="actions"/>
<spring:message code="owner.repairers.not.assigned" var="notAssigned"/>
<spring:message code="owner.repairers.none" var="noneFound"/>
<spring:message code="common.confirm.delete" var="confirmDelete"/>
<spring:message code="common.irreversible" var="irreversible"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="common.delete" var="deleteBtn"/>

<t:dashboardLayout title="${pageTitle}" activePage="repairers">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Generated Password Banner -->
            <c:if test="${not empty generatedPassword}">
                <div class="bg-sky-50 border border-sky-200 rounded-2xl px-5 py-4 flex items-start gap-3">
                    <svg class="w-5 h-5 text-sky-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                    <div>
                        <p class="text-sm font-bold text-sky-800">${genPasswordTitle}</p>
                        <p class="text-sm text-sky-700 mt-1">Le mot de passe <span class="font-extrabold font-mono bg-sky-100 px-2 py-0.5 rounded-lg">${generatedPassword}</span> a été envoyé par email au réparateur.</p>
                    </div>
                </div>
            </c:if>

            <!-- Warning Banner -->
            <c:if test="${not empty warning}">
                <div class="bg-amber-50 border border-amber-200 rounded-2xl px-5 py-4 flex items-start gap-3">
                    <svg class="w-5 h-5 text-amber-600 flex-shrink-0 mt-0.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-3L13.732 4c-.77-1.333-2.694-1.333-3.464 0L3.34 16c-.77 1.333.192 3 1.732 3z"/></svg>
                    <p class="text-sm font-medium text-amber-800">${warning}</p>
                </div>
            </c:if>

            <!-- Header Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6">
                <div class="flex flex-col lg:flex-row lg:items-start justify-between gap-5">
                    <div class="min-w-0">
                        <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">${pageTitle}</h1>
                        <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${subtitle}</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/owner/repairers/new"
                       class="inline-flex items-center justify-center gap-2 w-full sm:w-auto px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100 transition-colors">
                        <span class="text-lg leading-none">+</span>
                        <span>${addBtn}</span>
                    </a>
                </div>

                <!-- Filter Bar -->
                <div class="mt-5 grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-3 items-end">
                    <div class="sm:col-span-2">
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${search}</label>
                        <input id="repairersSearch" type="text" placeholder="${searchPlaceholder}"
                               class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                    </div>
                    <div>
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${accountLabel}</label>
                        <select id="repairersAccountFilter"
                                class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                            <option value="">${all}</option>
                            <option value="active">${active}</option>
                            <option value="blocked">${blocked}</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${perPage}</label>
                        <select id="repairersPageSize"
                                class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                            <option value="5">5</option>
                            <option value="10" selected>10</option>
                            <option value="25">25</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Repairers Table -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="overflow-x-auto">
                    <table id="repairersTable" class="min-w-full">
                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-200">
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colRepairer}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colSpecialization}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colStores}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colRate}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colAccount}</th>
                                <th class="px-6 py-3 text-right text-[11px] font-bold text-slate-500 uppercase tracking-wider">${actions}</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100">
                            <c:forEach var="r" items="${repairers}">
                                <tr class="group hover:bg-slate-50 transition-colors"
                                    data-row="true"
                                    data-account="${r.blocked ? 'blocked' : 'active'}">
                                    <td class="px-6 py-4">
                                        <div class="text-sm font-bold text-slate-900">${r.firstName} ${r.lastName}</div>
                                        <div class="text-xs text-slate-400 mt-0.5">${r.username} &middot; ${r.email}</div>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="text-sm font-bold text-slate-900">${r.specialization}</span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <c:choose>
                                            <c:when test="${not empty r.stores}">
                                                <div class="flex flex-wrap gap-1">
                                                    <c:forEach var="store" items="${r.stores}">
                                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-sky-50 text-sky-700 border border-sky-100">${store.name}</span>
                                                    </c:forEach>
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-xs text-slate-400 italic">${notAssigned}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="text-sm font-bold text-slate-900">${r.hourlyRate} DH/h</span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <c:choose>
                                            <c:when test="${r.blocked}">
                                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-red-50 text-red-700 border border-red-100">${blocked}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-emerald-50 text-emerald-700 border border-emerald-100">${active}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex justify-end gap-2">
                                            <a href="${pageContext.request.contextPath}/owner/repairers/${r.id}/edit"
                                               class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-500 hover:text-slate-700 hover:bg-slate-50 rounded-xl transition-colors" title="Modifier">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/></svg>
                                            </a>
                                            <c:choose>
                                                <c:when test="${r.blocked}">
                                                    <form action="${pageContext.request.contextPath}/owner/repairers/${r.id}/unblock" method="post" class="inline">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button type="submit" class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-emerald-500 hover:text-emerald-700 hover:bg-emerald-50 hover:border-emerald-100 rounded-xl transition-colors" title="Débloquer">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 11V7a4 4 0 118 0m-4 8v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2z"/></svg>
                                                        </button>
                                                    </form>
                                                </c:when>
                                                <c:otherwise>
                                                    <form action="${pageContext.request.contextPath}/owner/repairers/${r.id}/block" method="post" class="inline">
                                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                                        <button type="submit" class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-amber-500 hover:text-amber-700 hover:bg-amber-50 hover:border-amber-100 rounded-xl transition-colors" title="Bloquer">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 15v2m-6 4h12a2 2 0 002-2v-6a2 2 0 00-2-2H6a2 2 0 00-2 2v6a2 2 0 002 2zM10 7a4 4 0 118 0v3H6V7z"/></svg>
                                                        </button>
                                                    </form>
                                                </c:otherwise>
                                            </c:choose>
                                            <button type="button"
                                                    onclick="openDeleteModal('${pageContext.request.contextPath}/owner/repairers/${r.id}/delete', '${r.firstName} ${r.lastName}')"
                                                    class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-400 hover:text-red-600 hover:bg-red-50 hover:border-red-100 rounded-xl transition-colors" title="Supprimer">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <tr data-empty-row="true" class="${empty repairers ? '' : 'hidden'}">
                                <td colspan="6" class="px-8 py-24 text-center">
                                    <p class="text-sm font-bold text-slate-300">${noneFound}</p>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div class="px-6 py-4 border-t border-slate-100 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <span id="repairersResultLabel" class="text-xs font-bold text-slate-400"></span>
                    <div id="repairersPagination" class="flex items-center gap-2"></div>
                </div>
            </div>

        </div>

        <!-- Delete Confirmation Modal -->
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
            document.addEventListener('keydown', e => {
                if (e.key === 'Escape') closeDeleteModal();
            });

            document.addEventListener('DOMContentLoaded', function () {
                setupClientTable({
                    tableId: 'repairersTable',
                    searchId: 'repairersSearch',
                    pageSizeId: 'repairersPageSize',
                    resultLabelId: 'repairersResultLabel',
                    paginationId: 'repairersPagination',
                    filters: [
                        { id: 'repairersAccountFilter', dataKey: 'account' }
                    ]
                });
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
