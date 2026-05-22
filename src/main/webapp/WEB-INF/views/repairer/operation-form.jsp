<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Modifier l'opération" activePage="operations">
    <div class="max-w-3xl mx-auto bg-white rounded-lg shadow">
        <div class="border-b px-6 py-4">
            <h2 class="text-xl font-semibold text-gray-800">${operation.device}</h2>
        </div>
        <div class="p-6">
            <form:form action="${pageContext.request.contextPath}/repairer/operations/${operation.id}/edit" method="post" modelAttribute="operationRequest">
                <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
                    <div>
                        <label class="block text-gray-700 text-sm font-bold mb-2">Magasin</label>
                        <form:select path="storeId" class="shadow border rounded w-full py-2 px-3 text-gray-700">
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
                    <div class="md:col-span-2">
                        <label class="block text-gray-700 text-sm font-bold mb-2">Commentaire</label>
                        <form:textarea path="comment" rows="3" class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700"/>
                    </div>
                </div>
                <div class="flex justify-between mt-5">
                    <a href="${pageContext.request.contextPath}/repairer/operations" class="bg-gray-500 hover:bg-gray-700 text-white font-bold py-2 px-4 rounded">Retour</a>
                    <button type="submit" class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded">Enregistrer</button>
                </div>
            </form:form>
        </div>
    </div>
</layout:dashboardLayout>
