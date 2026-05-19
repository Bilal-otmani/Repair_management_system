<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<t:dashboardLayout title="Workshop">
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
                            <select id="globalStatus" class="bg-transparent border-none p-0 text-xs font-black uppercase tracking-widest focus:ring-0 cursor-pointer ${repair.statusGlobal == 1 ? 'text-emerald-600' : (repair.statusGlobal == 2 ? 'text-slate-400' : 'text-red-600')}">
                                <option value="0" ${repair.statusGlobal == 0 ? 'selected' : ''}>Pending</option>
                                <option value="1" ${repair.statusGlobal == 1 ? 'selected' : ''}>Completed</option>
                                <option value="2" ${repair.statusGlobal == 2 ? 'selected' : ''}>Canceled</option>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="flex gap-2">
                    <t:button href="${pageContext.request.contextPath}/dashboard/repairs" variant="outline" cssClass="px-4 py-2 text-xs font-bold uppercase tracking-wider">Repairs List</t:button>
                </div>
            </div>

            <!-- Kanban Board -->
            <div class="grid grid-cols-1 md:grid-cols-4 gap-4">
                <c:set var="statuses" value="${['Pending', 'Repairing', 'Fixed', 'Not Fixed']}" />
                <c:set var="colors" value="${['slate', 'indigo', 'emerald', 'rose']}" />
                
                <c:forEach var="statusName" items="${statuses}" varStatus="loop">
                    <div class="flex flex-col bg-slate-50/50 rounded-2xl border border-slate-200/60 p-3 h-fit min-h-[500px]">
                        <div class="flex items-center justify-between mb-4 px-2">
                            <h3 class="text-xs font-bold text-slate-900 uppercase tracking-widest flex items-center gap-2">
                                <span class="w-2 h-2 rounded-full bg-${colors[loop.index]}-500"></span>
                                ${statusName}
                            </h3>
                            <span class="text-[10px] font-bold text-slate-400 bg-white border border-slate-200 px-2 py-0.5 rounded-lg counter" data-status="${loop.index}">0</span>
                        </div>
                        
                        <div id="col-${loop.index}" class="kanban-column space-y-3 flex-grow pb-10" data-status="${loop.index}">
                            <c:forEach var="device" items="${repair.repairDevices}">
                                <c:if test="${device.status == loop.index}">
                                    <div class="device-card bg-white border border-slate-200 p-4 rounded-xl shadow-sm cursor-grab active:cursor-grabbing hover:border-slate-300 transition-colors select-none" data-id="${device.id}">
                                        <h4 class="text-sm font-bold text-slate-900 uppercase mb-1">${device.deviceName}</h4>
                                        <p class="text-xs text-slate-500 line-clamp-2 mb-3">${device.issue}</p>
                                        <div class="flex items-center justify-between pt-3 border-t border-slate-50">
                                            <span class="text-[10px] font-bold text-slate-400 uppercase">${not empty device.imei ? device.imei : 'NO SN'}</span>
                                            <span class="text-xs font-bold text-slate-900">${device.price} DH</span>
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
            document.addEventListener('DOMContentLoaded', function() {
                const updateCounts = () => {
                    document.querySelectorAll('.kanban-column').forEach(col => {
                        const status = col.dataset.status;
                        const count = col.querySelectorAll('.device-card').length;
                        const counter = document.querySelector('.counter[data-status="' + status + '"]');
                        if (counter) counter.textContent = count;
                    });
                };

                const initSortable = () => {
                    if (typeof Sortable === 'undefined') {
                        setTimeout(initSortable, 100);
                        return;
                    }

                    document.querySelectorAll('.kanban-column').forEach(column => {
                        Sortable.create(column, {
                            group: 'workshop',
                            animation: 150,
                            draggable: '.device-card',
                            ghostClass: 'bg-slate-100',
                            chosenClass: 'opacity-50',
                            forceFallback: true,
                            onEnd: (evt) => {
                                if (evt.from !== evt.to) {
                                    const id = evt.item.getAttribute('data-id');
                                    const status = evt.to.getAttribute('data-status');
                                    updateStatus(id, status);
                                }
                                updateCounts();
                            }
                        });
                    });
                };

                const updateStatus = (id, status) => {
                    fetch('${pageContext.request.contextPath}/dashboard/repairs/devices/' + id + '/status', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({ status: parseInt(status) })
                    }).then(res => {
                        if (res.ok) showToast("System updated.");
                        else showToast("Sync failed.");
                    });
                };

                initSortable();
                updateCounts();

                // Global Status Update
                const globalStatusSelect = document.getElementById('globalStatus');
                globalStatusSelect.addEventListener('change', function() {
                    const newStatus = this.value;
                    fetch('${pageContext.request.contextPath}/dashboard/repairs/' + '${repair.id}' + '/status', {
                        method: 'POST',
                        headers: { 'Content-Type': 'application/json' },
                        body: JSON.stringify({ status: parseInt(newStatus) })
                    }).then(res => {
                        if (res.ok) {
                            showToast("Repair status updated.");
                            // Update color
                            this.classList.remove('text-red-600', 'text-emerald-600', 'text-slate-400');
                            if (newStatus == 1) this.classList.add('text-emerald-600');
                            else if (newStatus == 2) this.classList.add('text-slate-400');
                            else this.classList.add('text-red-600');
                        } else {
                            showToast("Update failed.");
                        }
                    });
                });
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
