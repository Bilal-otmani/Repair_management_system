<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Modifier le magasin" activePage="stores">
    <div class="max-w-3xl mx-auto bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">${store.name}</h2>
        </div>
        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/owner/stores/${store.id}/edit" method="post" modelAttribute="storeRequest">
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
                        <form:input path="maxRepairers" type="number" min="1" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                    <div class="md:col-span-2">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Adresse</label>
                        <form:textarea path="address" rows="2" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                </div>
                <div class="flex justify-between mt-5">
                    <a href="${pageContext.request.contextPath}/owner/stores" class="bg-gray-500 hover:bg-gray-700 text-white font-bold py-2 px-4 rounded">Retour</a>
                    <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">Enregistrer</button>
                </div>
            </form:form>
        </div>
    </div>
</layout:dashboardLayout>
