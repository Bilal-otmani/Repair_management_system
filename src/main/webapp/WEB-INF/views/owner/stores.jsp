<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Gestion des magasins" activePage="stores">
    <c:if test="${not empty success}">
        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">${error}</div>
    </c:if>

    <div class="bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4 flex flex-col md:flex-row md:items-center md:justify-between gap-3">
            <div>
                <h2 class="text-xl font-semibold text-gray-800">Mes magasins</h2>
                <p class="text-sm text-gray-500 mt-1">Gérez les magasins, leur capacité et leur statut.</p>
            </div>
            <button type="button"
                    onclick="openOwnerModal('create-store-modal')"
                    class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded">
                Ajouter un magasin
            </button>
        </div>
        <div class="px-6 py-4 border-b bg-slate-50/70 grid grid-cols-1 md:grid-cols-4 gap-3 items-end">
            <div class="md:col-span-2">
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Recherche</label>
                <input id="storesSearch" type="text" placeholder="Nom, ville, téléphone..."
                       class="w-full border rounded px-3 py-2 text-sm"/>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Statut</label>
                <select id="storesStatusFilter" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="">Tous</option>
                    <option value="active">Actif</option>
                    <option value="inactive">Inactif</option>
                </select>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Par page</label>
                <select id="storesPageSize" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="5">5</option>
                    <option value="10" selected>10</option>
                    <option value="25">25</option>
                </select>
            </div>
        </div>
        <div class="overflow-x-auto">
            <table id="storesTable" class="min-w-full">
                <thead class="bg-gray-50">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Nom</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Ville</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Téléphone</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Max Réparateurs</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Statut</th>
                    <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Actions</th>
                </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                <c:forEach var="store" items="${stores}">
                    <tr data-row="true" data-status="${store.active ? 'active' : 'inactive'}">
                        <td class="px-6 py-4">
                            <div class="font-medium text-gray-900">${store.name}</div>
                            <div class="text-xs text-gray-500">${store.address}</div>
                        </td>
                        <td class="px-6 py-4 text-gray-700">${store.city}</td>
                        <td class="px-6 py-4 text-gray-700">${store.phoneNumber}</td>
                        <td class="px-6 py-4">
                            <span class="px-2 py-1 text-xs font-semibold rounded-full bg-blue-100 text-blue-800">
                                ${fn:length(store.repairers)} / ${store.maxRepairers}
                            </span>
                        </td>
                        <td class="px-6 py-4">
                            <span class="px-2 py-1 text-xs rounded-full ${store.active ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'}">
                                ${store.active ? 'Actif' : 'Inactif'}
                            </span>
                        </td>
                        <td class="px-6 py-4 text-right whitespace-nowrap">
                            <button type="button"
                                    onclick="openOwnerModal('edit-store-${store.id}-modal')"
                                    class="text-blue-600 hover:text-blue-900 mr-3">
                                Modifier
                            </button>
                            <form action="${pageContext.request.contextPath}/owner/stores/${store.id}/delete" method="post" class="inline">
                                <button type="submit" class="text-red-600 hover:text-red-900"
                                        onclick="return confirm('Supprimer ce magasin ?')">
                                    Supprimer
                                </button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <tr data-empty-row="true" class="hidden">
                    <td colspan="6" class="px-6 py-8 text-center text-gray-500">Aucun magasin trouvé</td>
                </tr>
                </tbody>
            </table>
        </div>
        <div class="px-6 py-4 border-t flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
            <span id="storesResultLabel" class="text-xs font-bold text-slate-500"></span>
            <div id="storesPagination" class="flex items-center gap-2"></div>
        </div>
    </div>

    <div id="create-store-modal" class="hidden fixed inset-0 z-50">
        <div class="absolute inset-0 bg-gray-900 bg-opacity-50" onclick="closeOwnerModal('create-store-modal')"></div>
        <div class="relative mx-auto mt-10 mb-10 w-11/12 max-w-3xl bg-white rounded-lg shadow-xl max-h-[90vh] overflow-y-auto">
            <div class="border-b px-6 py-4 flex items-center justify-between">
                <h3 class="text-lg font-semibold text-gray-800">Ajouter un magasin</h3>
                <button type="button" onclick="closeOwnerModal('create-store-modal')" class="text-gray-400 hover:text-gray-700 text-2xl leading-none">&times;</button>
            </div>
            <div class="p-6">
                <form:form action="${pageContext.request.contextPath}/owner/stores" method="post" modelAttribute="storeRequest">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nom <span class="text-red-500">*</span></label>
                            <form:input path="name" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Ville</label>
                            <form:input path="city" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Téléphone</label>
                            <form:input path="phoneNumber" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Statut</label>
                            <form:select path="active" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <form:option value="true">Actif</form:option>
                                <form:option value="false">Inactif</form:option>
                            </form:select>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nombre max de réparateurs <span class="text-red-500">*</span></label>
                            <form:input path="maxRepairers" type="number" min="1" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500" placeholder="ex: 5"/>
                        </div>
                        <div class="md:col-span-2">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Adresse</label>
                            <form:textarea path="address" rows="2" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                    </div>
                    <div class="flex justify-end gap-3 mt-6">
                        <button type="button" onclick="closeOwnerModal('create-store-modal')" class="border border-gray-300 text-gray-700 font-semibold py-2 px-4 rounded hover:bg-gray-50">Annuler</button>
                        <button type="submit" class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded">Ajouter</button>
                    </div>
                </form:form>
            </div>
        </div>
    </div>

    <c:forEach var="store" items="${stores}">
        <div id="edit-store-${store.id}-modal" class="hidden fixed inset-0 z-50">
            <div class="absolute inset-0 bg-gray-900 bg-opacity-50" onclick="closeOwnerModal('edit-store-${store.id}-modal')"></div>
            <div class="relative mx-auto mt-10 mb-10 w-11/12 max-w-3xl bg-white rounded-lg shadow-xl max-h-[90vh] overflow-y-auto">
                <div class="border-b px-6 py-4 flex items-center justify-between">
                    <h3 class="text-lg font-semibold text-gray-800">Modifier le magasin</h3>
                    <button type="button" onclick="closeOwnerModal('edit-store-${store.id}-modal')" class="text-gray-400 hover:text-gray-700 text-2xl leading-none">&times;</button>
                </div>
                <form action="${pageContext.request.contextPath}/owner/stores/${store.id}/edit" method="post" class="p-6">
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nom <span class="text-red-500">*</span></label>
                            <input name="name" value="${store.name}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Ville</label>
                            <input name="city" value="${store.city}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Téléphone</label>
                            <input name="phoneNumber" value="${store.phoneNumber}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Statut</label>
                            <select name="active" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500">
                                <c:choose>
                                    <c:when test="${store.active}">
                                        <option value="true" selected>Actif</option>
                                        <option value="false">Inactif</option>
                                    </c:when>
                                    <c:otherwise>
                                        <option value="true">Actif</option>
                                        <option value="false" selected>Inactif</option>
                                    </c:otherwise>
                                </c:choose>
                            </select>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nombre max de réparateurs <span class="text-red-500">*</span></label>
                            <input name="maxRepairers" type="number" min="1" value="${store.maxRepairers}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div class="md:col-span-2">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Adresse</label>
                            <textarea name="address" rows="2" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500">${store.address}</textarea>
                        </div>
                    </div>
                    <div class="flex justify-end gap-3 mt-6">
                        <button type="button" onclick="closeOwnerModal('edit-store-${store.id}-modal')" class="border border-gray-300 text-gray-700 font-semibold py-2 px-4 rounded hover:bg-gray-50">Annuler</button>
                        <button type="submit" class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded">Enregistrer</button>
                    </div>
                </form>
            </div>
        </div>
    </c:forEach>

    <script>
        function openOwnerModal(id) {
            var modal = document.getElementById(id);
            if (modal) {
                modal.classList.remove('hidden');
                document.body.classList.add('overflow-hidden');
            }
        }

        function closeOwnerModal(id) {
            var modal = document.getElementById(id);
            if (modal) {
                modal.classList.add('hidden');
                document.body.classList.remove('overflow-hidden');
            }
        }

        document.addEventListener('keydown', function (event) {
            if (event.key === 'Escape') {
                document.querySelectorAll('[id$="-modal"]').forEach(function (modal) {
                    modal.classList.add('hidden');
                });
                document.body.classList.remove('overflow-hidden');
            }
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
</layout:dashboardLayout>
