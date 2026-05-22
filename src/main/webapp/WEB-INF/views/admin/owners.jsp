<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Gestion des owners" activePage="adminOwners">
    <c:if test="${not empty success}">
        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">${success}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">${error}</div>
    </c:if>

    <div class="bg-white rounded-lg shadow mb-6">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">Ajouter un owner</h2>
        </div>
        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/admin/owners" method="post" modelAttribute="ownerRequest">
                <div class="grid grid-cols-1 md:grid-cols-3 gap-4">
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Nom d'utilisateur</label>
                        <form:input path="username" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Email</label>
                        <form:input path="email" type="email" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Téléphone</label>
                        <form:input path="phoneNumber" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Prénom</label>
                        <form:input path="firstName" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Nom</label>
                        <form:input path="lastName" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Entreprise</label>
                        <form:input path="companyName" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Mot de passe</label>
                        <form:password path="password" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Confirmation</label>
                        <form:password path="confirmPassword" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Numéro fiscal</label>
                        <form:input path="taxNumber" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Licence commerciale</label>
                        <form:input path="businessLicense" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Site web</label>
                        <form:input path="website" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div class="md:col-span-3">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Adresse</label>
                        <form:input path="address" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div class="md:col-span-3">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Description</label>
                        <form:textarea path="companyDescription" rows="2" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                </div>
                <div class="flex justify-end mt-5">
                    <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
                        Créer l'owner
                    </button>
                </div>
            </form:form>
        </div>
    </div>

    <div class="bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4 flex flex-col md:flex-row md:items-center md:justify-between gap-3">
            <div>
                <h2 class="text-xl font-semibold text-gray-800">Owners</h2>
                <p class="text-sm text-gray-500 mt-1">Rechercher, filtrer et gérer les comptes owners.</p>
            </div>
        </div>
        <div class="px-6 py-4 border-b bg-slate-50/70 grid grid-cols-1 md:grid-cols-4 gap-3 items-end">
            <div class="md:col-span-2">
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Recherche</label>
                <input id="ownersSearch" type="text" placeholder="Nom, email, entreprise, téléphone..."
                       class="w-full border rounded px-3 py-2 text-sm"/>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Compte</label>
                <select id="ownersAccountFilter" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="">Tous</option>
                    <option value="active">Actif</option>
                    <option value="blocked">Bloqué</option>
                </select>
            </div>
            <div>
                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Par page</label>
                <select id="ownersPageSize" class="w-full border rounded px-3 py-2 text-sm">
                    <option value="5">5</option>
                    <option value="10" selected>10</option>
                    <option value="25">25</option>
                </select>
            </div>
        </div>
        <div class="overflow-x-auto">
            <table id="ownersTable" class="min-w-full">
                <thead class="bg-gray-50">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Owner</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Contact</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Entreprise</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Ressources</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Compte</th>
                    <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Actions</th>
                </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                <c:forEach var="owner" items="${owners}">
                    <tr data-row="true" data-account="${owner.blocked ? 'blocked' : 'active'}">
                        <td class="px-6 py-4">
                            <div class="font-medium text-gray-900">${owner.firstName} ${owner.lastName}</div>
                            <div class="text-sm text-gray-500">${owner.username}</div>
                        </td>
                        <td class="px-6 py-4">
                            <div class="text-gray-700">${owner.email}</div>
                            <div class="text-sm text-gray-500">${owner.phoneNumber}</div>
                        </td>
                        <td class="px-6 py-4">
                            <div class="text-gray-700">${owner.companyName}</div>
                            <div class="text-xs text-gray-500">${owner.taxNumber}</div>
                        </td>
                        <td class="px-6 py-4 text-gray-700">
                            ${fn:length(owner.stores)} magasins / ${fn:length(owner.repairers)} réparateurs
                        </td>
                        <td class="px-6 py-4">
                            <span class="px-2 py-1 text-xs rounded-full ${owner.blocked ? 'bg-red-100 text-red-800' : 'bg-green-100 text-green-800'}">
                                ${owner.blocked ? 'Bloqué' : 'Actif'}
                            </span>
                        </td>
                        <td class="px-6 py-4 text-right whitespace-nowrap">
                            <a href="${pageContext.request.contextPath}/admin/owners/${owner.id}/edit" class="text-blue-600 hover:text-blue-900 mr-3">Modifier</a>
                            <c:choose>
                                <c:when test="${owner.blocked}">
                                    <form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/unblock" method="post" class="inline">
                                        <button type="submit" class="text-green-600 hover:text-green-900 mr-3">Débloquer</button>
                                    </form>
                                </c:when>
                                <c:otherwise>
                                    <form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/block" method="post" class="inline">
                                        <button type="submit" class="text-red-600 hover:text-red-900 mr-3">Bloquer</button>
                                    </form>
                                </c:otherwise>
                            </c:choose>
                            <form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/delete" method="post" class="inline">
                                <button type="submit" class="text-red-700 hover:text-red-950">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <tr data-empty-row="true" class="hidden">
                    <td colspan="6" class="px-6 py-8 text-center text-gray-500">Aucun owner trouvé</td>
                </tr>
                </tbody>
            </table>
        </div>
        <div class="px-6 py-4 border-t flex flex-col sm:flex-row sm:items-center sm:justify-between gap-3">
            <span id="ownersResultLabel" class="text-xs font-bold text-slate-500"></span>
            <div id="ownersPagination" class="flex items-center gap-2"></div>
        </div>
    </div>
    <script>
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
</layout:dashboardLayout>
