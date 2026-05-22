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

    <div class="bg-white rounded-lg shadow mb-6">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">Ajouter un magasin</h2>
        </div>
        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/owner/stores" method="post" modelAttribute="storeRequest">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Nom</label>
                        <form:input path="name" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Ville</label>
                        <form:input path="city" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Téléphone</label>
                        <form:input path="phoneNumber" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Statut</label>
                        <form:select path="active" class="shadow border rounded w-full py-2 px-3 text-gray-700">
                            <form:option value="true">Actif</form:option>
                            <form:option value="false">Inactif</form:option>
                        </form:select>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Nombre max de réparateurs</label>
                        <form:input path="maxRepairers" type="number" min="1" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700" placeholder="ex: 5"/>
                    </div>
                    <div class="md:col-span-2">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Adresse</label>
                        <form:textarea path="address" rows="2" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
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
            <h2 class="text-xl font-semibold text-gray-800">Mes magasins</h2>
        </div>
        <div class="overflow-x-auto">
            <table class="min-w-full">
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
                    <tr>
                        <td class="px-6 py-4 font-medium text-gray-900">${store.name}</td>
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
                        <td class="px-6 py-4 text-right">
                            <a href="${pageContext.request.contextPath}/owner/stores/${store.id}/edit" class="text-blue-600 hover:text-blue-900 mr-3">Modifier</a>
                            <form action="${pageContext.request.contextPath}/owner/stores/${store.id}/delete" method="post" class="inline">
                                <button type="submit" class="text-red-600 hover:text-red-900">Supprimer</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty stores}">
                    <tr>
                        <td colspan="6" class="px-6 py-8 text-center text-gray-500">Aucun magasin ajouté</td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</layout:dashboardLayout>
