<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<t:dashboardLayout title="Repairs List">
    <jsp:body>
        <div class="max-w-7xl mx-auto px-6 py-6">
            <!-- Header Section -->
            <div class="flex flex-col md:flex-row md:items-center justify-between gap-8 mb-10 border-b border-slate-100 pb-10">
                <div>
                    <h1 class="text-4xl font-extrabold text-slate-900 tracking-tight mb-2">
                        <spring:message code="repair.list.title" />
                    </h1>
                    <div class="flex items-center space-x-3 ${pageContext.response.locale.language == 'ar' ? 'space-x-reverse' : ''}">
                        <span class="text-xs font-semibold text-slate-400 uppercase tracking-widest">Repairs List</span>
                    </div>
                </div>
                <div class="flex flex-col md:flex-row items-center gap-4 w-full md:w-auto">
                    <form action="${pageContext.request.contextPath}/dashboard/repairs" method="GET" class="flex flex-col md:flex-row items-center gap-4 w-full md:w-auto">
                        <input type="hidden" name="sort" value="${sort}">
                        <input type="hidden" name="dir" value="${dir}">
                        <t:searchInput name="query" value="${query}" placeholder="Search tracking, client..." />
                        <div class="relative w-full md:w-48">
                            <select name="status" onchange="this.form.submit()" 
                                    class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                <option value="">All Statuses</option>
                                <option value="0" ${status == 0 ? 'selected' : ''}>Pending</option>
                                <option value="1" ${status == 1 ? 'selected' : ''}>Completed</option>
                                <option value="2" ${status == 2 ? 'selected' : ''}>Canceled</option>
                            </select>
                            <div class="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 pointer-events-none">
                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path></svg>
                            </div>
                        </div>
                        <c:if test="${not empty query or not empty status}">
                            <a href="${pageContext.request.contextPath}/dashboard/repairs" class="text-xs font-bold text-slate-400 hover:text-red-600 uppercase tracking-widest whitespace-nowrap">
                                Reset View
                            </a>
                        </c:if>
                    </form>
                    <t:button href="${pageContext.request.contextPath}/dashboard/repairs/create">+ New Repair</t:button>
                </div>
            </div>

            <!-- Repairs Table -->
            <t:dataTable>
                <thead>
                    <tr class="bg-slate-50 border-b border-slate-200">
                        <t:th label="Tracking" />
                        <t:th label="Client" />
                        <t:th label="Device" />
                        <t:th label="Date" sortProp="createdAt" currentSort="${sort}" currentDir="${dir}" query="${query}" status="${status}" />
                        <t:th label="Status" align="center" />
                        <t:th label="Actions" align="right" />
                    </tr>
                </thead>
                <tbody class="divide-y divide-slate-100">
                    <c:forEach var="repair" items="${repairs}">
                        <tr class="group hover:bg-slate-50 transition-colors">
                            <t:td>
                                <div class="flex items-center space-x-2">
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
                                <div class="flex justify-end space-x-3 ${pageContext.response.locale.language == 'ar' ? 'space-x-reverse' : ''}">
                                    <c:if test="${repair.hasFacture}">
                                        <button data-id="${repair['id']}" onclick="openInvoiceModal(this.getAttribute('data-id'))" 
                                                class="p-2 bg-red-50 text-red-600 hover:bg-red-100 rounded-lg transition-colors" title="View Invoice">
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                                        </button>
                                    </c:if>
                                    <a href="${pageContext.request.contextPath}/dashboard/repairs/workshop/${repair.id}" 
                                       class="p-2 bg-blue-50 text-blue-600 hover:bg-blue-100 rounded-lg transition-colors" title="Open Workshop">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 11H5m14 0a2 2 0 012 2v6a2 2 0 01-2 2H5a2 2 0 01-2-2v-6a2 2 0 012-2m14 0V9a2 2 0 00-2-2M5 11V9a2 2 0 012-2m0 0V5a2 2 0 012-2h6a2 2 0 012 2v2M7 7h10"></path></svg>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/dashboard/repairs/edit/${repair.id}" 
                                       class="p-2 bg-slate-50 text-slate-400 hover:text-slate-600 hover:bg-slate-100 rounded-lg transition-colors" title="Edit Repair">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 5H6a2 2 0 00-2 2v11a2 2 0 002 2h11a2 2 0 002-2v-5m-1.414-9.414a2 2 0 112.828 2.828L11.828 15H9v-2.828l8.586-8.586z"></path></svg>
                                    </a>
                                    <a href="${pageContext.request.contextPath}/dashboard/repairs/delete/${repair.id}" 
                                       class="p-2 bg-slate-50 text-slate-300 hover:text-red-600 hover:bg-red-50 rounded-lg transition-colors" 
                                       onclick="return confirm('Are you sure you want to delete this repair?')" title="Delete Repair">
                                        <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path></svg>
                                    </a>
                                </div>
                            </t:td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty repairs}">
                        <tr>
                            <td colspan="6" class="px-8 py-24 text-center">
                                <p class="text-sm font-bold text-slate-300">No repairs found in the database.</p>
                            </td>
                        </tr>
                    </c:if>
                </tbody>
            </t:dataTable>
            
            <t:pagination page="${repairsPage}" query="${query}" status="${status}" sort="${sort}" dir="${dir}" />
        </div>

        <t:toast />

        <!-- Invoice Modal -->
        <div id="invoiceModal" class="hidden fixed inset-0 z-50 overflow-hidden bg-slate-900/60 backdrop-blur-sm flex items-center justify-center p-4 md:p-10">
            <div class="bg-white w-full max-w-5xl h-full flex flex-col rounded-3xl shadow-2xl overflow-hidden animate-in zoom-in-95 duration-200">
                <!-- Modal Header -->
                <div class="px-8 py-5 border-b border-slate-100 flex items-center justify-between">
                    <div>
                        <h3 class="text-lg font-black text-slate-900 tracking-tight">Invoice Viewer</h3>
                        <p class="text-[10px] font-bold text-slate-400 uppercase tracking-widest mt-0.5">Billing Interface</p>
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
                    <t:button variant="dark" onclick="closeInvoiceModal()">Close Terminal</t:button>
                </div>
            </div>
        </div>

        <script>
            function openInvoiceModal(repairId) {
                if (!repairId || repairId === "") {
                    console.error("DEBUG: repairId is missing");
                    alert("System Error: Reference ID not found.");
                    return;
                }
                const modal = document.getElementById('invoiceModal');
                const iframe = document.getElementById('invoiceIframe');
                console.log(repairId);
                const url = `${window.location.host}/dashboard/factures/pdf/` + repairId;
                console.log("DEBUG: Loading PDF from " + url);
                iframe.src = url;
                modal.classList.remove('hidden');
                document.body.classList.add('overflow-hidden');
            }

            function closeInvoiceModal() {
                const modal = document.getElementById('invoiceModal');
                const iframe = document.getElementById('invoiceIframe');
                modal.classList.add('hidden');
                iframe.src = "";
                document.body.classList.remove('overflow-hidden');
            }

            function copyToClipboard(text) {
                navigator.clipboard.writeText(text).then(() => {
                    showToast("Code Copied: " + text.toUpperCase());
                }).catch(err => {
                    console.error('Failed to copy: ', err);
                });
            }

            // Close on escape key
            document.addEventListener('keydown', (e) => {
                if (e.key === 'Escape') closeInvoiceModal();
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
