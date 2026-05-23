<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<spring:message code="repair.payment.title"             var="pageTitle" />
<spring:message code="repair.payment.back"              var="msgBack" />
<spring:message code="repair.payment.estimated"         var="msgEstimated" />
<spring:message code="repair.payment.paid"              var="msgPaid" />
<spring:message code="repair.payment.discount"          var="msgDiscount" />
<spring:message code="repair.payment.balance"           var="msgBalance" />
<spring:message code="repair.payment.add.payment"       var="msgAddPayment" />
<spring:message code="repair.payment.add.discount"      var="msgAddDiscount" />
<spring:message code="repair.payment.add.tip"           var="msgAddTip" />
<spring:message code="repair.payment.amount"            var="msgAmount" />
<spring:message code="repair.payment.note"              var="msgNote" />
<spring:message code="repair.payment.submit"            var="msgSubmit" />
<spring:message code="repair.payment.history"           var="msgHistory" />
<spring:message code="repair.payment.no.history"        var="msgNoHistory" />
<spring:message code="repair.payment.remove"            var="msgRemove" />
<spring:message code="repair.payment.balance.ok"        var="msgBalanceOk" />
<spring:message code="repair.payment.balance.remaining" var="msgBalanceRemaining" />
<spring:message code="repair.payment.create.invoice"    var="msgCreateInvoice" />
<spring:message code="repair.payment.invoice.created"   var="msgInvoiceCreated" />
<spring:message code="repair.payment.download.pdf"      var="msgDownloadPdf" />
<spring:message code="repair.payment.whatsapp.send"     var="msgWhatsapp" />
<spring:message code="repair.status.pending"            var="statusPending" />
<spring:message code="repair.status.completed"          var="statusCompleted" />
<spring:message code="repair.status.canceled"           var="statusCanceled" />
<spring:message code="repair.status.delivered"          var="statusDelivered" />
<spring:message code="workshop.repair.updated"          var="msgRepairUpdated" />
<spring:message code="workshop.update.failed"           var="msgUpdateFailed" />

