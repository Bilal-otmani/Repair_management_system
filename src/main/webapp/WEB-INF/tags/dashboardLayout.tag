<%@tag description="Main Page Layout" pageEncoding="utf-8"%>
<%@taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@attribute name="title" required="true"%>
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
            border-right: 4px solid var(--color-primary);
        }
        [dir="rtl"] .sidebar-active {
            border-right: none;
            border-left: 4px solid var(--color-primary);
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
    <aside class="w-64 bg-white flex flex-col flex-shrink-0 border-r border-slate-200">
        <div class="p-8 border-b border-slate-100 flex flex-col items-center">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="REPMAN" class="w-24 mb-4">
            <span class="text-slate-900 font-extrabold tracking-tight text-lg uppercase">REP<span class="text-red-600">MAN</span></span>
        </div>

        <nav class="flex-grow py-6">
            <a href="${pageContext.request.contextPath}/" class="flex items-center px-8 py-3 text-sm font-semibold text-slate-600 hover:bg-slate-50 hover:text-slate-900 transition-colors">
                <svg class="w-5 h-5 mr-3 ${pageContext.response.locale.language == 'ar' ? 'ml-3 mr-0' : ''}" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M4 6h16M4 12h16M4 18h16"></path></svg>
                <spring:message code="nav.dashboard" />
            </a>
            <a href="${pageContext.request.contextPath}/dashboard/repairs" class="sidebar-active flex items-center px-8 py-3 text-sm font-bold">
                <svg class="w-5 h-5 mr-3 ${pageContext.response.locale.language == 'ar' ? 'ml-3 mr-0' : ''}" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path></svg>
                <spring:message code="nav.repairs" />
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
            <div class="flex items-center space-x-6 ${pageContext.response.locale.language == 'ar' ? 'space-x-reverse' : ''}">
                <div class="text-right ${pageContext.response.locale.language == 'ar' ? 'text-left' : ''}">
                    <span class="block text-xs font-bold text-slate-900" id="timer">00:00:00</span>
                    <span class="text-[10px] text-slate-400 font-medium">Hello, Saad</span>
                </div>
                <div class="w-10 h-10 rounded-full bg-slate-900 flex items-center justify-center text-white text-xs font-bold">
                    SA
                </div>
            </div>
        </header>
        <main class="flex-grow overflow-y-auto p-10 bg-slate-50/30">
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
    </script>
    </body>
    </html>