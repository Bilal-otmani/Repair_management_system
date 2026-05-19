<%@tag description="Public Page Layout" pageEncoding="utf-8"%>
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
        
        <div class="flex items-center space-x-8 ${pageContext.response.locale.language == 'ar' ? 'space-x-reverse' : ''}">
            <div class="flex items-center bg-slate-100 p-1 rounded-full px-4 space-x-4 ${pageContext.response.locale.language == 'ar' ? 'space-x-reverse' : ''}">
                <a href="?lang=en" class="text-[9px] font-black ${pageContext.response.locale.language == 'en' ? 'text-red-600' : 'text-slate-400'} uppercase tracking-widest">EN</a>
                <a href="?lang=fr" class="text-[9px] font-black ${pageContext.response.locale.language == 'fr' ? 'text-red-600' : 'text-slate-400'} uppercase tracking-widest">FR</a>
                <a href="?lang=ar" class="text-[9px] font-black ${pageContext.response.locale.language == 'ar' ? 'text-red-600' : 'text-slate-400'} uppercase tracking-widest">AR</a>
            </div>
            <a href="${pageContext.request.contextPath}/dashboard" class="text-[10px] font-black text-slate-900 uppercase tracking-[0.2em] border-b-2 border-red-600 pb-1">
                Dashboard
            </a>
        </div>
    </header>

    <main class="flex-grow flex flex-col">
        <jsp:doBody />
    </main>

    <!-- Simple Footer -->
    <footer class="py-10 border-t border-slate-100 text-center shrink-0">
        <p class="text-[10px] font-bold text-slate-300 uppercase tracking-[0.3em]">
            &copy; 2026 REPMAN &bull; SECURITY PROTOCOL ACTIVE
        </p>
    </footer>
</body>
</html>