<t:dashboardLayout title="${pageTitle}" activePage="repairs">
    <jsp:body>
        <div class="max-w-full mx-auto space-y-6">

            <!-- Header -->
            <div class="bg-white border border-slate-200 rounded-2xl p-6 shadow-sm flex flex-col md:flex-row justify-between items-center gap-4">
                <div class="flex items-center gap-4">
                    <div class="relative w-12 h-12 rounded-xl overflow-hidden bg-slate-100 cursor-pointer group" onclick="toggleBlur(this)">
                        <c:choose>
                            <c:when test="${not empty repair.client.profileImage}">
                                <img src="${pageContext.request.contextPath}/uploads/profiles/${repair.client.profileImage}" class="w-full h-full object-cover blur-xl transition-all duration-500" alt="">
                            </c:when>
                            <c:otherwise>
                                <img src="https://ui-avatars.com/api/?name=${fn:replace(repair.client.name,' ','+')}&background=0f172a&color=fff&size=64" class="w-full h-full object-cover blur-xl transition-all duration-500" alt="">
                            </c:otherwise>
                        </c:choose>
                        <div class="absolute inset-0 flex items-center justify-center bg-black/5 group-hover:bg-transparent transition-all reveal-hint">
                            <svg class="w-4 h-4 text-white drop-shadow-md" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/></svg>
                        </div>
                    </div>
                    <div>
                        <h2 class="text-xl font-bold text-slate-900">${repair.client.name}</h2>
                        <div class="flex flex-wrap items-center gap-x-3 gap-y-1 text-xs font-medium text-slate-500">
                            <span>${repair.client.phoneNumber}</span>
                            <span class="text-slate-300">•</span>
                            <span class="text-red-600 font-bold">${repair.trackingCode}</span>
                            <span class="text-slate-300">•</span>
                            <div id="statusDropdown" class="relative" dir="ltr">
                                <button type="button" id="statusBtn" onclick="toggleStatusDropdown()"
                                        class="flex items-center gap-2 text-[11px] font-black uppercase tracking-widest cursor-pointer px-3 py-1 rounded-full border transition-all select-none">
                                    <span id="statusDot" class="w-2 h-2 rounded-full flex-shrink-0"></span>
                                    <span id="statusLabel"></span>
                                    <svg id="statusChevron" class="w-3 h-3 transition-transform duration-200" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M19 9l-7 7-7-7"/></svg>
                                </button>
                                <div id="statusMenu" class="hidden absolute top-full mt-2 start-0 bg-white border border-slate-200 rounded-2xl shadow-xl z-20 min-w-[170px] py-1.5">
                                    <button onclick="selectStatus(0)" data-value="0" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-slate-50 transition-colors"><span class="w-2 h-2 rounded-full bg-red-500"></span>${statusPending}</button>
                                    <button onclick="selectStatus(1)" data-value="1" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-slate-50 transition-colors"><span class="w-2 h-2 rounded-full bg-emerald-500"></span>${statusCompleted}</button>
                                    <button onclick="selectStatus(2)" data-value="2" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-slate-50 transition-colors"><span class="w-2 h-2 rounded-full bg-slate-400"></span>${statusCanceled}</button>
                                    <div class="mx-4 my-1 border-t border-slate-100"></div>
                                    <button onclick="selectStatus(3)" data-value="3" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-indigo-50 transition-colors"><span class="w-2 h-2 rounded-full bg-indigo-500"></span>${statusDelivered}</button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <t:button href="${pageContext.request.contextPath}/dashboard/repairs" variant="outline" cssClass="px-4 py-2 text-xs font-bold uppercase tracking-wider">${msgBack}</t:button>
            </div>

            <!-- Main two-column layout -->
            <div class="grid grid-cols-1 lg:grid-cols-[1fr_340px] gap-6 items-start">

                <!-- LEFT: Add entry + History -->
                <div class="space-y-4">

                    <!-- Add entry form -->
                    <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                        <!-- Type toggle -->
                        <div class="flex border-b border-slate-200">
                            <button type="button" id="tab-payment" onclick="switchTab('payment')"
                                    class="flex-1 py-3.5 text-[10px] font-black uppercase tracking-widest transition-all text-emerald-700 border-b-2 border-emerald-600 bg-emerald-50/40">
                                + ${msgAddPayment}
                            </button>
                            <button type="button" id="tab-discount" onclick="switchTab('discount')"
                                    class="flex-1 py-3.5 text-[10px] font-black uppercase tracking-widest transition-all text-slate-400 border-b-2 border-transparent hover:bg-slate-50">
                                − ${msgAddDiscount}
                            </button>
                            <button type="button" id="tab-tip" onclick="switchTab('tip')"
                                    class="flex-1 py-3.5 text-[10px] font-black uppercase tracking-widest transition-all text-slate-400 border-b-2 border-transparent hover:bg-slate-50">
                                ★ ${msgAddTip}
                            </button>
                        </div>
                        <div class="p-5 flex items-end gap-3">
                            <div class="flex-1">
                                <label class="block text-[10px] font-bold text-slate-400 uppercase tracking-widest mb-1.5">${msgAmount}</label>
                                <div class="relative">
                                    <input type="number" id="entry-amount" min="0.01" step="0.01" placeholder="0.00"
                                           onkeydown="if(event.key==='Enter') submitEntry()"
                                           class="w-full bg-slate-50 border border-slate-200 rounded-xl py-2.5 px-3 pe-10 text-sm font-bold text-slate-900 placeholder:text-slate-300 focus:outline-none focus:border-red-400 transition-all" />
                                    <span class="absolute end-3 top-1/2 -translate-y-1/2 text-xs font-black text-slate-400">DH</span>
                                </div>
                            </div>
                            <div class="flex-1">
                                <label class="block text-[10px] font-bold text-slate-400 uppercase tracking-widest mb-1.5">${msgNote}</label>
                                <input type="text" id="entry-note" placeholder="..."
                                       onkeydown="if(event.key==='Enter') submitEntry()"
                                       class="w-full bg-slate-50 border border-slate-200 rounded-xl py-2.5 px-3 text-sm font-semibold text-slate-900 placeholder:text-slate-300 focus:outline-none focus:border-red-400 transition-all" />
                            </div>
                            <button type="button" onclick="submitEntry()" id="submit-btn"
                                    class="flex-shrink-0 px-5 py-2.5 bg-slate-900 hover:bg-slate-700 text-white text-xs font-black uppercase tracking-widest rounded-xl transition-colors whitespace-nowrap">
                                ${msgSubmit}
                            </button>
                        </div>
                    </div>

                    <!-- Payment history -->
                    <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">
                        <div class="px-6 py-4 border-b border-slate-100 flex items-center justify-between">
                            <h3 class="text-xs font-black text-slate-900 uppercase tracking-widest">${msgHistory}</h3>
                            <span id="history-count" class="text-[10px] font-bold text-slate-400 bg-slate-100 px-2 py-0.5 rounded-lg">${fn:length(payments)}</span>
                        </div>
                        <div id="payment-history" class="divide-y divide-slate-50">
                            <c:choose>
                                <c:when test="${empty payments}">
                                    <p id="history-empty" class="px-6 py-12 text-center text-sm font-bold text-slate-300">${msgNoHistory}</p>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="payment" items="${payments}">
                                        <div class="payment-entry flex items-center justify-between px-6 py-4" data-id="${payment.id}" data-tip="${payment.tip}">
                                            <div class="flex items-center gap-3">
                                                <div class="w-8 h-8 rounded-xl flex items-center justify-center flex-shrink-0 
                                                    <c:choose>
                                                        <c:when test="${payment.discount}">bg-amber-50 text-amber-600</c:when>
                                                        <c:when test="${payment.tip}">bg-indigo-50 text-indigo-600</c:when>
                                                        <c:otherwise>bg-emerald-50 text-emerald-600</c:otherwise>
                                                    </c:choose>">
                                                    <c:choose>
                                                        <c:when test="${payment.discount}">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M17 17h.01M7 7l10 10M7 17L17 7"/></svg>
                                                        </c:when>
                                                        <c:when test="${payment.tip}">
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.175 0l-3.976 2.888c-.783.57-1.838-.197-1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.382-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"/></svg>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <div>
                                                    <p class="text-sm font-bold 
                                                        <c:choose>
                                                            <c:when test="${payment.discount}">text-amber-600</c:when>
                                                            <c:when test="${payment.tip}">text-indigo-600</c:when>
                                                            <c:otherwise>text-slate-900</c:otherwise>
                                                        </c:choose>">
                                                        <c:choose>
                                                            <c:when test="${payment.discount}">−</c:when>
                                                            <c:when test="${payment.tip}">★ </c:when>
                                                            <c:otherwise>+</c:otherwise>
                                                        </c:choose><fmt:formatNumber value="${payment.absoluteAmount}" maxFractionDigits="2" minFractionDigits="0" /> DH
                                                    </p>
                                                    <c:if test="${not empty payment.note}">
                                                        <p class="text-xs text-slate-500 font-medium">${payment.note}</p>
                                                    </c:if>
                                                    <p class="text-[10px] font-mono text-slate-400">${payment.formattedDate}</p>
                                                </div>
                                            </div>
                                            <button type="button" onclick="removeEntry(this)"
                                                    class="p-1.5 rounded-lg text-slate-300 hover:text-red-500 hover:bg-red-50 transition-colors" title="${msgRemove}">
                                                <svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/></svg>
                                            </button>
                                        </div>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </div>

                <!-- RIGHT: Summary + Invoice -->
                <div class="bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden">

                    <!-- Balance summary -->
                    <div class="p-5 space-y-3 border-b border-slate-100">
                        <div class="flex items-center justify-between text-sm">
                            <span class="text-slate-500 font-medium">${msgEstimated}</span>
                            <span class="font-bold text-slate-900"><fmt:formatNumber value="${totalEstimated}" maxFractionDigits="2" minFractionDigits="0" /> DH</span>
                        </div>
                        <div class="flex items-center justify-between text-sm">
                            <span class="text-slate-500 font-medium">${msgDiscount}</span>
                            <span id="summary-discount" class="font-bold text-amber-600">− <fmt:formatNumber value="${totalDiscount}" maxFractionDigits="2" minFractionDigits="0" /> DH</span>
                        </div>
                        <div class="border-t border-dashed border-slate-200 pt-3 flex items-center justify-between text-sm">
                            <span class="text-slate-500 font-medium">${msgPaid}</span>
                            <span id="summary-paid" class="font-bold text-emerald-600"><fmt:formatNumber value="${totalPaid}" maxFractionDigits="2" minFractionDigits="0" /> DH</span>
                        </div>
                    </div>

                    <!-- Balance (big) -->
                    <div class="px-5 py-4 border-b border-slate-100">
                        <p class="text-[10px] font-bold text-slate-400 uppercase tracking-widest mb-1">${msgBalance}</p>
                        <p id="balance-display" class="text-3xl font-black ${balance <= 0 ? 'text-emerald-600' : 'text-red-600'}">
                            <fmt:formatNumber value="${balance < 0 ? 0 : balance}" maxFractionDigits="2" minFractionDigits="0" /> <span class="text-base font-bold">DH</span>
                        </p>
                        <!-- Progress bar -->
                        <div class="mt-3 h-1.5 bg-slate-100 rounded-full overflow-hidden">
                            <c:set var="denom" value="${totalEstimated - totalDiscount}" />
                            <c:set var="rawPct" value="${denom > 0 ? (totalPaid / denom) * 100 : 0}" />
                            <c:set var="pct" value="${rawPct > 100 ? 100 : rawPct}" />
                            <div id="progress-bar" class="h-full rounded-full transition-all duration-500 ${pct >= 100 ? 'bg-emerald-500' : 'bg-red-500'}" style="width: ${pct}%"></div>
                        </div>
                        <p id="progress-label" class="text-[10px] font-bold text-slate-400 mt-1 text-end"><fmt:formatNumber value="${pct}" maxFractionDigits="0" />%</p>
                    </div>

                    <!-- Invoice section -->
                    <div class="p-5">
                        <!-- Balance status hint -->
                        <div id="balance-status" class="rounded-xl px-4 py-3 mb-4 border flex items-center gap-2">
                            <svg id="balance-icon-ok"   class="w-4 h-4 text-emerald-600 flex-shrink-0 hidden" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M5 13l4 4L19 7"/></svg>
                            <svg id="balance-icon-warn" class="w-4 h-4 text-amber-600 flex-shrink-0 hidden"   fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M12 9v2m0 4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>
                            <p id="balance-msg" class="text-xs font-bold"></p>
                        </div>

                        <!-- Pre-invoice -->
                        <div id="pre-invoice">
                            <button type="button" id="btn-create-invoice" onclick="createInvoice()"
                                    class="w-full py-3 rounded-xl text-xs font-black uppercase tracking-widest transition-colors ${balance <= 0 ? 'bg-slate-900 hover:bg-slate-700 text-white cursor-pointer' : 'bg-slate-100 text-slate-400 cursor-not-allowed'}"
                                    ${balance > 0 ? 'disabled' : ''}>
                                ${msgCreateInvoice}
                            </button>
                            <c:if test="${repair.hasFacture}">
                                <p class="text-center text-[10px] text-slate-400 font-medium mt-2">An invoice already exists and will be regenerated.</p>
                            </c:if>
                        </div>

                        <!-- Post-invoice (shown after creation) -->
                        <div id="post-invoice" class="hidden space-y-3">
                            <div class="flex items-center justify-center gap-2 text-emerald-600 py-1">
                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M5 13l4 4L19 7"/></svg>
                                <span class="text-xs font-black">${msgInvoiceCreated}</span>
                            </div>
                            <a id="btn-pdf" href="#" target="_blank"
                               class="flex items-center justify-center gap-2 w-full py-2.5 bg-slate-900 hover:bg-slate-700 text-white text-xs font-black uppercase tracking-widest rounded-xl transition-colors">
                                <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 10v6m0 0l-3-3m3 3l3-3m2 8H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"/></svg>
                                ${msgDownloadPdf}
                            </a>
                            <button type="button" onclick="sendWhatsApp()"
                                    class="flex items-center justify-center gap-2 w-full py-2.5 bg-emerald-600 hover:bg-emerald-700 text-white text-xs font-black uppercase tracking-widest rounded-xl transition-colors">
                                <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L.057 24l6.305-1.654a11.882 11.882 0 005.683 1.448h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/></svg>
                                ${msgWhatsapp}
                            </button>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <t:toast />

        <script>
            const _ctxPath          = "${pageContext.request.contextPath}";
            const _repairId         = "${repair.id}";
            const _clientName       = "${fn:replace(repair.client.name, '\"', '')}";
            const _clientPhone      = "${repair.client.phoneNumber}";
            const _trackingCode     = "${repair.trackingCode}";
            const _msgNoHistory     = "${msgNoHistory}";
            const _msgRepairUpdated = "${msgRepairUpdated}";
            const _msgUpdateFailed  = "${msgUpdateFailed}";

            let totalEstimated = ${totalEstimated};
            let totalPaid      = ${totalPaid};
            let totalDiscount  = ${totalDiscount};
            let balance        = ${balance};
            let activeTab      = 'payment';

            /* ── Status dropdown ── */
            const STATUS_CONFIG = {
                0: { label: '${statusPending}',   dot: 'bg-red-500',     btn: 'text-red-600 bg-red-50 border-red-200' },
                1: { label: '${statusCompleted}', dot: 'bg-emerald-500', btn: 'text-emerald-700 bg-emerald-50 border-emerald-200' },
                2: { label: '${statusCanceled}',  dot: 'bg-slate-400',   btn: 'text-slate-500 bg-slate-100 border-slate-200' },
                3: { label: '${statusDelivered}', dot: 'bg-indigo-500',  btn: 'text-indigo-600 bg-indigo-50 border-indigo-200' },
            };
            let currentStatus = ${repair.statusGlobal};
            let dropdownOpen  = false;

            function applyStatusStyle(status) {
                const cfg = STATUS_CONFIG[status];
                const btn = document.getElementById('statusBtn');
                const dot = document.getElementById('statusDot');
                btn.classList.remove('text-red-600','bg-red-50','border-red-200','text-emerald-700','bg-emerald-50','border-emerald-200','text-slate-500','bg-slate-100','border-slate-200','text-indigo-600','bg-indigo-50','border-indigo-200');
                cfg.btn.split(' ').forEach(c => btn.classList.add(c));
                dot.className = 'w-2 h-2 rounded-full flex-shrink-0 ' + cfg.dot;
                document.getElementById('statusLabel').textContent = cfg.label;
                document.querySelectorAll('.status-option').forEach(opt => opt.classList.toggle('bg-slate-50', parseInt(opt.dataset.value) === status));
            }
            function toggleStatusDropdown() {
                dropdownOpen = !dropdownOpen;
                document.getElementById('statusMenu').classList.toggle('hidden', !dropdownOpen);
                document.getElementById('statusChevron').classList.toggle('rotate-180', dropdownOpen);
            }
            function closeStatusDropdown() {
                if (!dropdownOpen) return;
                dropdownOpen = false;
                document.getElementById('statusMenu').classList.add('hidden');
                document.getElementById('statusChevron').classList.remove('rotate-180');
            }
            function selectStatus(newStatus) {
                closeStatusDropdown();
                if (newStatus === currentStatus) return;
                fetch(_ctxPath + '/dashboard/repairs/' + _repairId + '/status', {
                    method: 'POST', headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ status: newStatus })
                }).then(res => {
                    if (res.ok) { currentStatus = newStatus; applyStatusStyle(newStatus); showToast(_msgRepairUpdated); }
                    else showToast(_msgUpdateFailed);
                });
            }

            function toggleBlur(container) {
                const img  = container.querySelector('img');
                const hint = container.querySelector('.reveal-hint');
                const blurred = img.classList.contains('blur-xl');
                img.classList.toggle('blur-xl', !blurred);
                if (hint) hint.classList.toggle('hidden', blurred);
            }

            /* ── Tab switch ── */
            const TAB_PAYMENT  = 'flex-1 py-3.5 text-[10px] font-black uppercase tracking-widest transition-all text-emerald-700 border-b-2 border-emerald-600 bg-emerald-50/40';
            const TAB_DISCOUNT = 'flex-1 py-3.5 text-[10px] font-black uppercase tracking-widest transition-all text-amber-600 border-b-2 border-amber-500 bg-amber-50/40';
            const TAB_TIP      = 'flex-1 py-3.5 text-[10px] font-black uppercase tracking-widest transition-all text-indigo-700 border-b-2 border-indigo-600 bg-indigo-50/40';
            const TAB_INACTIVE = 'flex-1 py-3.5 text-[10px] font-black uppercase tracking-widest transition-all text-slate-400 border-b-2 border-transparent hover:bg-slate-50';

            function switchTab(tab) {
                activeTab = tab;
                document.getElementById('tab-payment').className  = tab === 'payment'  ? TAB_PAYMENT  : TAB_INACTIVE;
                document.getElementById('tab-discount').className = tab === 'discount' ? TAB_DISCOUNT : TAB_INACTIVE;
                document.getElementById('tab-tip').className      = tab === 'tip'      ? TAB_TIP      : TAB_INACTIVE;
                document.getElementById('entry-amount').value = '';
                document.getElementById('entry-note').value = '';
                document.getElementById('entry-amount').focus();
            }

            /* ── Submit ── */
            function submitEntry() {
                const amount = parseFloat(document.getElementById('entry-amount').value);
                const note   = document.getElementById('entry-note').value.trim();
                if (!amount || amount <= 0) { document.getElementById('entry-amount').focus(); return; }

                const btn = document.getElementById('submit-btn');
                btn.disabled = true;

                fetch(_ctxPath + '/dashboard/repairs/payment/' + _repairId + '/add', {
                    method: 'POST', headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ amount, note, isDiscount: activeTab === 'discount', isTip: activeTab === 'tip' })
                })
                .then(r => r.json().then(data => ({ ok: r.ok, data })))
                .then(res => {
                    if (res.ok) {
                        addEntryToDOM(res.data);
                        updateTotals(res.data.amount, res.data.tip);
                        document.getElementById('entry-amount').value = '';
                        document.getElementById('entry-note').value = '';
                        document.getElementById('entry-amount').focus();
                    } else {
                        showToast(res.data.message || 'Error occurred');
                    }
                })
                .catch(() => showToast('Error'))
                .finally(() => { btn.disabled = false; });
            }

            /* ── Remove ── */
            function removeEntry(btn) {
                const row = btn.closest('.payment-entry');
                fetch(_ctxPath + '/dashboard/repairs/payment/' + _repairId + '/remove/' + row.dataset.id, {
                    method: 'POST', headers: { 'Content-Type': 'application/json' }
                }).then(r => { if (r.ok) removeEntryFromDOM(row); else showToast('Error'); })
                  .catch(() => showToast('Error'));
            }

            /* ── DOM helpers ── */
            function addEntryToDOM(dto) {
                const list = document.getElementById('payment-history');
                const empty = list.querySelector('#history-empty');
                if (empty) empty.remove();

                const isDiscount = dto.amount < 0;
                const isTip      = dto.tip;
                const abs        = Math.abs(dto.amount).toFixed(2);
                
                let colorCls = 'text-slate-900';
                let iconBg   = 'bg-emerald-50 text-emerald-600';
                let sign     = '+';
                let icon     = '<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"/></svg>';

                if (isDiscount) {
                    colorCls = 'text-amber-600';
                    iconBg   = 'bg-amber-50 text-amber-600';
                    sign     = '−';
                    icon     = '<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M17 17h.01M7 7l10 10M7 17L17 7"/></svg>';
                } else if (isTip) {
                    colorCls = 'text-indigo-600';
                    iconBg   = 'bg-indigo-50 text-indigo-600';
                    sign     = '★ ';
                    icon     = '<svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M11.049 2.927c.3-.921 1.603-.921 1.902 0l1.519 4.674a1 1 0 00.95.69h4.915c.969 0 1.371 1.24.588 1.81l-3.976 2.888a1 1 0 00-.363 1.118l1.518 4.674c.3.922-.755 1.688-1.538 1.118l-3.976-2.888a1 1 0 00-1.175 0l-3.976 2.888c-.783.57-1.838-.197-1.538-1.118l1.518-4.674a1 1 0 00-.363-1.118l-3.976-2.888c-.784-.57-.382-1.81.588-1.81h4.914a1 1 0 00.951-.69l1.519-4.674z"/></svg>';
                }

                const noteHtml = dto.note ? '<p class="text-xs text-slate-500 font-medium">' + escHtml(dto.note) + '</p>' : '';

                const div = document.createElement('div');
                div.className = 'payment-entry flex items-center justify-between px-6 py-4 border-t border-slate-50';
                div.dataset.id = dto.id;
                div.dataset.tip = isTip;
                div.innerHTML =
                    '<div class="flex items-center gap-3">' +
                        '<div class="w-8 h-8 rounded-xl flex items-center justify-center flex-shrink-0 ' + iconBg + '">' + icon + '</div>' +
                        '<div>' +
                            '<p class="text-sm font-bold ' + colorCls + '">' + sign + abs + ' DH</p>' +
                            noteHtml +
                            '<p class="text-[10px] font-mono text-slate-400">' + (dto.formattedDate || '') + '</p>' +
                        '</div>' +
                    '</div>' +
                    '<button type="button" onclick="removeEntry(this)" class="p-1.5 rounded-lg text-slate-300 hover:text-red-500 hover:bg-red-50 transition-colors">' +
                        '<svg class="w-3.5 h-3.5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M6 18L18 6M6 6l12 12"/></svg>' +
                    '</button>';
                list.appendChild(div);

                const cnt = document.getElementById('history-count');
                cnt.textContent = parseInt(cnt.textContent || '0') + 1;
            }

            function removeEntryFromDOM(row) {
                const amtText    = row.querySelector('.text-sm.font-bold').textContent;
                const absAmount  = parseFloat(amtText.replace(/[^0-9.]/g, ''));
                const isDiscount = row.querySelector('.text-amber-600') !== null;
                const isTip      = row.dataset.tip === 'true';

                if (isDiscount) totalDiscount = Math.max(0, totalDiscount - absAmount);
                else if (!isTip) totalPaid     = Math.max(0, totalPaid - absAmount);
                // Tips don't affect totalPaid or balance in our logic (they are extra)

                balance = totalEstimated - totalDiscount - totalPaid;
                row.remove();
                refreshUI();

                const cnt      = document.getElementById('history-count');
                const newCount = Math.max(0, parseInt(cnt.textContent || '1') - 1);
                cnt.textContent = newCount;

                if (newCount === 0) {
                    const list  = document.getElementById('payment-history');
                    const empty = document.createElement('p');
                    empty.id = 'history-empty';
                    empty.className = 'px-6 py-12 text-center text-sm font-bold text-slate-300';
                    empty.textContent = _msgNoHistory;
                    list.appendChild(empty);
                }
            }

            function updateTotals(amount, isTip) {
                if (amount < 0) totalDiscount += Math.abs(amount);
                else if (!isTip) totalPaid    += amount;
                balance = totalEstimated - totalDiscount - totalPaid;
                refreshUI();
            }

            function refreshUI() {
                const safeBalance = Math.max(0, balance);

                document.getElementById('summary-paid').textContent     = totalPaid.toFixed(2) + ' DH';
                document.getElementById('summary-discount').textContent  = '− ' + totalDiscount.toFixed(2) + ' DH';
                document.getElementById('balance-display').textContent   = safeBalance.toFixed(2) + ' DH';
                document.getElementById('balance-display').className =
                    'text-3xl font-black ' + (balance <= 0 ? 'text-emerald-600' : 'text-red-600');

                const denom = Math.max(1, totalEstimated - totalDiscount);
                const pct   = Math.min(100, (totalPaid / denom) * 100);
                const bar   = document.getElementById('progress-bar');
                bar.style.width = pct + '%';
                bar.classList.toggle('bg-emerald-500', pct >= 100);
                bar.classList.toggle('bg-red-500',     pct < 100);
                document.getElementById('progress-label').textContent = Math.round(pct) + '%';

                const btnInv = document.getElementById('btn-create-invoice');
                if (btnInv) {
                    const ready = balance <= 0;
                    btnInv.disabled = !ready;
                    btnInv.className = 'w-full py-3 rounded-xl text-xs font-black uppercase tracking-widest transition-colors ' +
                        (ready ? 'bg-slate-900 hover:bg-slate-700 text-white cursor-pointer' : 'bg-slate-100 text-slate-400 cursor-not-allowed');
                }

                const balStatus  = document.getElementById('balance-status');
                const balMsg     = document.getElementById('balance-msg');
                const iconOk     = document.getElementById('balance-icon-ok');
                const iconWarn   = document.getElementById('balance-icon-warn');
                if (balance <= 0) {
                    balStatus.className = 'rounded-xl px-4 py-3 mb-4 border flex items-center gap-2 bg-emerald-50 border-emerald-200';
                    balMsg.className    = 'text-xs font-bold text-emerald-700';
                    balMsg.textContent  = '${msgBalanceOk}';
                    iconOk.classList.remove('hidden');
                    iconWarn.classList.add('hidden');
                } else {
                    balStatus.className = 'rounded-xl px-4 py-3 mb-4 border flex items-center gap-2 bg-amber-50 border-amber-200';
                    balMsg.className    = 'text-xs font-bold text-amber-700';
                    balMsg.textContent  = safeBalance.toFixed(2) + ' DH — ${msgBalanceRemaining}';
                    iconOk.classList.add('hidden');
                    iconWarn.classList.remove('hidden');
                }
            }

            /* ── Create invoice ── */
            function createInvoice() {
                const btn = document.getElementById('btn-create-invoice');
                if (btn.disabled) return;
                btn.disabled = true;
                btn.textContent = '…';

                fetch(_ctxPath + '/dashboard/repairs/payment/' + _repairId + '/finalize', {
                    method: 'POST', headers: { 'Content-Type': 'application/json' }
                })
                .then(r => r.ok ? r.json() : Promise.reject())
                .then(data => {
                    document.getElementById('pre-invoice').classList.add('hidden');
                    document.getElementById('post-invoice').classList.remove('hidden');
                    document.getElementById('btn-pdf').href = _ctxPath + data.pdfUrl;
                    showToast('${msgInvoiceCreated}');
                })
                .catch(() => { btn.disabled = false; btn.textContent = '${msgCreateInvoice}'; showToast('Error'); });
            }

            /* ── WhatsApp ── */
            function sendWhatsApp() {
                let phone = _clientPhone.replace(/\D/g, '');
                if (phone.startsWith('0')) phone = '212' + phone.slice(1);
                const msg = 'Bonjour ' + _clientName + ', votre réparation est prête! 🔧\n\nRéférence: ' + _trackingCode + '\nTotal réglé: ' + totalPaid.toFixed(2) + ' DH\n\nMerci pour votre confiance!';
                window.open('https://wa.me/' + phone + '?text=' + encodeURIComponent(msg), '_blank');
            }

            function escHtml(s) {
                return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
            }

            document.addEventListener('DOMContentLoaded', function () {
                applyStatusStyle(currentStatus);
                refreshUI();
                document.addEventListener('click', e => {
                    if (!document.getElementById('statusDropdown').contains(e.target)) closeStatusDropdown();
                });
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
