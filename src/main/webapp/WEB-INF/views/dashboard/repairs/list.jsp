<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>

<spring:message code="repair.list.title" var="pageTitle" />
<spring:message code="repair.list.subtitle" var="listSubtitle" />
<spring:message code="repair.list.search" var="searchPlaceholder" />
<spring:message code="repair.list.all.statuses" var="allStatuses" />
<spring:message code="repair.status.pending" var="statusPending" />
<spring:message code="repair.status.completed" var="statusCompleted" />
<spring:message code="repair.status.canceled" var="statusCanceled" />
<spring:message code="repair.status.delivered" var="statusDelivered" />
<spring:message code="repair.list.reset" var="resetView" />
<spring:message code="repair.list.new" var="newRepair" />
<spring:message code="repair.list.tracking" var="colTracking" />
<spring:message code="repair.list.client" var="colClient" />
<spring:message code="repair.list.device" var="colDevice" />
<spring:message code="repair.list.date" var="colDate" />
<spring:message code="repair.list.status" var="colStatus" />
<spring:message code="repair.list.actions" var="colActions" />
<spring:message code="repair.list.no.results" var="noResults" />
<spring:message code="common.search" var="searchLabel" />
<spring:message code="common.status" var="statusLabel" />
<spring:message code="repair.list.repairer" var="repairerLabel" />
<spring:message code="repair.list.all.repairers" var="allRepairers" />
<spring:message code="repair.invoice.viewer" var="invoiceViewer" />
<spring:message code="repair.invoice.billing" var="invoiceBilling" />
<spring:message code="repair.invoice.close" var="invoiceClose" />
<spring:message code="repair.copy.success" var="msgCopied" />
<spring:message code="repair.error.ref" var="msgErrRef" />
<spring:message code="repair.delete.title" var="deleteTitle" />
<spring:message code="repair.delete.confirm" var="deleteConfirm" />
<spring:message code="repair.delete.warning" var="deleteWarning" />
<spring:message code="repair.delete.btn" var="deleteBtn" />
<spring:message code="repair.form.cancel" var="cancelBtn" />

