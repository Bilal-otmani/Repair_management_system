<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:dashboardLayout title="Administration" activePage="adminOwners">
    <jsp:body>
        <div class="max-w-full mx-auto space-y-8">

            <!-- Admin Header -->
            <div class="flex flex-col md:flex-row md:items-end justify-between gap-4 border-b border-slate-100 pb-8">
                <div>
                    <h1 class="text-3xl font-bold text-slate-900 tracking-tight text-red-600">Admin Control</h1>
                    <p class="text-slate-400 text-sm font-medium mt-1">Manage global system settings and shop owners.</p>
                </div>
            </div>

            <div class="grid grid-cols-1 lg:grid-cols-3 gap-8">
                
                <!-- System Branding Settings -->
                <div class="lg:col-span-1 space-y-6">
                    <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                        <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest mb-8 flex items-center gap-2">
                            <svg class="w-4 h-4 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10.325 4.317c.426-1.756 2.924-1.756 3.35 0a1.724 1.724 0 002.573 1.066c1.543-.94 3.31.826 2.37 2.37a1.724 1.724 0 001.065 2.572c1.756.426 1.756 2.924 0 3.35a1.724 1.724 0 00-1.066 2.573c.94 1.543-.826 3.31-2.37 2.37a1.724 1.724 0 00-2.572 1.065c-.426 1.756-2.924 1.756-3.35 0a1.724 1.724 0 00-2.573-1.066c-1.543.94-3.31-.826-2.37-2.37a1.724 1.724 0 00-1.065-2.572c-1.756-.426-1.756-2.924 0-3.35a1.724 1.724 0 001.066-2.573c-.94-1.543.826-3.31 2.37-2.37.996.608 2.296.07 2.572-1.065z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"></path></svg>
                            Branding
                        </h4>
                        
                        <form action="${pageContext.request.contextPath}/admin/settings/update" method="POST" enctype="multipart/form-data" class="space-y-6">
                            <div class="space-y-2">
                                <label class="text-[10px] font-black text-slate-400 uppercase tracking-widest">App Title</label>
                                <input type="text" name="appTitle" value="${appSettings.appTitle}" 
                                       class="w-full bg-slate-50 border border-slate-200 rounded-xl py-3 px-4 text-sm font-bold focus:outline-none focus:border-red-500 transition-all">
                            </div>

                            <div class="space-y-2">
                                <label class="text-[10px] font-black text-slate-400 uppercase tracking-widest">Custom Logo</label>
                                <div class="flex items-center gap-4 p-4 bg-slate-50 rounded-2xl border border-slate-100">
                                    <div class="w-12 h-12 rounded-xl overflow-hidden bg-white border border-slate-200 flex-shrink-0">
                                        <c:choose>
                                            <c:when test="${not empty appSettings.appLogo}">
                                                <img id="logoPreview" src="${pageContext.request.contextPath}/uploads/profiles/${appSettings.appLogo}" class="w-full h-full object-contain">
                                            </c:when>
                                            <c:otherwise>
                                                <img id="logoPreview" src="${pageContext.request.contextPath}/images/logo.png" class="w-full h-full object-contain">
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                    <input type="file" name="appLogoFile" onchange="previewLogo(this)" class="text-[10px] text-slate-400 file:mr-4 file:py-2 file:px-4 file:rounded-full file:border-0 file:text-[10px] file:font-black file:uppercase file:bg-slate-900 file:text-white hover:file:bg-red-600 transition-all">
                                </div>
                            </div>

                            <button type="submit" class="w-full py-3.5 bg-slate-900 text-white text-[11px] font-black uppercase tracking-widest rounded-xl hover:bg-red-600 transition-all shadow-lg shadow-slate-100">
                                Update Branding
                            </button>
                        </form>
                    </div>

                    <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                        <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest mb-6">Add New Owner</h4>
                        <form:form action="${pageContext.request.contextPath}/admin/owners/add" method="POST" modelAttribute="ownerRequest" class="space-y-4">
                            <form:input path="firstName" placeholder="First Name" required="true" class="w-full bg-slate-50 border border-slate-200 rounded-xl py-2.5 px-4 text-xs font-bold" />
                            <form:input path="lastName" placeholder="Last Name" required="true" class="w-full bg-slate-50 border border-slate-200 rounded-xl py-2.5 px-4 text-xs font-bold" />
                            <form:input path="username" placeholder="Username" required="true" class="w-full bg-slate-50 border border-slate-200 rounded-xl py-2.5 px-4 text-xs font-bold" />
                            <form:input path="email" type="email" placeholder="Email Address" required="true" class="w-full bg-slate-50 border border-slate-200 rounded-xl py-2.5 px-4 text-xs font-bold" />
                            <form:input path="password" type="password" placeholder="Password" required="true" class="w-full bg-slate-50 border border-slate-200 rounded-xl py-2.5 px-4 text-xs font-bold" />
                            <button type="submit" class="w-full py-3 bg-red-600 text-white text-[10px] font-black uppercase tracking-widest rounded-xl hover:bg-red-700 transition-all">
                                Create Account
                            </button>
                        </form:form>
                    </div>

                    <!-- System Status -->
                    <div class="bg-white border border-slate-200 rounded-3xl p-8 shadow-sm">
                        <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest mb-6">System Status</h4>
                        <div class="space-y-4">
                            <div class="flex justify-between items-center">
                                <span class="text-[10px] font-bold text-slate-400 uppercase">Memory</span>
                                <span class="text-xs font-black text-slate-900">${serverInfo.usedMemoryMB} / ${serverInfo.totalMemoryMB} MB</span>
                            </div>
                            <div class="w-full h-1.5 bg-slate-50 rounded-full overflow-hidden">
                                <div class="h-full bg-emerald-500" style="width: ${(serverInfo.usedMemoryMB / serverInfo.totalMemoryMB) * 100}%"></div>
                            </div>
                            <div class="pt-2 space-y-2">
                                <div class="flex justify-between items-center">
                                    <span class="text-[10px] font-bold text-slate-400 uppercase">OS</span>
                                    <span class="text-[10px] font-black text-slate-700">${serverInfo.osName}</span>
                                </div>
                                <div class="flex justify-between items-center">
                                    <span class="text-[10px] font-bold text-slate-400 uppercase">Java</span>
                                    <span class="text-[10px] font-black text-slate-700">v${serverInfo.javaVersion}</span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Owners List -->
                <div class="lg:col-span-2 bg-white border border-slate-200 rounded-3xl p-8 shadow-sm h-fit">
                    <div class="flex items-center justify-between mb-10">
                        <div>
                            <h4 class="text-sm font-black text-slate-900 uppercase tracking-widest">Active Owners</h4>
                            <p class="text-[10px] font-bold text-slate-400 uppercase mt-1">Platform Subscribers</p>
                        </div>
                        <span class="text-[10px] font-bold text-red-600 bg-red-50 px-3 py-1.5 rounded-full border border-red-100">${fn:length(owners)} Total</span>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full">
                            <thead>
                                <tr class="text-left border-b border-slate-50">
                                    <th class="pb-4 text-[10px] font-black text-slate-400 uppercase tracking-widest">Owner</th>
                                    <th class="pb-4 text-[10px] font-black text-slate-400 uppercase tracking-widest text-right">Actions</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-slate-50">
                                <c:forEach var="owner" items="${owners}">
                                    <tr class="group">
                                        <td class="py-4">
                                            <div class="flex items-center gap-3">
                                                <div class="w-10 h-10 rounded-xl overflow-hidden border border-slate-100 flex-shrink-0">
                                                    <c:choose>
                                                        <c:when test="${not empty owner.profileImage}">
                                                            <img src="${pageContext.request.contextPath}/uploads/profiles/${owner.profileImage}" class="w-full h-full object-cover">
                                                        </c:when>
                                                        <c:otherwise>
                                                            <img src="https://ui-avatars.com/api/?name=${fn:replace(owner.firstName, ' ', '+')}+${fn:replace(owner.lastName, ' ', '+')}&background=f1f5f9&color=64748b&bold=true" class="w-full h-full object-cover">
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div>
                                                    <p class="text-sm font-black text-slate-900">${owner.firstName} ${owner.lastName}</p>
                                                    <p class="text-[10px] font-medium text-slate-400">${owner.email}</p>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="py-4 text-right">
                                            <form action="${pageContext.request.contextPath}/admin/owners/${owner.id}/delete" method="POST" class="inline">
                                                <button type="submit" onclick="return confirm('Supprimer ce propriétaire ?')" class="p-2 hover:bg-slate-50 rounded-lg text-slate-300 hover:text-red-600 transition-colors">
                                                    <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path></svg>
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <t:toast />

        <script>
            function previewLogo(input) {
                if (input.files && input.files[0]) {
                    var reader = new FileReader();
                    reader.onload = function(e) {
                        document.getElementById('logoPreview').src = e.target.result;
                    }
                    reader.readAsDataURL(input.files[0]);
                }
            }

            <c:if test="${not empty success}">
                document.addEventListener('DOMContentLoaded', () => showToast("${success}"));
            </c:if>
            <c:if test="${not empty error}">
                document.addEventListener('DOMContentLoaded', () => showToast("${error}"));
            </c:if>
        </script>
    </jsp:body>
</t:dashboardLayout>
