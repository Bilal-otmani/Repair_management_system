<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:homeLayout title="Login">
<div class="min-h-screen flex items-center justify-center bg-gradient-to-br from-indigo-100 via-purple-100 to-pink-100">
    <div class="bg-white/80 backdrop-blur-lg p-8 rounded-xl shadow-xl w-96">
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

<%--        <div class="mt-4 text-center">
            <p class="text-gray-600">Pas encore de compte ?
                <a href="${pageContext.request.contextPath}/register" class="text-blue-500 hover:text-blue-700">S'inscrire</a>
            </p>
        </div>--%>
    </div>
</div>
</layout:homeLayout>
