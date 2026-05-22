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

    <div class="bg-white rounded-lg shadow mb-6">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">Ajouter un réparateur</h2>
        </div>
        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/owner/repairers" method="post" modelAttribute="repairerRequest">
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
                        <label class="block text-gray-700 text-sm font-bold mb-2">Spécialisation</label>
                        <form:input path="specialization" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Années d'expérience</label>
                        <form:input path="experienceYears" type="number" min="0" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Tarif horaire</label>
                        <form:input path="hourlyRate" type="number" step="0.01" min="0" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Certification</label>
                        <form:input path="certification" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div class="md:col-span-3">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Adresse</label>
                        <form:input path="address" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div class="md:col-span-3">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Compétences</label>
                        <form:textarea path="skills" rows="2" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Magasins assignés <span class="text-red-500">*</span></label>
                        <form:select path="storeIds" multiple="true" class="shadow border rounded w-full py-2 px-3 text-gray-700 min-h-28">
                            <c:forEach var="store" items="${stores}">
                                <form:option value="${store.id}">
                                    ${store.name} (${store.city}) &mdash;
                                    <c:choose>
                                        <c:when test="${store.maxRepairers != null}">${fn:length(store.repairers)}/${store.maxRepairers} réparateurs</c:when>
                                        <c:otherwise>Pas de limite définie</c:otherwise>
                                    </c:choose>
                                </form:option>
                            </c:forEach>
                        </form:select>
                        <p class="text-xs text-gray-500 mt-1">Maintenez Ctrl ou Cmd pour sélectionner plusieurs magasins.</p>
                    </div>
                </div>
                <div class="flex justify-end mt-5">
                    <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">
                        Créer le compte
                    </button>
                </div>
            </form:form>
        </div>
    </div>

    <div class="bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">Mes réparateurs</h2>
        </div>
        <div class="overflow-x-auto">
            <table class="min-w-full">
                <thead class="bg-gray-50">
                <tr>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Réparateur</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Contact</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Spécialisation</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Magasin</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Disponibilité</th>
                    <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Compte</th>
                    <th class="px-6 py-3 text-right text-xs font-medium text-gray-500 uppercase">Actions</th>
                </tr>
                </thead>
                <tbody class="divide-y divide-gray-200">
                <c:forEach var="repairer" items="${repairers}">
                    <tr>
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
                                        <div class="font-medium text-gray-800">${store.name}</div>
                                        <div class="text-xs text-gray-500 mb-1">${store.city}</div>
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
                            <a href="${pageContext.request.contextPath}/owner/repairers/${repairer.id}/edit" class="text-blue-600 hover:text-blue-900 mr-3">Modifier</a>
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
                <c:if test="${empty repairers}">
                    <tr>
                        <td colspan="7" class="px-6 py-8 text-center text-gray-500">Aucun réparateur ajouté</td>
                    </tr>
                </c:if>
                </tbody>
            </table>
        </div>
    </div>
</layout:dashboardLayout>
