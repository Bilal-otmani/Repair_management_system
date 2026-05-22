<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:dashboardLayout title="Gains" activePage="gains">
    <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-6">
        <div class="bg-white border rounded-lg p-6 shadow-sm">
            <p class="text-gray-500 text-sm">Gain total</p>
            <p class="text-3xl font-bold text-gray-800">${totalGain} DH</p>
        </div>
        <div class="bg-white border rounded-lg p-6 shadow-sm">
            <p class="text-gray-500 text-sm">Magasins</p>
            <p class="text-3xl font-bold text-gray-800">${storeGains.size()}</p>
        </div>
        <div class="bg-white border rounded-lg p-6 shadow-sm">
            <p class="text-gray-500 text-sm">Réparateurs</p>
            <p class="text-3xl font-bold text-gray-800">${repairerGains.size()}</p>
        </div>
    </div>

    <div class="grid grid-cols-1 lg:grid-cols-2 gap-6">
        <div class="bg-white rounded-lg shadow">
            <div class="border-b px-6 py-4">
                <h2 class="text-xl font-semibold text-gray-800">Gain par magasin</h2>
            </div>
            <div class="divide-y">
                <c:forEach var="entry" items="${storeGains}">
                    <div class="px-6 py-4 flex justify-between">
                        <div>
                            <p class="font-medium text-gray-900">${entry.key.name}</p>
                            <p class="text-sm text-gray-500">${entry.key.city}</p>
                        </div>
                        <p class="font-bold text-green-700">${entry.value} DH</p>
                    </div>
                </c:forEach>
                <c:if test="${empty storeGains}">
                    <div class="px-6 py-8 text-center text-gray-500">Aucun magasin</div>
                </c:if>
            </div>
        </div>

        <div class="bg-white rounded-lg shadow">
            <div class="border-b px-6 py-4">
                <h2 class="text-xl font-semibold text-gray-800">Gain par réparateur</h2>
            </div>
            <div class="divide-y">
                <c:forEach var="entry" items="${repairerGains}">
                    <div class="px-6 py-4 flex justify-between">
                        <div>
                            <p class="font-medium text-gray-900">${entry.key.firstName} ${entry.key.lastName}</p>
                            <p class="text-sm text-gray-500">${entry.key.specialization}</p>
                        </div>
                        <p class="font-bold text-green-700">${entry.value} DH</p>
                    </div>
                </c:forEach>
                <c:if test="${empty repairerGains}">
                    <div class="px-6 py-8 text-center text-gray-500">Aucun réparateur</div>
                </c:if>
            </div>
        </div>
    </div>
</layout:dashboardLayout>
