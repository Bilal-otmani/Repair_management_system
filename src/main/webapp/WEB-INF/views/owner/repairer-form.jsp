<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Modifier le réparateur" activePage="repairers">
    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">${error}</div>
    </c:if>

    <div class="max-w-5xl mx-auto bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4 flex items-center justify-between">
            <div>
                <h2 class="text-xl font-semibold text-gray-800">${repairer.firstName} ${repairer.lastName}</h2>
                <p class="text-sm text-gray-500">${repairer.username}</p>
            </div>
            <span class="px-2 py-1 text-xs rounded-full ${repairer.blocked ? 'bg-red-100 text-red-800' : 'bg-green-100 text-green-800'}">
                ${repairer.blocked ? 'Bloqué' : 'Actif'}
            </span>
        </div>

        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/owner/repairers/${repairer.id}/edit" method="post" modelAttribute="repairerRequest">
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
                        <label class="block text-gray-700 text-sm font-bold mb-2">Magasins assignés <span class="text-red-500">*</span></label>
                        <details class="relative">
                            <summary class="shadow border rounded w-full py-2 px-3 text-gray-700 cursor-pointer list-none">
                                Sélectionner un ou plusieurs magasins
                            </summary>
                            <div class="absolute z-20 mt-1 w-full bg-white border rounded shadow-lg p-3 max-h-56 overflow-y-auto space-y-2">
                                <c:forEach var="store" items="${stores}">
                                    <label class="flex items-start gap-2 text-sm cursor-pointer hover:bg-gray-50 p-1 rounded">
                                        <form:checkbox path="storeIds" value="${store.id}" class="mt-1"/>
                                        <span>
                                            <span class="font-semibold text-gray-800">${store.name}</span>
                                            <span class="text-gray-500">(${store.city})</span>
                                            <span class="block text-xs text-gray-500">
                                                <c:choose>
                                                    <c:when test="${store.maxRepairers != null}">${fn:length(store.repairers)}/${store.maxRepairers} réparateurs</c:when>
                                                    <c:otherwise>Pas de limite définie</c:otherwise>
                                                </c:choose>
                                            </span>
                                        </span>
                                    </label>
                                </c:forEach>
                            </div>
                        </details>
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
                </div>

                <div class="flex justify-between mt-6">
                    <a href="${pageContext.request.contextPath}/owner/repairers" class="bg-gray-500 hover:bg-gray-700 text-white font-bold py-2 px-4 rounded">Retour</a>
                    <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">Enregistrer</button>
                </div>
            </form:form>
        </div>
    </div>
</layout:dashboardLayout>
