<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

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

                <form action="${pageContext.request.contextPath}/dashboard/repairs" method="GET" class="mt-5 grid grid-cols-1 sm:grid-cols-2 xl:grid-cols-[minmax(16rem,1.3fr)_minmax(11rem,0.8fr)_minmax(12rem,0.9fr)_minmax(11rem,0.75fr)_auto] gap-3 items-end">
                        <input type="hidden" name="sort" value="${sort}">
                        <input type="hidden" name="dir" value="${dir}">
                        <div class="sm:col-span-2 xl:col-span-1">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Recherche</label>
                            <t:searchInput name="query" value="${query}" placeholder="${searchPlaceholder}" />
                        </div>
                        <div class="relative w-full">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Magasin</label>
                            <select name="storeId" onchange="this.form.submit()"
                                    class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                <option value="">Tous les magasins</option>
                                <c:forEach var="store" items="${stores}">
                                    <option value="${store.id}" ${storeId == store.id ? 'selected' : ''}>${store.name}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="relative w-full">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Réparateur</label>
                            <select name="repairerId" onchange="this.form.submit()"
                                    class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                <option value="">Tous les réparateurs</option>
                                <c:forEach var="repairer" items="${repairers}">
                                    <c:set var="repairerStoreIds" value=","/>
                                    <c:forEach var="store" items="${repairer.stores}">
                                        <c:set var="repairerStoreIds" value="${repairerStoreIds}${store.id},"/>
                                    </c:forEach>
                                    <option value="${repairer.id}" data-store-ids="${repairerStoreIds}" ${repairerId == repairer.id ? 'selected' : ''}>${repairer.firstName} ${repairer.lastName}</option>
                                </c:forEach>
                            </select>
                        </div>
                        <div class="relative w-full">
                            <label class="block text-[11px] font-bold text-slate-500 uppercase tracking-wider mb-2">Statut</label>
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
                        <t:th label="Magasin" />
                        <t:th label="Réparateur" />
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
                            <t:td>
                                <div class="flex flex-col">
                                    <span class="text-sm font-bold text-slate-900">${repair.storeName}</span>
                                </div>
                            </t:td>
                            <t:td>
                                <div class="flex flex-col">
                                    <span class="text-sm font-bold text-slate-900">${repair.repairerName}</span>
                                </div>
                            </t:td>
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
                                <t:statusBadge status="${not empty repair.repairDevices ? repair.repairDevices[0].status : repair.statusGlobal}" scope="device" />
                            </t:td>
                            <t:td align="right">
                                <div class="flex justify-end gap-2 rtl:flex-row-reverse">
                                    <c:if test="${repair.hasFacture}">
                                        <button data-id="${repair['id']}" onclick="openInvoiceModal(this.getAttribute('data-id'))"
                                                class="inline-flex items-center justify-center w-9 h-9 border border-red-100 bg-red-50 text-red-600 hover:bg-red-100 rounded-xl transition-colors" title="View Invoice">
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                                        </button>
                                    </c:if>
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
                            <td colspan="8" class="px-8 py-24 text-center">
                                <p class="text-sm font-bold text-slate-300">${noResults}</p>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </t:dataTable>

            <t:pagination page="${repairsPage}" query="${query}" status="${status}" storeId="${storeId}" repairerId="${repairerId}" sort="${sort}" dir="${dir}" />
        </div>

        <t:toast />

        <c:if test="${not empty flashMsg}">
            <spring:message code="${flashMsg}" var="resolvedFlash" />
            <script>document.addEventListener('DOMContentLoaded', () => showToast("${resolvedFlash}"));</script>
        </c:if>

        <script>
            document.addEventListener('DOMContentLoaded', function() {
                const storeFilter = document.querySelector('select[name="storeId"]');
                const repairerFilter = document.querySelector('select[name="repairerId"]');
                if (!storeFilter || !repairerFilter) return;

                function filterRepairers() {
                    const selectedStore = storeFilter.value;
                    Array.from(repairerFilter.options).forEach(option => {
                        if (!option.value) {
                            option.hidden = false;
                            return;
                        }
                        const storeIds = option.dataset.storeIds || '';
                        const visible = !selectedStore || storeIds.includes(',' + selectedStore + ',');
                        option.hidden = !visible;
                        if (!visible && option.selected) option.selected = false;
                    });
                }

                storeFilter.addEventListener('change', filterRepairers);
                filterRepairers();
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
