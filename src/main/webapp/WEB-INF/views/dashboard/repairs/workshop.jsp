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
                    <div class="w-12 h-12 bg-slate-100 rounded-xl flex items-center justify-center text-slate-600">
                        <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M16 7a4 4 0 11-8 0 4 4 0 018 0zM12 14a7 7 0 00-7 7h14a7 7 0 00-7-7z"></path></svg>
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
            function selectStatus(newStatus) {
                closeStatusDropdown();
                if (newStatus === currentStatus) return;
                fetch(_ctxPath + '/dashboard/repairs/${repair.id}/status', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json' },
                    body: JSON.stringify({ status: newStatus })
                }).then(res => {
                    if (res.ok) { currentStatus = newStatus; applyStatusStyle(newStatus); showToast(_msgRepairUpdated); }
                    else showToast(_msgUpdateFailed);
                });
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
