<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<spring:message code="repairer.ops.title" var="pageTitle"/>
<spring:message code="repairer.ops.total" var="totalOpsLabel"/>
<spring:message code="repairer.ops.gains" var="gainsLabel"/>
<spring:message code="repairer.ops.add.title" var="addTitle"/>
<spring:message code="repairer.ops.add.subtitle" var="addSubtitle"/>
<spring:message code="repairer.ops.device" var="deviceLabel"/>
<spring:message code="repairer.ops.breakdown" var="breakdownLabel"/>
<spring:message code="repairer.ops.price" var="priceLabel"/>
<spring:message code="common.status" var="statusLabel"/>
<spring:message code="repairer.ops.comment" var="commentLabel"/>
<spring:message code="repairer.ops.add.btn" var="addBtn"/>
<spring:message code="repairer.ops.list.title" var="listTitle"/>
<spring:message code="repairer.ops.list.subtitle" var="listSubtitle"/>
<spring:message code="common.search" var="search"/>
<spring:message code="repairer.ops.search.placeholder" var="searchPlaceholder"/>
<spring:message code="common.all" var="all"/>
<spring:message code="common.per.page" var="perPage"/>
<spring:message code="repairer.ops.col.price" var="colPrice"/>
<spring:message code="common.actions" var="actions"/>
<spring:message code="repairer.ops.none" var="noneFound"/>
<spring:message code="common.confirm.delete" var="confirmDelete"/>
<spring:message code="common.irreversible" var="irreversible"/>
<spring:message code="common.cancel" var="cancel"/>
<spring:message code="common.delete" var="deleteBtn"/>

