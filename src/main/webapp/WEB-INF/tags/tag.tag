<%@ tag language="java" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<%@ attribute name="title" required="true" type="java.lang.String" %>
<%@ attribute name="activePage" required="false" type="java.lang.String" %>
<%@ variable name-given="content" %>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title} - Repair Management System</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        .sidebar-link {
            transition: all 0.3s ease;
        }
        .sidebar-link:hover {
            background-color: #374151;
            padding-left: 1.5rem;
        }
    </style>
</head>
<body class="bg-gray-100">
<div class="flex h-screen">
    <!-- Sidebar -->
    <div class="w-64 bg-gray-900 text-white flex flex-col">
        <div class="p-5 border-b border-gray-700">
            <h2 class="text-xl font-bold">Repair Management</h2>
            <p class="text-xs text-gray-400 mt-1">Système de gestion</p>
        </div>

        <nav class="flex-1 p-4">
            <ul class="space-y-2">
                <li>
                    <a href="${pageContext.request.contextPath}/dashboard"
                       class="sidebar-link block py-2 px-4 rounded ${activePage eq 'dashboard' ? 'bg-gray-800' : 'hover:bg-gray-800'}">
                        <svg class="inline-block w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 12l2-2m0 0l7-7 7 7M5 10v10a1 1 0 001 1h3m10-11l2 2m-2-2v10a1 1 0 01-1 1h-3m-6 0a1 1 0 001-1v-4a1 1 0 011-1h2a1 1 0 011 1v4a1 1 0 001 1m-6 0h6"></path>
                        </svg>
                        Dashboard
                    </a>
                </li>
                <li>
                    <a href="${pageContext.request.contextPath}/dashboard/repairs"
                       class="sidebar-link block py-2 px-4 rounded ${activePage eq 'repairs' ? 'bg-gray-800' : 'hover:bg-gray-800'}">
                        <svg class="inline-block w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path></svg>
                        Réparations
                    </a>
                </li>
                <sec:authorize access="hasRole('OWNER')">
                    <li>
                        <a href="${pageContext.request.contextPath}/owner/repairers"
                           class="sidebar-link block py-2 px-4 rounded ${activePage eq 'repairers' ? 'bg-gray-800' : 'hover:bg-gray-800'}">
                            <svg class="inline-block w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path>
                            </svg>
                            Réparateurs
                        </a>
                    </li>
                </sec:authorize>
                <sec:authorize access="hasRole('OWNER')">
                    <li>
                        <a href="${pageContext.request.contextPath}/owner/stores"
                           class="sidebar-link block py-2 px-4 rounded ${activePage eq 'stores' ? 'bg-gray-800' : 'hover:bg-gray-800'}">
                            <svg class="inline-block w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 21h18M5 21V7l8-4 8 4v14M9 21v-6h6v6"></path>
                            </svg>
                            Magasins
                        </a>
                    </li>
                    <li>
                        <a href="${pageContext.request.contextPath}/owner/gains"
                           class="sidebar-link block py-2 px-4 rounded ${activePage eq 'gains' ? 'bg-gray-800' : 'hover:bg-gray-800'}">
                            <svg class="inline-block w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8V7m0 10v-1m9-4a9 9 0 11-18 0 9 9 0 0118 0z"></path>
                            </svg>
                            Gains
                        </a>
                    </li>
                </sec:authorize>
                <sec:authorize access="hasRole('REPARATOR')">
                    <li>
                        <a href="${pageContext.request.contextPath}/repairer/operations"
                           class="sidebar-link block py-2 px-4 rounded ${activePage eq 'operations' ? 'bg-gray-800' : 'hover:bg-gray-800'}">
                            <svg class="inline-block w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
                            </svg>
                            Opérations
                        </a>
                    </li>
                </sec:authorize>
                <li>
                    <a href="${pageContext.request.contextPath}/profile"
                       class="sidebar-link block py-2 px-4 rounded ${activePage eq 'profile' ? 'bg-gray-800' : 'hover:bg-gray-800'}">
                        <svg class="inline-block w-5 h-5 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path>
                        </svg>
                        Mon Profil
                    </a>
                </li>
            </ul>
        </nav>

        <div class="p-4 border-t border-gray-700">
            <div class="flex items-center mb-3">
                <div class="bg-blue-500 rounded-full w-8 h-8 flex items-center justify-center">
                        <span class="text-sm font-bold">
                            <sec:authentication property="name" var="username"/>
                            ${username.substring(0,1).toUpperCase()}
                        </span>
                </div>
                <div class="ml-3">
                    <p class="text-sm font-medium"><sec:authentication property="name" /></p>
                    <p class="text-xs text-gray-400">
                        <c:forEach var="authority" items="${pageContext.request.userPrincipal.authorities}">
                            <c:if test="${authority.authority.startsWith('ROLE_')}">
                                ${authority.authority.replace('ROLE_', '')}
                            </c:if>
                        </c:forEach>
                    </p>
                </div>
            </div>
            <a href="${pageContext.request.contextPath}/signout"
               class="block w-full text-center bg-red-600 hover:bg-red-700 text-white py-2 rounded transition">
                Déconnexion
            </a>
        </div>
    </div>

    <!-- Main Content -->
    <div class="flex-1 overflow-auto">
        <!-- Header -->
        <div class="bg-white shadow-sm border-b">
            <div class="px-6 py-4">
                <h1 class="text-2xl font-semibold text-gray-800">${title}</h1>
            </div>
        </div>

        <!-- Content -->
        <div class="p-6">
            <jsp:doBody />
        </div>
    </div>
</div>
</body>
</html>
