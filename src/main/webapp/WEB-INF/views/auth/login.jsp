<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Repair Management System</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">
<div class="min-h-screen flex items-center justify-center">
    <div class="bg-white p-8 rounded-lg shadow-md w-96">
        <h2 class="text-2xl font-bold mb-6 text-center text-gray-800">Connexion</h2>

        <c:if test="${not empty error}">
            <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded mb-4">
                    ${error}
            </div>
        </c:if>

        <c:if test="${not empty success}">
            <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded mb-4">
                    ${success}
            </div>
        </c:if>

        <%--@elvariable id="loginRequest" type="ma.aabs.repair_management_system.dto.LoginRequest"--%>
        <form:form action="${pageContext.request.contextPath}/login" method="post" modelAttribute="loginRequest">
            <div class="mb-4">
                <label class="block text-gray-700 text-sm font-bold mb-2" for="usernameOrEmail">
                    Nom d'utilisateur ou Email
                </label>
                <form:input path="usernameOrEmail" id="usernameOrEmail"
                            class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                            required="required"/>
                <form:errors path="usernameOrEmail" cssClass="text-red-500 text-xs mt-1"/>
            </div>

            <div class="mb-6">
                <label class="block text-gray-700 text-sm font-bold mb-2" for="password">
                    Mot de passe
                </label>
                <form:password path="password" id="password"
                               class="shadow appearance-none border rounded w-full py-2 px-3 text-gray-700 leading-tight focus:outline-none focus:shadow-outline"
                               required="required"/>
                <form:errors path="password" cssClass="text-red-500 text-xs mt-1"/>
            </div>

            <div class="flex items-center justify-between">
                <button type="submit"
                        class="bg-blue-500 hover:bg-blue-700 text-white font-bold py-2 px-4 rounded focus:outline-none focus:shadow-outline w-full">
                    Se connecter
                </button>
            </div>
            <div class="mt-4 text-center">
                <a href="${pageContext.request.contextPath}/forgot-password" class="text-blue-500 hover:text-blue-700 text-sm">
                    Mot de passe oublié ?
                </a>
            </div>
        </form:form>

        <div class="mt-4 text-center">
            <p class="text-gray-600">Pas encore de compte ?
                <a href="${pageContext.request.contextPath}/register" class="text-blue-500 hover:text-blue-700">S'inscrire</a>
            </p>
        </div>
    </div>
</div>
</body>
</html>