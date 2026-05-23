<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="owner.stores.title" var="pageTitle"/>
<spring:message code="owner.stores.subtitle" var="subtitle"/>
<spring:message code="owner.stores.add" var="addBtn"/>
<spring:message code="common.search" var="search"/>
<spring:message code="owner.stores.search.placeholder" var="searchPlaceholder"/>
<spring:message code="common.status" var="statusLabel"/>
<spring:message code="common.all" var="all"/>
<spring:message code="owner.stores.status.active" var="statusActive"/>
<spring:message code="owner.stores.status.inactive" var="statusInactive"/>
<spring:message code="common.per.page" var="perPage"/>
<spring:message code="common.name" var="colName"/>
<spring:message code="common.city" var="colCity"/>
<spring:message code="common.phone" var="colPhone"/>
<spring:message code="owner.stores.col.repairers" var="colRepairers"/>
<spring:message code="common.actions" var="actions"/>
<spring:message code="owner.stores.none" var="noneFound"/>
<spring:message code="common.confirm.delete" var="confirmDelete"/>
<spring:message code="common.irreversible" var="irreversible"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="common.delete" var="deleteBtn"/>

<t:dashboardLayout title="${pageTitle}" activePage="stores">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Header Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6">
                <div class="flex flex-col lg:flex-row lg:items-start justify-between gap-5">
                    <div class="min-w-0">
                        <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">${pageTitle}</h1>
                        <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${subtitle}</span>
                    </div>
                    <a href="${pageContext.request.contextPath}/owner/stores/new"
                       class="inline-flex items-center justify-center gap-2 w-full sm:w-auto px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100 transition-colors">
                        <span class="text-lg leading-none">+</span>
                        <span>${addBtn}</span>
                    </a>
                </div>

                <!-- Filter Bar -->
                <div class="mt-5 grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-3 items-end">
                    <div class="sm:col-span-2">
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${search}</label>
                        <input id="storesSearch" type="text" placeholder="${searchPlaceholder}"
                               class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                    </div>
                    <div>
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${statusLabel}</label>
                        <select id="storesStatusFilter"
                                class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                            <option value="">${all}</option>
                            <option value="active">${statusActive}</option>
                            <option value="inactive">${statusInactive}</option>
                        </select>
                    </div>
                    <div>
                        <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${perPage}</label>
                        <select id="storesPageSize"
                                class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                            <option value="5">5</option>
                            <option value="10" selected>10</option>
                            <option value="25">25</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Stores Table -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="overflow-x-auto">
                    <table id="storesTable" class="min-w-full">
                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-200">
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colName}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colCity}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colPhone}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colRepairers}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${statusLabel}</th>
                                <th class="px-6 py-3 text-right text-[11px] font-bold text-slate-500 uppercase tracking-wider">${actions}</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100">
                            <c:forEach var="store" items="${stores}">
                                <tr class="group hover:bg-slate-50 transition-colors" data-row="true" data-status="${store.active ? 'active' : 'inactive'}">
                                    <td class="px-6 py-4">
                                        <div class="text-sm font-bold text-slate-900">${store.name}</div>
                                        <div class="text-xs text-slate-400 mt-0.5">${store.address}</div>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="text-sm font-bold text-slate-900">${store.city}</span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="text-sm font-bold text-slate-900">${store.phoneNumber}</span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-sky-50 text-sky-700 border border-sky-100">
                                            ${fn:length(store.repairers)} / ${store.maxRepairers}
                                        </span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <c:choose>
                                            <c:when test="${store.active}">
                                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-emerald-50 text-emerald-700 border border-emerald-100">${statusActive}</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-red-50 text-red-700 border border-red-100">${statusInactive}</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex justify-end gap-2">
                                            <a href="${pageContext.request.contextPath}/owner/stores/${store.id}/edit"
                                               class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-500 hover:text-slate-700 hover:bg-slate-50 rounded-xl transition-colors" title="Modifier">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/></svg>
                                            </a>
                                            <button type="button"
                                                    onclick="openDeleteModal('${pageContext.request.contextPath}/owner/stores/${store.id}/delete', '${store.name}')"
                                                    class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-400 hover:text-red-600 hover:bg-red-50 hover:border-red-100 rounded-xl transition-colors" title="Supprimer">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <tr data-empty-row="true" class="${empty stores ? '' : 'hidden'}">
                                <td colspan="6" class="px-8 py-24 text-center">
                                    <p class="text-sm font-bold text-slate-300">${noneFound}</p>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <div class="px-6 py-4 border-t border-slate-100 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <span id="storesResultLabel" class="text-xs font-bold text-slate-400"></span>
                    <div id="storesPagination" class="flex items-center gap-2"></div>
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
                    tableId: 'storesTable',
                    searchId: 'storesSearch',
                    pageSizeId: 'storesPageSize',
                    resultLabelId: 'storesResultLabel',
                    paginationId: 'storesPagination',
                    filters: [
                        { id: 'storesStatusFilter', dataKey: 'status' }
                    ]
                });
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
