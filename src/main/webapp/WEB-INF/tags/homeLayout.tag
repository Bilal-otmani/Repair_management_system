<%@tag description="Public Page Layout" pageEncoding="utf-8"%>
<%@taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@attribute name="title" required="true"%>
<!doctype html>
<html lang="${pageContext.response.locale.language}" dir="${pageContext.response.locale.language == 'ar' ? 'rtl' : 'ltr'}" class="h-full bg-white scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="icon" type="image/x-icon" href="/favicon.ico">
    <title>${title} | <spring:message code="app.title" /></title>
    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Noto+Sans+Arabic:wght@100..900&display=swap" rel="stylesheet">
    <!-- Tailwind CSS -->
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <style>
        :root { 
            --color-primary: #FF0000; 
            --color-hover: #BE0F11;
        }
        body { 
            font-family: 'Inter', ${pageContext.response.locale.language == 'ar' ? "'Noto Sans Arabic'," : ''} sans-serif; 
            background-color: #FFFFFF;
        }
    </style>
</head>
<body class="min-h-full flex flex-col bg-slate-50/50">
    <!-- Simple Header -->
    <header class="h-24 bg-white border-b border-slate-100 flex items-center justify-between px-12 z-10 shrink-0">
        <a href="${pageContext.request.contextPath}/" class="flex items-center space-x-4">
            <img src="${pageContext.request.contextPath}/images/logo.png" alt="REPMAN" class="w-12">
            <span class="text-slate-900 font-black tracking-tighter text-xl uppercase">REP<span class="text-red-600">MAN</span></span>
        </a>
        
        <div class="flex items-center gap-4 rtl:flex-row-reverse">
            <!-- Language switcher -->
            <div class="flex items-center bg-slate-100 rounded-xl p-1 gap-1">
                <a href="?lang=en"
                   class="px-3 py-1.5 rounded-lg text-[9px] font-black uppercase tracking-widest transition-all
                          ${pageContext.response.locale.language == 'en' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-400 hover:text-slate-600'}">EN</a>
                <a href="?lang=fr"
                   class="px-3 py-1.5 rounded-lg text-[9px] font-black uppercase tracking-widest transition-all
                          ${pageContext.response.locale.language == 'fr' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-400 hover:text-slate-600'}">FR</a>
                <a href="?lang=ar"
                   class="px-3 py-1.5 rounded-lg text-[9px] font-black uppercase tracking-widest transition-all
                          ${pageContext.response.locale.language == 'ar' ? 'bg-white text-slate-900 shadow-sm' : 'text-slate-400 hover:text-slate-600'}">AR</a>
            </div>
            <!-- Dashboard link -->
            <sec:authorize access="isAuthenticated()">
                <a href="${pageContext.request.contextPath}/dashboard"
                   class="px-4 py-2 bg-slate-900 hover:bg-red-600 text-white text-[10px] font-black uppercase tracking-[0.2em] rounded-xl transition-colors">
                    <spring:message code="nav.dashboard" />
                </a>
            </sec:authorize>
        </div>
    </header>

    <main class="flex-grow flex flex-col">
        <jsp:doBody />
    </main>

    <!-- Simple Footer -->
    <footer class="py-10 border-t border-slate-100 text-center shrink-0">
        <p class="text-[10px] font-bold text-slate-300 uppercase tracking-[0.3em]">
            &copy; 2026 REPMAN
        </p>
    </footer>
</body>
</html>
