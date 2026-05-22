<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Mes opérations" activePage="operations">
    <c:if test="${not empty success}">
        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">${error}</div>
    </c:if>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
        <div class="bg-white border rounded-lg p-6 shadow-sm">
            <p class="text-gray-500 text-sm">Total opérations</p>
            <p class="text-3xl font-bold text-gray-800">${totalOperations}</p>
        </div>
        <div class="bg-white border rounded-lg p-6 shadow-sm">
            <p class="text-gray-500 text-sm">Mes gains</p>
            <p class="text-3xl font-bold text-gray-800">${totalGain} DH</p>
        </div>
    </div>

    <div class="bg-white rounded-lg shadow mb-6">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">Ajouter une opération</h2>
        </div>
        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/repairer/operations" method="post" modelAttribute="operationRequest">
                <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Magasin</label>
                        <form:select path="storeId" class="shadow border rounded w-full py-2 px-3 text-gray-700">
                            <form:option value="">Choisir</form:option>
                            <c:forEach var="store" items="${stores}">
                                <form:option value="${store.id}">${store.name}</form:option>
                            </c:forEach>
                        </form:select>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Device</label>
                        <form:input path="device" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Panne</label>
                        <form:input path="breakdown" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Prix</label>
                        <form:input path="price" type="number" step="0.01" min="0" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Statut</label>
                        <form:select path="status" class="shadow border rounded w-full py-2 px-3 text-gray-700">
                            <c:forEach var="status" items="${statuses}">
                                <form:option value="${status}">${status}</form:option>
                            </c:forEach>
                        </form:select>
                    </div>
                    <div class="md:col-span-3">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Commentaire</label>
                        <form:textarea path="comment" rows="2" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                </div>
                <div class="flex justify-end mt-5">
                    <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
                        Ajouter
                    </button>
                </div>
            </form:form>
        </div>
    </div>

    <div class="bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">Liste des opérations</h2>
        </div>
        <div class="px-6 py-4 border-b bg-slate-50/70 grid grid-cols-1 md:grid-cols-5 gap-3 items-end">
            <div class="md:col-span-2">
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Recherche</label>
                <input id="operationsSearch" type="text" placeholder="Device, panne, magasin..."
                       class="w-full border rounded px-3 py-2 text-sm"/>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Magasin</label>
                <select id="operationsStoreFilter" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="">Tous</option>
                    <c:forEach var="store" items="${stores}">
                        <option value="${store.id}">${store.name}</option>
                    </c:forEach>
                </select>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Statut</label>
                <select id="operationsStatusFilter" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="">Tous</option>
                    <c:forEach var="status" items="${statuses}">
                        <option value="${status}">${status}</option>
                    </c:forEach>
                </select>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Par page</label>
                <select id="operationsPageSize" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="5">5</option>
                    <option value="10" selected>10</option>
                    <option value="25">25</option>
                </select>
            </div>
        </div>
        <div class="overflow-x-auto">
            <table id="operationsTable" class="min-w-full">
                <thead class="bg-gray-50">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Device</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Panne</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Magasin</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Prix</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Statut</th>
                    <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Actions</th>
                </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                <c:forEach var="operation" items="${operations}">
                    <tr data-row="true" data-store="${operation.store.id}" data-status="${operation.status}">
                        <td class="px-6 py-4 font-medium text-gray-900">${operation.device}</td>
                        <td class="px-6 py-4 text-gray-700">${operation.breakdown}</td>
                        <td class="px-6 py-4 text-gray-700">${operation.store.name}</td>
                        <td class="px-6 py-4 text-green-700 font-semibold">${operation.price} DH</td>
                        <td class="px-6 py-4">
                            <span class="px-2 py-1 text-xs rounded-full bg-blue-100 text-blue-800">${operation.status}</span>
                        </td>
                        <td class="px-6 py-4 text-right">
                            <a href="${pageContext.request.contextPath}/repairer/operations/${operation.id}/edit" class="text-blue-600 hover:text-blue-900 mr-3">Modifier</a>
                            <form action="${pageContext.request.contextPath}/repairer/operations/${operation.id}/delete" method="post" class="inline">
                                <button type="submit" class="text-red-600 hover:text-red-900">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <tr data-empty-row="true" class="hidden">
                    <td colspan="6" class="px-6 py-8 text-center text-gray-500">Aucune opération trouvée</td>
                </tr>
                </tbody>
            </table>
        </div>
        <div class="px-6 py-4 border-t flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
            <span id="operationsResultLabel" class="text-xs font-bold text-slate-500"></span>
            <div id="operationsPagination" class="flex items-center gap-2"></div>
        </div>
    </div>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            setupClientTable({
                tableId: 'operationsTable',
                searchId: 'operationsSearch',
                pageSizeId: 'operationsPageSize',
                resultLabelId: 'operationsResultLabel',
                paginationId: 'operationsPagination',
                filters: [
                    { id: 'operationsStoreFilter', dataKey: 'store' },
                    { id: 'operationsStatusFilter', dataKey: 'status' }
                ]
            });
        });
    </script>
</layout:dashboardLayout>