<t:dashboardLayout title="${pageTitle}" activePage="repairs">
    <jsp:body>
        <div class="w-full space-y-5">
            <!-- Header Section -->
            <div class="bg-white border border-slate-200 rounded-2xl shadow-sm p-4 sm:p-5 lg:p-6">
                <div class="flex flex-col lg:flex-row lg:items-start justify-between gap-5">
                    <div class="min-w-0">
                        <h1 class="text-2xl sm:text-3xl font-extrabold text-slate-900 tracking-tight mb-2">
                            ${pageTitle}
                        </h1>
                        <div class="flex items-center space-x-3 rtl:space-x-reverse">
                            <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">${listSubtitle}</span>
                        </div>
                    </div>
                    <a href="${pageContext.request.contextPath}/dashboard/repairs/create"
                       class="inline-flex items-center justify-center gap-2 w-full sm:w-auto px-5 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-extrabold shadow-lg shadow-red-100">
                        <span class="text-lg leading-none">+</span>
                        <span>${newRepair}</span>
                    </a>
                </div>

                <form action="${pageContext.request.contextPath}/dashboard/repairs" method="GET" 
                      class="mt-5 grid grid-cols-1 sm:grid-cols-2 <sec:authorize access="hasRole('OWNER')">xl:grid-cols-[minmax(16rem,1.3fr)_minmax(12rem,0.9fr)_minmax(11rem,0.75fr)_auto]</sec:authorize><sec:authorize access="!hasRole('OWNER')">xl:grid-cols-[minmax(16rem,1.3fr)_minmax(11rem,0.75fr)_auto]</sec:authorize> gap-3 items-end">
                        <input type="hidden" name="sort" value="${sort}">
                        <input type="hidden" name="dir" value="${dir}">
                        <div class="sm:col-span-2 xl:col-span-1">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${searchLabel}</label>
                            <t:searchInput name="query" value="${query}" placeholder="${searchPlaceholder}" />
                        </div>
                        
                        <sec:authorize access="hasRole('OWNER')">
                            <div class="relative w-full">
                                <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${repairerLabel}</label>
                                <select name="repairerId" onchange="this.form.submit()"
                                        class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                    <option value="">${allRepairers}</option>
                                    <c:forEach var="repairer" items="${repairers}">
                                        <option value="${repairer.id}" ${repairerId == repairer.id ? 'selected' : ''}>${repairer.firstName} ${repairer.lastName}</option>
                                    </c:forEach>
                                </select>
                            </div>
                        </sec:authorize>
                        <div class="relative w-full">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">${statusLabel}</label>
                            <select name="status" onchange="this.form.submit()"
                                    class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                <option value="">${allStatuses}</option>
                                <option value="0" ${status == 0 ? 'selected' : ''}>${statusPending}</option>
                                <option value="1" ${status == 1 ? 'selected' : ''}>${statusCompleted}</option>
                                <option value="2" ${status == 2 ? 'selected' : ''}>${statusCanceled}</option>
                                <option value="3" ${status == 3 ? 'selected' : ''}>${statusDelivered}</option>
                            </select>
                            <div class="absolute end-3 bottom-3.5 text-slate-400 pointer-events-none">
                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path></svg>
                            </div>
                        </div>
                        <div class="flex sm:col-span-2 xl:col-span-1 xl:justify-end">
                            <c:if test="${not empty query or not empty status or not empty storeId or not empty repairerId}">
                                <a href="${pageContext.request.contextPath}/dashboard/repairs" class="inline-flex items-center justify-center w-full xl:w-auto min-h-11 px-4 rounded-xl border border-slate-200 text-xs font-extrabold text-slate-500 hover:text-red-600 hover:border-red-200 hover:bg-red-50 uppercase tracking-widest whitespace-nowrap">
                                    ${resetView}
                                </a>
                            </c:if>
                        </div>
                </form>
            </div>

            <!-- Repairs Table -->
            <t:dataTable cssClass="rounded-2xl">
                <thead>
                    <tr class="bg-slate-50 border-b border-slate-200">
                        <t:th label="${colTracking}" />
                        <t:th label="${colClient}" />
                        <sec:authorize access="hasRole('OWNER')">
                            <t:th label="${repairerLabel}" />
                        </sec:authorize>
                        <t:th label="${colDevice}" />
                        <t:th label="${colDate}" sortProp="createdAt" currentSort="${sort}" currentDir="${dir}" query="${query}" status="${status}" />
                        <t:th label="${colStatus}" align="center" />
                        <t:th label="${colActions}" align="right" />
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100">
                    <c:forEach var="repair" items="${repairs}">
                        <tr class="group hover:bg-slate-50 transition-colors">
                            <t:td>
                                <div class="flex items-center space-x-2 rtl:space-x-reverse">
                                    <span class="text-sm font-bold text-slate-900">${repair.trackingCode.toUpperCase()}</span>
                                    <button onclick="copyToClipboard('${repair.trackingCode}')" class="text-slate-400 hover:text-red-600 transition-colors cursor-pointer" title="Copy tracking code">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M8 16H6a2 2 0 01-2-2V6a2 2 0 012-2h8a2 2 0 012 2v2m-6 12h8a2 2 0 002-2v-8a2 2 0 00-2-2h-8a2 2 0 00-2 2v8a2 2 0 002 2z"></path></svg>
                                    </button>
                                </div>
                            </t:td>
                            <t:td>
                                <div class="flex flex-col">
                                    <span class="text-sm font-bold text-slate-900 capitalize">${repair.client.name}</span>
                                    <span class="text-xs text-slate-400 mt-0.5">${repair.client.phoneNumber}</span>
                                </div>
                            </t:td>
                            <sec:authorize access="hasRole('OWNER')">
                                <t:td>
                                    <div class="flex flex-col">
                                        <span class="text-sm font-bold text-slate-900">${repair.repairerName}</span>
                                    </div>
                                </t:td>
                            </sec:authorize>
                            <t:td>
                                <div class="flex flex-col">
                                    <span class="text-sm font-bold text-slate-900 uppercase">${repair.repairDevices[0].deviceName}</span>
                                    <span class="text-[10px] font-bold text-slate-400 tracking-tight">${not empty repair.repairDevices[0].imei ? 'IMEI: '.concat(repair.repairDevices[0].imei) : 'NO IMEI'}</span>
                                </div>
                            </t:td>
                            <t:td>
                                <span class="text-xs font-bold text-slate-400">${repair.formattedDate}</span>
                            </t:td>
                            <t:td align="center">
                                <t:statusBadge status="${repair.statusGlobal}" />
                            </t:td>
                            <t:td align="right">
                                <div class="flex justify-end gap-2 rtl:flex-row-reverse">
                                    <c:if test="${repair.hasFacture}">
                                        <button data-id="${repair['id']}" onclick="openInvoiceModal(this.getAttribute('data-id'))"
                                                class="inline-flex items-center justify-center w-9 h-9 border border-red-100 bg-red-50 text-red-600 hover:bg-red-100 rounded-xl transition-colors" title="View Invoice">
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                                        </button>
                                    </c:if>
                                    <a href="${pageContext.request.contextPath}/dashboard/repairs/payment/${repair.id}"
                                       class="inline-flex items-center justify-center w-9 h-9 border border-emerald-100 bg-emerald-50 text-emerald-700 hover:bg-emerald-100 rounded-xl transition-colors" title="Payment Tracking">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/dashboard/repairs/workshop/${repair.id}"
                                       class="inline-flex items-center justify-center w-9 h-9 border border-sky-100 bg-sky-50 text-sky-700 hover:bg-sky-100 rounded-xl transition-colors" title="Open Workshop">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"></path></svg>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/dashboard/repairs/edit/${repair.id}"
                                       class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-500 hover:text-slate-700 hover:bg-slate-50 rounded-xl transition-colors" title="Edit Repair">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path></svg>
                                    </a>
                                    <button type="button"
                                            onclick="openDeleteModal('${repair.id}', '${repair.trackingCode}')"
                                            class="inline-flex items-center justify-center w-9 h-9 border border-slate-200 bg-white text-slate-400 hover:text-red-600 hover:bg-red-50 hover:border-red-100 rounded-xl transition-colors" title="${deleteTitle}">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path></svg>
                                    </button>
                                </div>
                            </t:td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty repairs}">
                        <tr>
                            <td colspan="<sec:authorize access="hasRole('OWNER')">7</sec:authorize><sec:authorize access="!hasRole('OWNER')">6</sec:authorize>" class="px-8 py-24 text-center">
                                <p class="text-sm font-bold text-slate-300">${noResults}</p>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </t:dataTable>

            <t:pagination page="${repairsPage}" query="${query}" status="${status}" repairerId="${repairerId}" sort="${sort}" dir="${dir}" />
        </div>

        <t:toast />

        <c:if test="${not empty flashMsg}">
            <spring:message code="${flashMsg}" var="resolvedFlash" />
            <script>document.addEventListener('DOMContentLoaded', () => showToast("${resolvedFlash}"));</script>
        </c:if>

        <!-- WhatsApp Prompt Modal -->
        <c:if test="${not empty newTrackingCode}">
            <div id="whatsappModal" class="fixed inset-0 z-[60] flex items-center justify-center p-4 bg-slate-900/80 backdrop-blur-md">
                <div class="bg-white w-full max-w-md rounded-[2.5rem] shadow-2xl overflow-hidden animate-in zoom-in-95 duration-300">
                    <div class="p-10 text-center">
                        <div class="w-20 h-20 rounded-3xl bg-emerald-50 border border-emerald-100 flex items-center justify-center mx-auto mb-6">
                            <svg class="w-10 h-10 text-emerald-600" fill="currentColor" viewBox="0 0 24 24">
                                <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L0 24l6.335-1.662c1.72.94 3.659 1.437 5.634 1.437h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
                            </svg>
                        </div>
                        <h3 class="text-2xl font-black text-slate-900 tracking-tight mb-2">Partager le code</h3>
                        <p class="text-slate-500 text-sm leading-relaxed mb-8">Voulez-vous envoyer le code de suivi <span class="font-bold text-red-600">${newTrackingCode}</span> à <span class="font-bold text-slate-900">${clientName}</span> via WhatsApp ?</p>
                        
                        <div class="flex flex-col gap-3">
                            <button onclick="sendWhatsApp('${clientPhone}', '${newTrackingCode}')" 
                                    class="w-full py-4 bg-emerald-600 hover:bg-emerald-700 text-white rounded-2xl font-black uppercase tracking-widest text-xs shadow-lg shadow-emerald-100 transition-all flex items-center justify-center gap-2">
                                <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L0 24l6.335-1.662c1.72.94 3.659 1.437 5.634 1.437h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/></svg>
                                Envoyer via WhatsApp
                            </button>
                            <button onclick="closeWhatsAppModal()" class="w-full py-4 text-slate-400 hover:text-slate-600 font-bold text-xs uppercase tracking-widest transition-colors">
                                Plus tard
                            </button>
                        </div>
                    </div>
                </div>
            </div>
            <script>
                function sendWhatsApp(phone, code) {
                    const message = encodeURIComponent("Bonjour, votre réparation est enregistrée. Code de suivi : " + code.toUpperCase() + ". Suivez l'état ici : " + window.location.origin);
                    // Clean phone number (remove spaces, etc.)
                    const cleanPhone = phone.replace(/\D/g, '');
                    const url = "https://web.whatsapp.com/send?phone=" + cleanPhone + "&text=" + message;
                    window.open(url, '_blank');
                    closeWhatsAppModal();
                }
                function closeWhatsAppModal() {
                    document.getElementById('whatsappModal').classList.add('hidden');
                }
            </script>
        </c:if>

        <script>
            document.addEventListener('DOMContentLoaded', function() {
                // No store filter logic needed as store is managed globally
            });
        </script>

        <!-- Invoice Modal -->
        <div id="invoiceModal" class="hidden fixed inset-0 z-50 overflow-hidden bg-slate-900/60 backdrop-blur-sm flex items-center justify-center p-4 md:p-10">
            <div class="bg-white w-full max-w-5xl h-full flex flex-col rounded-3xl shadow-2xl overflow-hidden animate-in zoom-in-95 duration-200">
                <!-- Modal Header -->
                <div class="px-8 py-5 border-b border-slate-100 flex items-center justify-between">
                    <div>
                        <h3 class="text-lg font-black text-slate-900 tracking-tight">${invoiceViewer}</h3>
                        <p class="text-[10px] font-bold text-slate-400 uppercase tracking-widest mt-0.5">${invoiceBilling}</p>
                    </div>
                    <button onclick="closeInvoiceModal()" class="p-2 hover:bg-slate-100 rounded-xl text-slate-400 hover:text-red-600 transition-all">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"></path></svg>
                    </button>
                </div>
                <!-- Modal Body -->
                <div class="flex-grow bg-slate-50 relative">
                    <iframe id="invoiceIframe" class="w-full h-full border-none" src=""></iframe>
                </div>
                <!-- Modal Footer -->
                <div class="px-8 py-4 bg-white border-t border-slate-100 flex justify-end">
                    <t:button variant="dark" onclick="closeInvoiceModal()">${invoiceClose}</t:button>
                </div>
            </div>
        </div>

        <!-- Delete Confirmation Modal -->
        <div id="deleteModal" class="hidden fixed inset-0 z-50 flex items-center justify-center p-4 bg-slate-900/60 backdrop-blur-sm">
            <div class="bg-white w-full max-w-md rounded-3xl shadow-2xl overflow-hidden animate-in zoom-in-95 duration-200">
                <!-- Icon + Header -->
                <div class="px-8 pt-8 pb-6 text-center">
                    <div class="w-14 h-14 rounded-2xl bg-red-50 border border-red-100 flex items-center justify-center mx-auto mb-5">
                        <svg class="w-7 h-7 text-red-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"/>
                        </svg>
                    </div>
                    <h3 class="text-lg font-black text-slate-900 tracking-tight mb-1">${deleteTitle}</h3>
                    <p id="deleteTrackingCode" class="text-xs font-bold text-red-600 uppercase tracking-widest mb-3"></p>
                    <p class="text-sm text-slate-500 leading-relaxed">${deleteWarning}</p>
                </div>
                <!-- Footer -->
                <div class="px-8 pb-8 flex items-center gap-3 rtl:flex-row-reverse">
                    <button onclick="closeDeleteModal()"
                            class="flex-1 px-4 py-3 rounded-xl border border-slate-200 text-sm font-bold text-slate-600 hover:bg-slate-50 transition-colors">
                        ${cancelBtn}
                    </button>
                    <a id="deleteConfirmBtn" href="#"
                       class="flex-1 px-4 py-3 rounded-xl bg-red-600 hover:bg-red-700 text-white text-sm font-bold text-center transition-colors">
                        ${deleteBtn}
                    </a>
                </div>
            </div>
        </div>

        <script>
            const _msgCopied  = "${msgCopied}";
            const _msgErrRef  = "${msgErrRef}";
            const _ctxPath    = "${pageContext.request.contextPath}";

            function openDeleteModal(id, trackingCode) {
                document.getElementById('deleteTrackingCode').textContent = trackingCode.toUpperCase();
                document.getElementById('deleteConfirmBtn').href = _ctxPath + '/dashboard/repairs/delete/' + id;
                document.getElementById('deleteModal').classList.remove('hidden');
                document.body.classList.add('overflow-hidden');
            }

            function closeDeleteModal() {
                document.getElementById('deleteModal').classList.add('hidden');
                document.body.classList.remove('overflow-hidden');
            }

            function openInvoiceModal(repairId) {
                if (!repairId || repairId === "") {
                    alert(_msgErrRef);
                    return;
                }
                const modal  = document.getElementById('invoiceModal');
                const iframe = document.getElementById('invoiceIframe');
                const url    = window.location.protocol + '//' + window.location.host + '${pageContext.request.contextPath}/dashboard/factures/pdf/' + repairId;
                iframe.src = url;
                modal.classList.remove('hidden');
                document.body.classList.add('overflow-hidden');
            }

            function closeInvoiceModal() {
                const modal  = document.getElementById('invoiceModal');
                const iframe = document.getElementById('invoiceIframe');
                modal.classList.add('hidden');
                iframe.src = "";
                document.body.classList.remove('overflow-hidden');
            }

            function copyToClipboard(text) {
                navigator.clipboard.writeText(text).then(() => {
                    showToast(_msgCopied + " " + text.toUpperCase());
                }).catch(err => {
                    console.error('Failed to copy: ', err);
                });
            }

            document.addEventListener('keydown', (e) => {
                if (e.key === 'Escape') { closeInvoiceModal(); closeDeleteModal(); }
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
