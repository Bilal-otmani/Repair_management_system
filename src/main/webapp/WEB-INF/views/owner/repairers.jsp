<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Gestion des réparateurs" activePage="repairers">
    <c:if test="${not empty success}">
        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">${success}</div>
    </c:if>
    <c:if test="${not empty generatedPassword}">
        <div class="bg-yellow-100 border border-yellow-400 text-yellow-800 px-4 py-3 rounded mb-4">
            Mot de passe généré : <span class="font-bold">${generatedPassword}</span>
        </div>
    </c:if>
    <c:if test="${not empty warning}">
        <div class="bg-yellow-100 border border-yellow-400 text-yellow-800 px-4 py-3 rounded mb-4">${warning}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">${error}</div>
    </c:if>

    <div class="bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4 flex flex-col md:flex-row md:items-center md:justify-between gap-3">
            <div>
                <h2 class="text-xl font-semibold text-gray-800">Mes réparateurs</h2>
                <p class="text-sm text-gray-500 mt-1">Gérez les comptes, les magasins assignés et le blocage.</p>
            </div>
            <button type="button"
                    onclick="openOwnerModal('create-repairer-modal')"
                    class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded">
                Ajouter un réparateur
            </button>
        </div>
        <div class="px-6 py-4 border-b bg-slate-50/70 grid grid-cols-1 md:grid-cols-5 gap-3 items-end">
            <div class="md:col-span-2">
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Recherche</label>
                <input id="repairersSearch" type="text" placeholder="Nom, email, téléphone, spécialisation..."
                       class="w-full border rounded px-3 py-2 text-sm"/>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Magasin</label>
                <select id="repairersStoreFilter" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="">Tous</option>
                    <c:forEach var="store" items="${stores}">
                        <option value=",${store.id},">${store.name}</option>
                    </c:forEach>
                </select>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Compte</label>
                <select id="repairersAccountFilter" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="">Tous</option>
                    <option value="active">Actif</option>
                    <option value="blocked">Bloqué</option>
                </select>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Par page</label>
                <select id="repairersPageSize" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="5">5</option>
                    <option value="10" selected>10</option>
                    <option value="25">25</option>
                </select>
            </div>
        </div>
        <div class="overflow-x-auto">
            <table id="repairersTable" class="min-w-full">
                <thead class="bg-gray-50">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Réparateur</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Contact</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Spécialisation</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Magasins</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Disponibilité</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Compte</th>
                    <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Actions</th>
                </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                <c:forEach var="repairer" items="${repairers}">
                    <c:set var="repairerStoreIds" value=","/>
                    <c:forEach var="assignedStore" items="${repairer.stores}">
                        <c:set var="repairerStoreIds" value="${repairerStoreIds}${assignedStore.id},"/>
                    </c:forEach>
                    <tr data-row="true"
                        data-account="${repairer.blocked ? 'blocked' : 'active'}"
                        data-available="${repairer.available ? 'available' : 'unavailable'}"
                        data-stores="${repairerStoreIds}">
                        <td class="px-6 py-4">
                            <div class="font-medium text-gray-900">${repairer.firstName} ${repairer.lastName}</div>
                            <div class="text-sm text-gray-500">${repairer.username}</div>
                        </td>
                        <td class="px-6 py-4">
                            <div class="text-gray-700">${repairer.email}</div>
                            <div class="text-sm text-gray-500">${repairer.phoneNumber}</div>
                        </td>
                        <td class="px-6 py-4 text-gray-700">${repairer.specialization}</td>
                        <td class="px-6 py-4">
                            <c:choose>
                                <c:when test="${not empty repairer.stores}">
                                    <c:forEach var="store" items="${repairer.stores}">
                                        <span class="inline-flex items-center px-2 py-1 mr-1 mb-1 text-xs font-medium rounded-full bg-blue-100 text-blue-800">
                                            ${store.name}
                                        </span>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <span class="text-gray-400 italic">Non assigné</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td class="px-6 py-4">
                            <span class="px-2 py-1 text-xs rounded-full ${repairer.available ? 'bg-green-100 text-green-800' : 'bg-red-100 text-red-800'}">
                                ${repairer.available ? 'Disponible' : 'Indisponible'}
                            </span>
                        </td>
                        <td class="px-6 py-4">
                            <span class="px-2 py-1 text-xs rounded-full ${repairer.blocked ? 'bg-red-100 text-red-800' : 'bg-green-100 text-green-800'}">
                                ${repairer.blocked ? 'Bloqué' : 'Actif'}
                            </span>
                        </td>
                        <td class="px-6 py-4 text-right whitespace-nowrap">
                            <button type="button"
                                    onclick="openOwnerModal('edit-repairer-${repairer.id}-modal')"
                                    class="text-blue-600 hover:text-blue-900 mr-3">
                                Modifier
                            </button>
                            <c:choose>
                                <c:when test="${repairer.blocked}">
                                    <form action="${pageContext.request.contextPath}/owner/repairers/${repairer.id}/unblock" method="post" class="inline">
                                        <button type="submit" class="text-green-600 hover:text-green-900">Débloquer</button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <form action="${pageContext.request.contextPath}/owner/repairers/${repairer.id}/block" method="post" class="inline">
                                        <button type="submit" class="text-red-600 hover:text-red-900">Bloquer</button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                        </td>
                    </tr>
                </c:forEach>
                <tr data-empty-row="true" class="hidden">
                    <td colspan="7" class="px-6 py-8 text-center text-gray-500">Aucun réparateur trouvé</td>
                </tr>
                </tbody>
            </table>
        </div>
        <div class="px-6 py-4 border-t flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
            <span id="repairersResultLabel" class="text-xs font-bold text-slate-500"></span>
            <div id="repairersPagination" class="flex items-center gap-2"></div>
        </div>
    </div>

    <div id="create-repairer-modal" class="hidden fixed inset-0 z-50">
        <div class="absolute inset-0 bg-gray-900 bg-opacity-50" onclick="closeOwnerModal('create-repairer-modal')"></div>
        <div class="relative mx-auto mt-6 mb-6 w-11/12 max-w-5xl bg-white rounded-lg shadow-xl max-h-[92vh] overflow-y-auto">
            <div class="border-b px-6 py-4 flex items-center justify-between">
                <h3 class="text-lg font-semibold text-gray-800">Créer un compte réparateur</h3>
                <button type="button" onclick="closeOwnerModal('create-repairer-modal')" class="text-gray-400 hover:text-gray-700 text-2xl leading-none">&times;</button>
            </div>
            <div class="p-6">
                <form:form action="${pageContext.request.contextPath}/owner/repairers" method="post" modelAttribute="repairerRequest">
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nom d'utilisateur <span class="text-red-500">*</span></label>
                            <form:input path="username" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Email <span class="text-red-500">*</span></label>
                            <form:input path="email" type="email" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Téléphone</label>
                            <form:input path="phoneNumber" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Prénom <span class="text-red-500">*</span></label>
                            <form:input path="firstName" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nom <span class="text-red-500">*</span></label>
                            <form:input path="lastName" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Spécialisation</label>
                            <form:input path="specialization" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Années d'expérience</label>
                            <form:input path="experienceYears" type="number" min="0" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Tarif horaire</label>
                            <form:input path="hourlyRate" type="number" step="0.01" min="0" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Certification</label>
                            <form:input path="certification" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Adresse</label>
                            <form:input path="address" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Compétences</label>
                            <form:textarea path="skills" rows="2" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Magasins assignés <span class="text-red-500">*</span></label>
                            <details class="relative max-w-xl">
                                <summary class="border rounded w-full py-2 px-3 text-gray-700 cursor-pointer list-none bg-white focus:outline-none focus:ring-2 focus:ring-blue-500">
                                    Sélectionner un ou plusieurs magasins
                                </summary>
                                <div class="absolute z-20 mt-1 w-full bg-white border rounded shadow-lg p-3 max-h-60 overflow-y-auto space-y-2">
                                    <c:forEach var="store" items="${stores}">
                                        <label class="flex items-start gap-2 text-sm cursor-pointer hover:bg-gray-50 p-2 rounded">
                                            <form:checkbox path="storeIds" value="${store.id}" class="mt-1"/>
                                            <span>
                                                <span class="font-semibold text-gray-800">${store.name}</span>
                                                <span class="text-gray-500">(${store.city})</span>
                                                <span class="block text-xs text-gray-500">${fn:length(store.repairers)}/${store.maxRepairers} réparateurs</span>
                                            </span>
                                        </label>
                                    </c:forEach>
                                </div>
                            </details>
                        </div>
                    </div>
                    <div class="flex justify-end gap-3 mt-6">
                        <button type="button" onclick="closeOwnerModal('create-repairer-modal')" class="border border-gray-300 text-gray-700 font-semibold py-2 px-4 rounded hover:bg-gray-50">Annuler</button>
                        <button type="submit" class="bg-blue-600 hover:bg-blue-700 text-white font-semibold py-2 px-4 rounded">Créer le compte</button>
                    </div>
                </form:form>
            </div>
        </div>
    </div>

    <c:forEach var="repairer" items="${repairers}">
        <div id="edit-repairer-${repairer.id}-modal" class="hidden fixed inset-0 z-50">
            <div class="absolute inset-0 bg-gray-900 bg-opacity-50" onclick="closeOwnerModal('edit-repairer-${repairer.id}-modal')"></div>
            <div class="relative mx-auto mt-6 mb-6 w-11/12 max-w-5xl bg-white rounded-lg shadow-xl max-h-[92vh] overflow-y-auto">
                <div class="border-b px-6 py-4 flex items-center justify-between">
                    <h3 class="text-lg font-semibold text-gray-800">Modifier le réparateur</h3>
                    <button type="button" onclick="closeOwnerModal('edit-repairer-${repairer.id}-modal')" class="text-gray-400 hover:text-gray-700 text-2xl leading-none">&times;</button>
                </div>
                <form action="${pageContext.request.contextPath}/owner/repairers/${repairer.id}/edit" method="post" class="p-6">
                    <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nom d'utilisateur <span class="text-red-500">*</span></label>
                            <input name="username" value="${repairer.username}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Email <span class="text-red-500">*</span></label>
                            <input name="email" type="email" value="${repairer.email}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Téléphone</label>
                            <input name="phoneNumber" value="${repairer.phoneNumber}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Prénom <span class="text-red-500">*</span></label>
                            <input name="firstName" value="${repairer.firstName}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Nom <span class="text-red-500">*</span></label>
                            <input name="lastName" value="${repairer.lastName}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Spécialisation</label>
                            <input name="specialization" value="${repairer.specialization}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Années d'expérience</label>
                            <input name="experienceYears" type="number" min="0" value="${repairer.experienceYears}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Tarif horaire</label>
                            <input name="hourlyRate" type="number" step="0.01" min="0" value="${repairer.hourlyRate}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div>
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Certification</label>
                            <input name="certification" value="${repairer.certification}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Adresse</label>
                            <input name="address" value="${repairer.address}" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500"/>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Compétences</label>
                            <textarea name="skills" rows="2" class="border rounded w-full py-2 px-3 text-gray-700 focus:outline-none focus:ring-2 focus:ring-blue-500">${repairer.skills}</textarea>
                        </div>
                        <div class="md:col-span-3">
                            <label class="block text-gray-700 text-sm font-semibold mb-2">Magasins assignés <span class="text-red-500">*</span></label>
                            <details class="relative max-w-xl">
                                <summary class="border rounded w-full py-2 px-3 text-gray-700 cursor-pointer list-none bg-white focus:outline-none focus:ring-2 focus:ring-blue-500">
                                    Sélectionner un ou plusieurs magasins
                                </summary>
                                <div class="absolute z-20 mt-1 w-full bg-white border rounded shadow-lg p-3 max-h-60 overflow-y-auto space-y-2">
                                    <c:forEach var="store" items="${stores}">
                                        <c:set var="storeAssigned" value="false"/>
                                        <c:forEach var="assignedStore" items="${repairer.stores}">
                                            <c:if test="${assignedStore.id == store.id}">
                                                <c:set var="storeAssigned" value="true"/>
                                            </c:if>
                                        </c:forEach>
                                        <label class="flex items-start gap-2 text-sm cursor-pointer hover:bg-gray-50 p-2 rounded">
                                            <c:choose>
                                                <c:when test="${storeAssigned}">
                                                    <input type="checkbox" name="storeIds" value="${store.id}" checked class="mt-1"/>
                                                </c:when>
                                                <c:otherwise>
                                                    <input type="checkbox" name="storeIds" value="${store.id}" class="mt-1"/>
                                                </c:otherwise>
                                            </c:choose>
                                            <span>
                                                <span class="font-semibold text-gray-800">${store.name}</span>
                                                <span class="text-gray-500">(${store.city})</span>
                                                <span class="block text-xs text-gray-500">${fn:length(store.repairers)}/${store.maxRepairers} réparateurs</span>
                                            </span>
                                        </label>
                                    </c:forEach>
                                </div>
                            </details>
                        </div>
                    </div>
                    <div class="flex justify-end gap-3 mt-6">
                        <button type="button" onclick="closeOwnerModal('edit-repairer-${repairer.id}-modal')" class="border border-gray-300 text-gray-700 font-semibold py-2 px-4 rounded hover:bg-gray-50">Annuler</button>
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
                tableId: 'repairersTable',
                searchId: 'repairersSearch',
                pageSizeId: 'repairersPageSize',
                resultLabelId: 'repairersResultLabel',
                paginationId: 'repairersPagination',
                filters: [
                    { id: 'repairersStoreFilter', dataKey: 'stores', contains: true },
                    { id: 'repairersAccountFilter', dataKey: 'account' }
                ]
            });
        });
    </script>
</layout:dashboardLayout>
