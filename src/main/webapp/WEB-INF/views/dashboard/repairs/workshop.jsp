<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<spring:message code="repair.status.pending"    var="statusPending" />
<spring:message code="workshop.status.repairing" var="statusRepairing" />
<spring:message code="workshop.status.fixed"     var="statusFixed" />
<spring:message code="workshop.status.notfixed"  var="statusNotFixed" />
<spring:message code="repair.status.completed"   var="statusCompleted" />
<spring:message code="repair.status.canceled"    var="statusCanceled" />
<spring:message code="repair.status.delivered"   var="statusDelivered" />
<spring:message code="workshop.repairs.list"     var="msgRepairsList" />
<spring:message code="workshop.updated"          var="msgUpdated" />
<spring:message code="workshop.sync.failed"      var="msgSyncFailed" />
<spring:message code="workshop.repair.updated"   var="msgRepairUpdated" />
<spring:message code="workshop.update.failed"    var="msgUpdateFailed" />
<spring:message code="device.note.label"         var="noteLabel" />
<spring:message code="device.note.placeholder"   var="notePlaceholder" />
<spring:message code="device.note.empty"         var="noteEmpty" />
<spring:message code="device.note.failed"        var="noteFailed" />

<t:dashboardLayout title="Workshop" activePage="repairs">
    <jsp:body>
        <div class="max-w-full mx-auto space-y-6">

            <!-- Header -->
            <div class="bg-white border border-slate-200 rounded-2xl p-6 shadow-sm flex flex-col md:flex-row justify-between items-center gap-4">
                <div class="flex items-center gap-4">
                    <div class="relative w-12 h-12 rounded-xl overflow-hidden bg-slate-100 flex items-center justify-center text-slate-600 cursor-pointer group" onclick="toggleBlur(this)">
                        <c:choose>
                            <c:when test="${not empty repair.client.profileImage}">
                                <img id="clientPhoto" src="${pageContext.request.contextPath}/uploads/profiles/${repair.client.profileImage}" class="w-full h-full object-cover blur-xl transition-all duration-500" alt="Client">
                            </c:when>
                            <c:otherwise>
                                <img id="clientPhoto" src="https://ui-avatars.com/api/?name=${repair.client.name}&background=0f172a&color=fff&size=64" class="w-full h-full object-cover blur-xl transition-all duration-500" alt="Client">
                            </c:otherwise>
                        </c:choose>
                        <div class="absolute inset-0 flex items-center justify-center bg-black/5 group-hover:bg-transparent transition-all reveal-hint">
                             <svg class="w-4 h-4 text-white drop-shadow-md" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M15 12a3 3 0 11-6 0 3 3 0 016 0z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M2.458 12C3.732 7.943 7.523 5 12 5c4.478 0 8.268 2.943 9.542 7-1.274 4.057-5.064 7-9.542 7-4.477 0-8.268-2.943-9.542-7z"/></svg>
                        </div>
                    </div>
                    <div>
                        <h2 class="text-xl font-bold text-slate-900">${repair.client.name}</h2>
                        <div class="flex items-center gap-3 text-xs font-medium text-slate-500">
                            <span>${repair.client.phoneNumber}</span>
                            <span class="text-slate-300">•</span>
                            <span class="text-red-600 font-bold">${repair.trackingCode}</span>
                            <span class="text-slate-300">•</span>

                            <!-- Custom status dropdown -->
                            <div id="statusDropdown" class="relative" dir="ltr">
                                <button type="button" id="statusBtn" onclick="toggleStatusDropdown()"
                                        class="flex items-center gap-2 text-[11px] font-black uppercase tracking-widest cursor-pointer px-3 py-1 rounded-full border transition-all select-none">
                                    <span id="statusDot" class="w-2 h-2 rounded-full flex-shrink-0"></span>
                                    <span id="statusLabel"></span>
                                    <svg id="statusChevron" class="w-3 h-3 transition-transform duration-200 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M19 9l-7 7-7-7"/>
                                    </svg>
                                </button>
                                <div id="statusMenu" class="hidden absolute top-full mt-2 start-0 bg-white border border-slate-200 rounded-2xl shadow-xl z-20 min-w-[170px] py-1.5 overflow-hidden">
                                    <button onclick="selectStatus(0)" data-value="0" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-slate-50 transition-colors">
                                        <span class="w-2 h-2 rounded-full bg-red-500 flex-shrink-0"></span>${statusPending}
                                    </button>
                                    <button onclick="selectStatus(1)" data-value="1" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-slate-50 transition-colors">
                                        <span class="w-2 h-2 rounded-full bg-emerald-500 flex-shrink-0"></span>${statusCompleted}
                                    </button>
                                    <button onclick="selectStatus(2)" data-value="2" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-slate-50 transition-colors">
                                        <span class="w-2 h-2 rounded-full bg-slate-400 flex-shrink-0"></span>${statusCanceled}
                                    </button>
                                    <div class="mx-4 my-1 border-t border-slate-100"></div>
                                    <button onclick="selectStatus(3)" data-value="3" class="status-option w-full flex items-center gap-3 px-4 py-2.5 text-[11px] font-black uppercase tracking-widest text-start hover:bg-indigo-50 transition-colors">
                                        <span class="w-2 h-2 rounded-full bg-indigo-500 flex-shrink-0"></span>${statusDelivered}
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="flex gap-2">
                    <t:button href="${pageContext.request.contextPath}/dashboard/repairs" variant="outline" cssClass="px-4 py-2 text-xs font-bold uppercase tracking-wider">${msgRepairsList}</t:button>
                </div>
            </div>

            <!-- Kanban Board -->
            <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
                <c:set var="colors"     value="${['slate', 'indigo', 'emerald', 'rose']}" />
                <c:set var="colKeys"    value="${['repair.status.pending','workshop.status.repairing','workshop.status.fixed','workshop.status.notfixed']}" />

                <c:forEach var="colKey" items="${colKeys}" varStatus="loop">
                    <div class="flex flex-col bg-slate-50/50 rounded-2xl border border-slate-200/60 p-3 h-fit min-h-[500px]">
                        <div class="flex items-center justify-between mb-4 px-2">
                            <h3 class="text-xs font-bold text-slate-900 uppercase tracking-widest flex items-center gap-2">
                                <span class="w-2 h-2 rounded-full bg-${colors[loop.index]}-500"></span>
                                <spring:message code="${colKey}" />
                            </h3>
                            <span class="text-[10px] font-bold text-slate-400 bg-white border border-slate-200 px-2 py-0.5 rounded-lg counter" data-status="${loop.index}">0</span>
                        </div>

                        <div id="col-${loop.index}" class="kanban-column space-y-3 flex-grow pb-10" data-status="${loop.index}">
                            <c:forEach var="device" items="${repair.repairDevices}">
                                <c:if test="${device.status == loop.index}">
                                    <div class="device-card bg-white border border-slate-200 rounded-xl shadow-sm hover:border-slate-300 transition-colors overflow-hidden" data-id="${device.id}">

                                        <!-- Drag handle (top section) -->
                                        <div class="card-drag-handle p-4 cursor-grab active:cursor-grabbing select-none">
                                            <div class="flex items-start justify-between gap-2 mb-1">
                                                <h4 class="text-sm font-bold text-slate-900 uppercase leading-tight">${device.deviceName}</h4>
                                                <c:if test="${not empty device.notes}">
                                                    <span class="flex-shrink-0 text-[9px] font-bold text-slate-500 bg-slate-100 px-1.5 py-0.5 rounded-full">${fn:length(device.notes)}</span>
                                                </c:if>
                                            </div>
                                            <p class="text-xs text-slate-500 line-clamp-2 mb-3">${device.issue}</p>
                                            <div class="flex items-center justify-between pt-3 border-t border-slate-50">
                                                <span class="text-[10px] font-bold text-slate-400 uppercase">${not empty device.imei ? device.imei : 'NO SN'}</span>
                                                <span class="text-xs font-bold text-slate-900">${device.price} DH</span>
                                            </div>
                                        </div>

                                        <!-- Notes panel (not draggable) -->
                                        <div class="border-t border-slate-100" data-no-dnd="true">
                                            <button type="button"
                                                    onclick="toggleNotes(this)"
                                                    class="w-full flex items-center justify-between px-4 py-2 text-[10px] font-bold text-slate-400 uppercase tracking-widest hover:bg-slate-50 transition-colors">
                                                <span class="flex items-center gap-1.5">
                                                    ${noteLabel}
                                                    <c:if test="${not empty device.notes}">
                                                        <span class="text-[9px] bg-slate-200 text-slate-600 px-1.5 py-px rounded-full normal-case">${fn:length(device.notes)}</span>
                                                    </c:if>
                                                </span>
                                                <svg class="w-3 h-3 transition-transform duration-200 notes-chevron" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M19 9l-7 7-7-7"/>
                                                </svg>
                                            </button>

                                            <div class="notes-body hidden px-4 pb-4 space-y-3">
                                                <!-- Existing notes list -->
                                                <div class="notes-list space-y-0 max-h-48 overflow-y-auto divide-y divide-slate-50">
                                                    <c:choose>
                                                        <c:when test="${empty device.notes}">
                                                            <p class="empty-msg text-[10px] text-slate-300 font-medium py-2">${noteEmpty}</p>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <c:forEach var="note" items="${device.notes}">
                                                                <div class="note-item py-2.5">
                                                                    <span class="text-[10px] font-mono text-slate-400 block mb-0.5">${note.formattedTime}</span>
                                                                    <span class="text-xs text-slate-700 font-medium leading-relaxed whitespace-pre-wrap">${note.content}</span>
                                                                </div>
                                                            </c:forEach>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                                <!-- Add note input -->
                                                <div class="flex gap-2 pt-1" data-device-id="${device.id}">
                                                    <textarea rows="2"
                                                           class="note-input flex-1 bg-slate-50 border border-slate-200 rounded-xl py-2 px-3 text-xs font-semibold text-slate-900 placeholder:text-slate-300 focus:outline-none focus:border-red-400 transition-all resize-none"
                                                           placeholder="${notePlaceholder}"
                                                           onkeydown="if(event.key==='Enter'&&(event.ctrlKey||event.metaKey)){event.preventDefault();submitNote(this.closest('[data-device-id]'))}"></textarea>
                                                    <button type="button"
                                                            onclick="submitNote(this.closest('[data-device-id]'))"
                                                            class="flex-shrink-0 w-8 h-8 self-end bg-slate-900 hover:bg-slate-700 text-white rounded-xl text-sm font-bold transition-colors flex items-center justify-center">
                                                        +
                                                    </button>
                                                </div>
                                            </div>
                                        </div>

                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>

        <t:toast />

        <!-- WhatsApp Prompt Modal -->
        <div id="whatsappModal" class="hidden fixed inset-0 z-[60] flex items-center justify-center p-4 bg-slate-900/80 backdrop-blur-md">
            <div class="bg-white w-full max-w-md rounded-[2.5rem] shadow-2xl overflow-hidden animate-in zoom-in-95 duration-300">
                <div class="p-10 text-center">
                    <div class="w-20 h-20 rounded-3xl bg-emerald-50 border border-emerald-100 flex items-center justify-center mx-auto mb-6">
                        <svg class="w-10 h-10 text-emerald-600" fill="currentColor" viewBox="0 0 24 24">
                            <path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L0 24l6.335-1.662c1.72.94 3.659 1.437 5.634 1.437h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/>
                        </svg>
                    </div>
                    <h3 class="text-2xl font-black text-slate-900 tracking-tight mb-2">Réparation terminée !</h3>
                    <p class="text-slate-500 text-sm leading-relaxed mb-8">Voulez-vous informer <span class="font-bold text-slate-900">${repair.client.name}</span> via WhatsApp que son appareil est prêt ?</p>
                    
                    <div class="flex flex-col gap-3">
                        <button onclick="sendWhatsApp()" 
                                class="w-full py-4 bg-emerald-600 hover:bg-emerald-700 text-white rounded-2xl font-black uppercase tracking-widest text-xs shadow-lg shadow-emerald-100 transition-all flex items-center justify-center gap-2">
                            <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 24 24"><path d="M17.472 14.382c-.297-.149-1.758-.867-2.03-.967-.273-.099-.471-.148-.67.15-.197.297-.767.966-.94 1.164-.173.199-.347.223-.644.075-.297-.15-1.255-.463-2.39-1.475-.883-.788-1.48-1.761-1.653-2.059-.173-.297-.018-.458.13-.606.134-.133.298-.347.446-.52.149-.174.198-.298.298-.497.099-.198.05-.371-.025-.52-.075-.149-.669-1.612-.916-2.207-.242-.579-.487-.5-.669-.51-.173-.008-.371-.01-.57-.01-.198 0-.52.074-.792.372-.272.297-1.04 1.016-1.04 2.479 0 1.462 1.065 2.875 1.213 3.074.149.198 2.096 3.2 5.077 4.487.709.306 1.262.489 1.694.625.712.227 1.36.195 1.871.118.571-.085 1.758-.719 2.006-1.413.248-.694.248-1.289.173-1.413-.074-.124-.272-.198-.57-.347m-5.421 7.403h-.004a9.87 9.87 0 01-5.031-1.378l-.361-.214-3.741.982.998-3.648-.235-.374a9.86 9.86 0 01-1.51-5.26c.001-5.45 4.436-9.884 9.888-9.884 2.64 0 5.122 1.03 6.988 2.898a9.825 9.825 0 012.893 6.994c-.003 5.45-4.437 9.884-9.885 9.884m8.413-18.297A11.815 11.815 0 0012.05 0C5.495 0 .16 5.335.157 11.892c0 2.096.547 4.142 1.588 5.945L0 24l6.335-1.662c1.72.94 3.659 1.437 5.634 1.437h.005c6.554 0 11.89-5.335 11.893-11.893a11.821 11.821 0 00-3.48-8.413z"/></svg>
                            Notifier le client
                        </button>
                        <button onclick="closeWhatsAppModal()" class="w-full py-4 text-slate-400 hover:text-slate-600 font-bold text-xs uppercase tracking-widest transition-colors">
                            Plus tard
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <script>
            /* ── i18n strings ── */
            const _msgUpdated       = "${msgUpdated}";
            const _msgSyncFailed    = "${msgSyncFailed}";
            const _msgRepairUpdated = "${msgRepairUpdated}";
            const _msgUpdateFailed  = "${msgUpdateFailed}";
            const _noteEmpty        = "${noteEmpty}";
            const _noteFailed       = "${noteFailed}";
            const _ctxPath          = "${pageContext.request.contextPath}";

            /* ── Global status dropdown ── */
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
                btn.classList.remove(
                    'text-red-600','bg-red-50','border-red-200',
                    'text-emerald-700','bg-emerald-50','border-emerald-200',
                    'text-slate-500','bg-slate-100','border-slate-200',
                    'text-indigo-600','bg-indigo-50','border-indigo-200'
                );
                cfg.btn.split(' ').forEach(c => btn.classList.add(c));
                dot.className = 'w-2 h-2 rounded-full flex-shrink-0 ' + cfg.dot;
                document.getElementById('statusLabel').textContent = cfg.label;
                document.querySelectorAll('.status-option').forEach(opt => {
                    opt.classList.toggle('bg-slate-50', parseInt(opt.dataset.value) === status);
                });
            }
            function toggleStatusDropdown() {
                const menu    = document.getElementById('statusMenu');
                const chevron = document.getElementById('statusChevron');
                dropdownOpen  = !dropdownOpen;
                menu.classList.toggle('hidden', !dropdownOpen);
                chevron.classList.toggle('rotate-180', dropdownOpen);
            }
            function closeStatusDropdown() {
                if (!dropdownOpen) return;
                dropdownOpen = false;
                document.getElementById('statusMenu').classList.add('hidden');
                document.getElementById('statusChevron').classList.remove('rotate-180');
            }

            function toggleBlur(container) {
                const img = container.querySelector('img');
                const hint = container.querySelector('.reveal-hint');
                const isBlurred = img.classList.contains('blur-xl');
                
                if (isBlurred) {
                    img.classList.remove('blur-xl');
                    if (hint) hint.classList.add('hidden');
                } else {
                    img.classList.add('blur-xl');
                    if (hint) hint.classList.remove('hidden');
                }
            }

            function selectStatus(newStatus) {
                closeStatusDropdown();
                if (newStatus === currentStatus) return;
                fetch(_ctxPath + '/dashboard/repairs/${repair.id}/status', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ status: newStatus })
                }).then(res => {
                    if (res.ok) { 
                        currentStatus = newStatus; 
                        applyStatusStyle(newStatus); 
                        showToast(_msgRepairUpdated); 
                        if (newStatus === 1) {
                            setTimeout(() => openWhatsAppModal(), 500);
                        }
                    }
                    else showToast(_msgUpdateFailed);
                });
            }

            function openWhatsAppModal() {
                document.getElementById('whatsappModal').classList.remove('hidden');
            }

            function closeWhatsAppModal() {
                document.getElementById('whatsappModal').classList.add('hidden');
            }

            function sendWhatsApp() {
                const phone = "${repair.client.phoneNumber}";
                const code = "${repair.trackingCode}";
                const name = "${repair.client.name}";
                const message = encodeURIComponent("Bonjour " + name + ", votre réparation (" + code.toUpperCase() + ") est maintenant TERMINÉE et prête à être récupérée. Merci de votre confiance !");
                const cleanPhone = phone.replace(/\D/g, '');
                const url = "https://web.whatsapp.com/send?phone=" + cleanPhone + "&text=" + message;
                window.open(url, '_blank');
                closeWhatsAppModal();
            }

            /* ── Notes panel ── */
            function toggleNotes(btn) {
                const body    = btn.nextElementSibling;
                const chevron = btn.querySelector('.notes-chevron');
                const hidden  = body.classList.toggle('hidden');
                chevron.classList.toggle('rotate-180', !hidden);
                if (!hidden) {
                    const input = body.querySelector('.note-input');
                    if (input) setTimeout(() => input.focus(), 50);
                }
            }

            function submitNote(row) {
                const input    = row.querySelector('.note-input');
                const content  = input.value.trim();
                const deviceId = row.dataset.deviceId;
                if (!content) return;

                input.disabled = true;
                fetch(_ctxPath + '/dashboard/repairs/devices/' + deviceId + '/notes', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ content })
                })
                .then(res => res.ok ? res.json() : Promise.reject())
                .then(note => {
                    const list = row.closest('.notes-body').querySelector('.notes-list');

                    /* Remove "empty" message if present */
                    const empty = list.querySelector('.empty-msg');
                    if (empty) empty.remove();

                    /* Append new note */
                    const div  = document.createElement('div');
                    div.className = 'note-item py-2.5';
                    div.innerHTML =
                        '<span class="text-[10px] font-mono text-slate-400 block mb-0.5">' + note.formattedTime + '</span>' +
                        '<span class="text-xs text-slate-700 font-medium leading-relaxed whitespace-pre-wrap">' + escHtml(note.content) + '</span>';
                    list.appendChild(div);
                    list.scrollTop = list.scrollHeight;

                    /* Update note count badges on the card */
                    const card = row.closest('.device-card');
                    updateNoteCount(card);

                    input.value = '';
                    showToast(_msgUpdated);
                })
                .catch(() => showToast(_noteFailed))
                .finally(() => { input.disabled = false; input.focus(); });
            }

            function updateNoteCount(card) {
                const count = card.querySelectorAll('.note-item').length;
                /* Badge in drag handle */
                let handleBadge = card.querySelector('.card-drag-handle .note-badge');
                if (!handleBadge) {
                    handleBadge = document.createElement('span');
                    handleBadge.className = 'note-badge flex-shrink-0 text-[9px] font-bold text-slate-500 bg-slate-100 px-1.5 py-0.5 rounded-full';
                    card.querySelector('.card-drag-handle .flex').appendChild(handleBadge);
                }
                handleBadge.textContent = count;
                /* Badge in toggle button */
                let toggleBadge = card.querySelector('[data-no-dnd] button .note-count-badge');
                if (!toggleBadge) {
                    toggleBadge = document.createElement('span');
                    toggleBadge.className = 'note-count-badge text-[9px] bg-slate-200 text-slate-600 px-1.5 py-px rounded-full normal-case';
                    const labelSpan = card.querySelector('[data-no-dnd] button span');
                    labelSpan.appendChild(toggleBadge);
                }
                toggleBadge.textContent = count;
            }

            function escHtml(str) {
                return str.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
            }

            /* ── Kanban + init ── */
            document.addEventListener('DOMContentLoaded', function () {
                applyStatusStyle(currentStatus);

                document.addEventListener('click', e => {
                    if (!document.getElementById('statusDropdown').contains(e.target)) closeStatusDropdown();
                });

                const updateCounts = () => {
                    document.querySelectorAll('.kanban-column').forEach(col => {
                        const counter = document.querySelector('.counter[data-status="' + col.dataset.status + '"]');
                        if (counter) counter.textContent = col.querySelectorAll('.device-card').length;
                    });
                };

                const initSortable = () => {
                    if (typeof Sortable === 'undefined') { setTimeout(initSortable, 100); return; }
                    document.querySelectorAll('.kanban-column').forEach(column => {
                        Sortable.create(column, {
                            group: 'workshop',
                            animation: 150,
                            draggable: '.device-card',
                            handle: '.card-drag-handle',
                            ghostClass: 'bg-slate-100',
                            chosenClass: 'opacity-50',
                            forceFallback: true,
                            onEnd: (evt) => {
                                if (evt.from !== evt.to) {
                                    fetch(_ctxPath + '/dashboard/repairs/devices/' + evt.item.dataset.id + '/status', {
                                        method: 'POST',
                                        headers: { 'Content-Type': 'application/json' },
                                        body: JSON.stringify({ status: parseInt(evt.to.dataset.status) })
                                    }).then(res => showToast(res.ok ? _msgUpdated : _msgSyncFailed));
                                }
                                updateCounts();
                            }
                        });
                    });
                };

                initSortable();
                updateCounts();
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
