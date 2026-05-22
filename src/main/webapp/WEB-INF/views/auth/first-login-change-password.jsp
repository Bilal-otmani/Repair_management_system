<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="layout" tagdir="/WEB-INF/tags" %>

<layout:homeLayout title="Changer le mot de passe">
    <div class="min-h-screen flex items-center justify-center bg-slate-50 px-4 py-10">
        <div class="bg-white border border-slate-200 rounded-xl shadow-xl w-full max-w-md overflow-hidden">
            <div class="px-8 py-6 border-b border-slate-100">
                <p class="text-xs font-bold uppercase tracking-[0.2em] text-red-600 mb-2">Première connexion</p>
                <h1 class="text-2xl font-bold text-slate-900">Changez votre mot de passe</h1>
                <p class="text-sm text-slate-500 mt-2">
                    Bonjour ${user.firstName}, votre compte réparateur utilise encore le mot de passe généré.
                </p>
            </div>

            <div class="p-8">
                <c:if test="${not empty passwordError}">
                    <div class="bg-red-50 border border-red-200 text-red-700 px-4 py-3 rounded mb-5 text-sm">
                        ${passwordError}
                    </div>
                </c:if>

                <form:form action="${pageContext.request.contextPath}/first-login/change-password" method="post" modelAttribute="changePasswordRequest">
                    <div class="mb-4">
                        <label class="block text-slate-700 text-sm font-bold mb-2" for="currentPassword">Mot de passe actuel</label>
                        <form:password path="currentPassword" id="currentPassword"
                                       class="shadow appearance-none border rounded w-full py-2 px-3 text-slate-700 leading-tight focus:outline-none focus:ring-2 focus:ring-red-500"
                                       required="required"/>
                    </div>

                    <div class="mb-4">
                        <label class="block text-slate-700 text-sm font-bold mb-2" for="newPassword">Nouveau mot de passe</label>
                        <form:password path="newPassword" id="newPassword"
                                       class="shadow appearance-none border rounded w-full py-2 px-3 text-slate-700 leading-tight focus:outline-none focus:ring-2 focus:ring-red-500"
                                       required="required"/>
                        <p class="text-xs text-slate-500 mt-1">Minimum 6 caractères.</p>
                    </div>

                    <div class="mb-6">
                        <label class="block text-slate-700 text-sm font-bold mb-2" for="confirmPassword">Confirmer le nouveau mot de passe</label>
                        <form:password path="confirmPassword" id="confirmPassword"
                                       class="shadow appearance-none border rounded w-full py-2 px-3 text-slate-700 leading-tight focus:outline-none focus:ring-2 focus:ring-red-500"
                                       required="required"/>
                    </div>

                    <button type="submit"
                            class="w-full bg-red-600 hover:bg-red-700 text-white font-bold py-2.5 px-4 rounded transition">
                        Enregistrer et continuer
                    </button>
                </form:form>
            </div>
        </div>
    </div>
</layout:homeLayout>
