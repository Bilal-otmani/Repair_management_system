<%@tag description="Main Page Layout" pageEncoding="utf-8"%>
<%@taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@attribute name="title" required="true"%>
<%@attribute name="activePage" required="false" type="java.lang.String"%>
<!doctype html>
<html lang="${pageContext.response.locale.language}" dir="${pageContext.response.locale.language == 'ar' ? 'rtl' : 'ltr'}" class="h-full bg-white">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title} | <spring:message code="app.title" /></title>
    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Noto+Sans+Arabic:wght@100..900&display=swap" rel="stylesheet">
    <!-- Tailwind CSS -->
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <!-- SortableJS -->
    <script src="https://cdn.jsdelivr.net/npm/sortablejs@1.15.0/Sortable.min.js" defer></script>
    <style>
        :root { 
            --color-primary: #FF0000; 
            --color-hover: #BE0F11;
            --color-success: #043316;
            --color-border: #E2E8F0;
        }
        body { 
            font-family: 'Inter', ${pageContext.response.locale.language == 'ar' ? "'Noto Sans Arabic'," : ''} sans-serif; 
            background-color: #FFFFFF;
            color: #000000;
        }
        .sidebar-active {
            background-color: #FEE2E2;
            color: var(--color-primary) !important;
            font-weight: 700;
            border-inline-end: 4px solid var(--color-primary);
        }
        .btn-primary {
            background-color: var(--color-primary);
            color: white;
            font-weight: 600;
            transition: all 0.2s;
        }
        .btn-primary:hover {
            background-color: var(--color-hover);
        }

        /* Animation Utilities */
        @keyframes enter {
            from {
                opacity: var(--tw-enter-opacity, 1);
                transform: translate3d(var(--tw-enter-translate-x, 0), var(--tw-enter-translate-y, 0), 0) scale3d(var(--tw-enter-scale, 1), var(--tw-enter-scale, 1), var(--tw-enter-scale, 1));
            }
        }

        .animate-in {
            animation-name: enter;
            animation-duration: 150ms;
            --tw-enter-opacity: 1;
            --tw-enter-scale: 1;
            --tw-enter-translate-x: 0;
            --tw-enter-translate-y: 0;
            animation-fill-mode: both;
        }

        .fade-in { --tw-enter-opacity: 0; }
        .zoom-in-95 { --tw-enter-scale: 0.95; }
        .slide-in-from-bottom-2 { --tw-enter-translate-y: 0.5rem; }

        .duration-200 { animation-duration: 200ms; }
        .duration-300 { animation-duration: 300ms; }
        .duration-500 { animation-duration: 500ms; }
    </style>
</head>
<body class="h-full flex overflow-hidden">
    <!-- Sidebar -->
    <aside class="w-64 bg-white flex flex-col flex-shrink-0 border-e border-slate-200">
        <div class="p-8 border-b border-slate-100 flex flex-col items-center">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="REPMAN" class="w-24 mb-4">
            <span class="text-slate-900 font-extrabold tracking-tight text-lg uppercase">REP<span class="text-red-600">MAN</span></span>
        </div>

        <nav class="flex-grow py-6">
            <a href="${pageContext.request.contextPath}/" class="${empty activePage or activePage == 'dashboard' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M4 6h16M4 12h16M4 18h16"></path></svg>
                <spring:message code="nav.dashboard" />
            </a>
            <sec:authorize access="hasRole('ADMIN')">
                <a href="${pageContext.request.contextPath}/admin/owners" class="${activePage == 'adminOwners' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                    <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path></svg>
                    Owners
                </a>
            </sec:authorize>
            <sec:authorize access="hasAnyRole('OWNER','REPARATOR')">
                <a href="${pageContext.request.contextPath}/dashboard/repairs" class="${activePage == 'repairs' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                    <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path></svg>
                    <spring:message code="nav.repairs" />
                </a>
            </sec:authorize>
            <sec:authorize access="hasRole('OWNER')">
                <a href="${pageContext.request.contextPath}/owner/stores" class="${activePage == 'stores' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                    <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M3 21h18M5 21V7l8-4 8 4v14M9 21v-6h6v6"></path></svg>
                    Magasins
                </a>
                <a href="${pageContext.request.contextPath}/owner/repairers" class="${activePage == 'repairers' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                    <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 4.354a4 4 0 110 5.292M15 21H3v-1a6 6 0 0112 0v1zm0 0h6v-1a6 6 0 00-9-5.197M13 7a4 4 0 11-8 0 4 4 0 018 0z"></path></svg>
                    Réparateurs
                </a>
                <a href="${pageContext.request.contextPath}/owner/gains" class="${activePage == 'gains' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                    <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8V7m0 10v-1m9-4a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                    Gains
                </a>
            </sec:authorize>
