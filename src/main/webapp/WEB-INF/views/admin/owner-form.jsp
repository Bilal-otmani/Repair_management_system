<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Modifier l'owner" activePage="adminOwners">
    <c:if test="${not empty error}">
        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">${error}</div>
    </c:if>

    <div class="max-w-5xl mx-auto bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4 flex items-center justify-between">
            <div>
                <h2 class="text-xl font-semibold text-gray-800">${owner.firstName} ${owner.lastName}</h2>
                <p class="text-sm text-gray-500">${owner.username}</p>
            </div>
            <span class="px-2 py-1 text-xs rounded-full ${owner.blocked ? 'bg-red-100 text-red-800' : 'bg-green-100 text-green-800'}">
                ${owner.blocked ? 'Bloqué' : 'Actif'}
            </span>
        </div>

        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/edit" method="post" modelAttribute="ownerRequest">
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
                        <label class="block text-gray-700 text-sm font-bold mb-2">Nouveau mot de passe</label>
                        <form:password path="password" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                        <p class="text-xs text-gray-500 mt-1">Laisser vide pour garder le mot de passe actuel.</p>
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
                        <form:textarea path="companyDescription" rows="3" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                </div>

                <div class="flex justify-between mt-6">
                    <a href="${pageContext.request.contextPath}/admin/owners" class="bg-gray-500 hover:bg-gray-700 text-white font-bold py-2 px-4 rounded">Retour</a>
                    <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">Enregistrer</button>
                </div>
            </form:form>
        </div>
    </div>
</layout:dashboardLayout>