<t:dashboardLayout title="${pageTitle}" activePage="operations">
    <jsp:body>
        <div class="w-full space-y-5">

            <!-- Stats Row -->
            <div class="grid grid-cols-1 sm:grid-cols-2 gap-5">

                <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6 flex items-center gap-4">
                    <div class="w-12 h-12 rounded-2xl bg-blue-50 flex items-center justify-center flex-shrink-0">
                        <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"/>
                        </svg>
                    </div>
                    <div>
                        <div class="text-3xl font-extrabold text-slate-900">${totalOperations}</div>
                        <div class="text-xs font-bold text-slate-400 uppercase tracking-widest mt-1">${totalOpsLabel}</div>
                    </div>
                </div>

                <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-6 flex items-center gap-4">
                    <div class="w-12 h-12 rounded-2xl bg-emerald-50 flex items-center justify-center flex-shrink-0">
                        <svg class="w-6 h-6 text-emerald-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/>
                        </svg>
                    </div>
                    <div>
                        <div class="text-3xl font-extrabold text-slate-900">${totalGain} DH</div>
                        <div class="text-xs font-bold text-slate-400 uppercase tracking-widest mt-1">${gainsLabel}</div>
                    </div>
                </div>

            </div>

            <!-- Create Operation Form Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-8 py-5 border-b border-slate-100">
                    <h2 class="text-lg font-extrabold text-slate-900 tracking-tight mb-1">${addTitle}</h2>
                    <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${addSubtitle}</span>
                </div>
                <div class="p-8">
                    <form:form action="${pageContext.request.contextPath}/repairer/operations" method="post" modelAttribute="operationRequest">
                        <div class="grid grid-cols-1 md:grid-cols-2 gap-5">
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${deviceLabel}</label>
                                <form:input path="device" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${breakdownLabel}</label>
                                <form:input path="breakdown" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${priceLabel}</label>
                                <form:input path="price" type="number" step="0.01" min="0" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                            </div>
                            <div>
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${statusLabel}</label>
                                <form:select path="status" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                    <c:forEach var="status" items="${statuses}">
                                        <form:option value="${status}">${status}</form:option>
                                    </c:forEach>
                                </form:select>
                            </div>
                            <div class="md:col-span-2">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${commentLabel}</label>
                                <form:textarea path="comment" rows="2" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none resize-none"/>
                            </div>
                        </div>
                        <div class="flex justify-end mt-6">
                            <button type="submit"
                                    class="inline-flex items-center justify-center gap-2 px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">
                                <span class="text-lg leading-none">+</span>
                                ${addBtn}
                            </button>
                        </div>
                    </form:form>
                </div>
            </div>

            <!-- Operations Table Card -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                <div class="px-6 py-5 border-b border-slate-100">
                    <div class="flex flex-col lg:flex-row lg:items-start justify-between gap-4">
                        <div>
                            <h2 class="text-lg font-extrabold text-slate-900 tracking-tight mb-1">${listTitle}</h2>
                            <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${listSubtitle}</span>
                        </div>
                    </div>
                    <!-- Filter Bar -->
                    <div class="mt-5 grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-4 gap-3 items-end">
                        <div class="sm:col-span-2">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${search}</label>
                            <input id="operationsSearch" type="text" placeholder="${searchPlaceholder}"
                                   class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none"/>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${statusLabel}</label>
                            <select id="operationsStatusFilter"
                                    class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                <option value="">${all}</option>
                                <c:forEach var="status" items="${statuses}">
                                    <option value="${status}">${status}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div>
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${perPage}</label>
                            <select id="operationsPageSize"
                                    class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                <option value="5">5</option>
                                <option value="10" selected>10</option>
                                <option value="25">25</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="overflow-x-auto">
                    <table id="operationsTable" class="min-w-full">
                        <thead>
                            <tr class="bg-slate-50 border-b border-slate-200">
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${deviceLabel}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${breakdownLabel}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${colPrice}</th>
                                <th class="px-6 py-3 text-left text-[11px] font-bold text-slate-500 uppercase tracking-wider">${statusLabel}</th>
                                <th class="px-6 py-3 text-right text-[11px] font-bold text-slate-500 uppercase tracking-wider">${actions}</th>
                            </tr>
                        </thead>
                        <tbody class="divide-y divide-slate-100">
                            <c:forEach var="op" items="${operations}">
                                <tr class="group hover:bg-slate-50 transition-colors" data-row="true" data-status="${op.status}">
                                    <td class="px-6 py-4">
                                        <span class="text-sm font-bold text-slate-900">${op.device}</span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="text-sm font-bold text-slate-900">${op.breakdown}</span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="text-sm font-bold text-emerald-700">${op.price} DH</span>
                                    </td>
                                    <td class="px-6 py-4">
                                        <span class="inline-flex items-center px-2.5 py-0.5 rounded-full text-xs font-bold bg-sky-50 text-sky-700 border border-sky-100">${op.status}</span>
                                    </td>
                                    <td class="px-6 py-4 text-right">
                                        <div class="flex justify-end gap-2">
                                            <a href="${pageContext.request.contextPath}/repairer/operations/${op.id}/edit"
                                               class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-500 hover:text-slate-700 hover:bg-slate-50 rounded-xl transition-colors" title="Modifier">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"/></svg>
                                            </a>
                                            <button type="button"
                                                    onclick="openDeleteModal('${pageContext.request.contextPath}/repairer/operations/${op.id}/delete', '${op.device}')"
                                                    class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-400 hover:text-red-600 hover:bg-red-50 hover:border-red-100 rounded-xl transition-colors" title="Supprimer">
                                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/></svg>
                                            </button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty operations}">
                                <tr>
                                    <td colspan="5" class="px-8 py-24 text-center">
                                        <p class="text-sm font-bold text-slate-300">${noneFound}</p>
                                    </td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
                <div class="px-6 py-4 border-t border-slate-100 flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
                    <span id="operationsResultLabel" class="text-xs font-bold text-slate-400"></span>
                    <div id="operationsPagination" class="flex items-center gap-2"></div>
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
            document.addEventListener('keydown', e => { if (e.key === 'Escape') closeDeleteModal(); });

            document.addEventListener('DOMContentLoaded', function () {
                setupClientTable({
                    tableId: 'operationsTable',
                    searchId: 'operationsSearch',
                    pageSizeId: 'operationsPageSize',
                    resultLabelId: 'operationsResultLabel',
                    paginationId: 'operationsPagination',
                    filters: [
                        { id: 'operationsStatusFilter', dataKey: 'status' }
                    ]
                });
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