<%--            <sec:authorize access="hasRole('REPARATOR')">
                <a href="${pageContext.request.contextPath}/repairer/operations" class="${activePage == 'operations' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                    <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                    Opérations
                </a>
            </sec:authorize>--%>
            <a href="${pageContext.request.contextPath}/profile" class="${activePage == 'profile' ? 'sidebar-active flex items-center px-8 py-3 text-sm font-bold' : 'flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors'}">
                <svg class="w-5 h-5 me-3" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path></svg>
                Mon Profil
            </a>
        </nav>

        <!-- Language Selector -->
        <div class="p-6 border-t border-slate-100">
            <div class="flex items-center bg-slate-50 p-1 rounded-lg border border-slate-200">
                <a href="?lang=en" class="flex-grow text-center text-[10px] font-bold py-2 rounded ${pageContext.response.locale.language == 'en' ? 'bg-white shadow-sm text-slate-900' : 'text-slate-400 hover:text-slate-600'}">EN</a>
                <a href="?lang=fr" class="flex-grow text-center text-[10px] font-bold py-2 rounded ${pageContext.response.locale.language == 'fr' ? 'bg-white shadow-sm text-slate-900' : 'text-slate-400 hover:text-slate-600'}">FR</a>
                <a href="?lang=ar" class="flex-grow text-center text-[10px] font-bold py-2 rounded ${pageContext.response.locale.language == 'ar' ? 'bg-white shadow-sm text-slate-900' : 'text-slate-400 hover:text-slate-600'}">AR</a>
            </div>
        </div>
    </aside>

    <!-- Main Content -->
    <div class="flex-grow flex flex-col overflow-hidden bg-white">
        <!-- ADDED shrink-0 HERE -->
        <header class="h-16 shrink-0 bg-white border-b border-slate-200 flex items-center justify-between px-10">
            <h1 class="text-xs font-bold text-slate-800 uppercase tracking-wide">${title}</h1>
            <div class="flex items-center space-x-6 rtl:space-x-reverse">
                <div class="text-end">
                    <span class="block text-xs font-bold text-slate-900" id="timer">00:00:00</span>
                    <span class="text-[10px] text-slate-400 font-medium">Hello, <sec:authentication property="name" /></span>
                </div>
                <div class="flex items-center space-x-3 rtl:space-x-reverse">
                    <div class="w-10 h-10 rounded-full bg-slate-900 flex items-center justify-center text-white text-xs font-bold uppercase">
                        <sec:authentication property="name" var="username"/>${username.substring(0,1)}
                    </div>
                    <form action="${pageContext.request.contextPath}/logout" method="post" class="m-0 inline">
                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
                        <button type="submit" class="text-red-500 hover:text-red-700 font-bold text-sm">Logout</button>
                    </form>
                </div>
            </div>
        </header>
        <main class="flex-grow overflow-y-auto p-4 sm:p-5 lg:p-5 bg-slate-50/30">
            <jsp:doBody />
        </main>
    </div>

    <script>
        function updateClock() {
            const now = new Date();
            document.getElementById('timer').textContent = now.toLocaleTimeString('en-GB', { hour12: false });
        }
        setInterval(updateClock, 1000);
        updateClock();

        function setupClientTable(options) {
            const table = document.getElementById(options.tableId);
            if (!table) return;

            const tbody = table.querySelector('tbody');
            const rows = Array.from(tbody.querySelectorAll('tr[data-row="true"]'));
            const emptyRow = tbody.querySelector('tr[data-empty-row="true"]');
            const searchInput = options.searchId ? document.getElementById(options.searchId) : null;
            const pageSizeSelect = options.pageSizeId ? document.getElementById(options.pageSizeId) : null;
            const resultLabel = options.resultLabelId ? document.getElementById(options.resultLabelId) : null;
            const pagination = options.paginationId ? document.getElementById(options.paginationId) : null;
            let currentPage = 1;

            function matchesFilters(row) {
                const searchValue = searchInput ? searchInput.value.trim().toLowerCase() : '';
                if (searchValue && !row.textContent.toLowerCase().includes(searchValue)) {
                    return false;
                }

                return (options.filters || []).every(function (filter) {
                    const control = document.getElementById(filter.id);
                    if (!control || !control.value) return true;
                    const rowValue = row.dataset[filter.dataKey] || '';
                    if (filter.contains) {
                        return rowValue.indexOf(control.value) !== -1;
                    }
                    return rowValue === control.value;
                });
            }

            function render() {
                const pageSize = pageSizeSelect ? parseInt(pageSizeSelect.value, 10) : 10;
                const filteredRows = rows.filter(matchesFilters);
                const totalPages = Math.max(1, Math.ceil(filteredRows.length / pageSize));
                currentPage = Math.min(currentPage, totalPages);
                const start = (currentPage - 1) * pageSize;
                const visibleRows = filteredRows.slice(start, start + pageSize);

                rows.forEach(function (row) { row.classList.add('hidden'); });
                visibleRows.forEach(function (row) { row.classList.remove('hidden'); });

                if (emptyRow) {
                    emptyRow.classList.toggle('hidden', filteredRows.length !== 0);
                }

                if (resultLabel) {
                    const first = filteredRows.length === 0 ? 0 : start + 1;
                    const last = Math.min(start + pageSize, filteredRows.length);
                    resultLabel.textContent = first + '-' + last + ' / ' + filteredRows.length;
                }

                if (pagination) {
                    pagination.innerHTML = '';
                    const previous = document.createElement('button');
                    previous.type = 'button';
                    previous.textContent = 'Précédent';
                    previous.className = 'px-3 py-2 rounded-lg border border-slate-200 text-xs font-bold text-slate-600 hover:bg-slate-50 disabled:opacity-40';
                    previous.disabled = currentPage === 1;
                    previous.onclick = function () { currentPage--; render(); };
                    pagination.appendChild(previous);

                    const pageInfo = document.createElement('span');
                    pageInfo.className = 'px-3 py-2 text-xs font-bold text-slate-500';
                    pageInfo.textContent = currentPage + ' / ' + totalPages;
                    pagination.appendChild(pageInfo);

                    const next = document.createElement('button');
                    next.type = 'button';
                    next.textContent = 'Suivant';
                    next.className = 'px-3 py-2 rounded-lg border border-slate-200 text-xs font-bold text-slate-600 hover:bg-slate-50 disabled:opacity-40';
                    next.disabled = currentPage === totalPages;
                    next.onclick = function () { currentPage++; render(); };
                    pagination.appendChild(next);
                }
            }

            const controls = [searchInput, pageSizeSelect].filter(Boolean);
            (options.filters || []).forEach(function (filter) {
                const control = document.getElementById(filter.id);
                if (control) controls.push(control);
            });
            controls.forEach(function (control) {
                control.addEventListener('input', function () { currentPage = 1; render(); });
                control.addEventListener('change', function () { currentPage = 1; render(); });
            });

            render();
        }
    </script>
    </body>
    </html>
