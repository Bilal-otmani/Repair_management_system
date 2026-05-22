<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>

<spring:message code="${empty repair.id ? 'repair.form.create' : 'repair.form.edit'}" var="formTitle" />
<spring:message code="repair.form.back" var="msgBack" />
<spring:message code="repair.form.subtitle" var="msgSubtitle" />
<spring:message code="repair.form.errors" var="msgErrors" />
<spring:message code="repair.form.client" var="msgClient" />
<spring:message code="repair.form.existing" var="msgExisting" />
<spring:message code="repair.form.new.client" var="msgNewClient" />
<spring:message code="repair.form.select.registered" var="msgSelectRegistered" />
<spring:message code="repair.form.choose.client" var="msgChooseClient" />
<spring:message code="repair.form.fullname" var="msgFullname" />
<spring:message code="repair.form.phone" var="msgPhone" />
<spring:message code="repair.form.address" var="msgAddress" />
<spring:message code="repair.form.devices" var="msgDevices" />
<spring:message code="repair.form.add.device" var="msgAddDevice" />
<spring:message code="repair.form.device.model" var="msgDeviceModel" />
<spring:message code="repair.form.device.imei" var="msgDeviceImei" />
<spring:message code="repair.form.device.desc" var="msgDeviceDesc" />
<spring:message code="repair.form.device.price" var="msgDevicePrice" />
<spring:message code="repair.form.entry" var="msgEntry" />
<spring:message code="repair.form.total" var="msgTotal" />
<spring:message code="repair.form.discard" var="msgDiscard" />
<spring:message code="repair.form.save.btn" var="msgSave" />

<t:dashboardLayout title="${formTitle}" activePage="repairs">
    <jsp:body>
        <div class="max-w-7xl mx-auto px-6 py-6">
            <!-- Header -->
            <div class="mb-10 border-b border-gray-200 pb-8">
                <div class="flex items-center justify-between mb-4">
                    <a href="${pageContext.request.contextPath}/dashboard/repairs" class="text-sm font-medium hover:font-bold transition-colors text-slate-400">
                        &larr; ${msgBack}
                    </a>
                </div>

                <h1 class="text-4xl font-extrabold text-gray-900 tracking-tight">${formTitle}</h1>
                <p class="mt-2 text-base text-gray-500">${msgSubtitle}</p>

                <spring:hasBindErrors name="repair">
                    <div class="mt-6 p-4 bg-red-50 border border-red-100 rounded-xl">
                        <p class="text-xs font-bold text-red-600 uppercase tracking-wider">${msgErrors}</p>
                    </div>
                </spring:hasBindErrors>
            </div>

            <form:form modelAttribute="repair" action="${pageContext.request.contextPath}/dashboard/repairs/${empty repair.id ? 'save' : 'update/' += repair.id}" method="post">
                <div class="space-y-8">

                    <!-- Client Section -->
                    <section class="bg-white border border-gray-200 rounded-2xl shadow-sm overflow-hidden">
                        <div class="p-4 border-b border-gray-100 bg-gray-50/50">
                            <t:sectionHeader title="${msgClient}">
                                <div class="flex bg-gray-200 p-1 rounded-lg">
                                    <button type="button" id="toggleExisting" class="px-5 py-1.5 text-xs font-bold rounded-md transition-all ${empty repair.newClient.name ? 'bg-white shadow-sm text-gray-900' : 'text-gray-500 hover:text-gray-700'}">${msgExisting}</button>
                                    <button type="button" id="toggleNew" class="px-5 py-1.5 text-xs font-bold rounded-md transition-all ${not empty repair.newClient.name ? 'bg-white shadow-sm text-gray-900' : 'text-gray-500 hover:text-gray-700'}">${msgNewClient}</button>
                                </div>
                            </t:sectionHeader>
                        </div>

                        <div class="p-8">
                            <!-- Existing Client -->
                            <div id="existingClientSection" class="${not empty repair.newClient.name ? 'hidden' : ''}">
                                <div class="space-y-2">
                                    <label class="block text-xs font-bold text-gray-700 uppercase tracking-wide">${msgSelectRegistered}</label>
                                    <form:select path="clientId" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                        <form:option value="" label="${msgChooseClient}"/>
                                        <form:options items="${clients}" itemValue="id" itemLabel="name"/>
                                    </form:select>
                                    <form:errors path="clientId" class="text-xs text-red-600 mt-1" />
                                </div>
                            </div>

                            <!-- New Client Form -->
                            <div id="newClientSection" class="${empty repair.newClient.name ? 'hidden' : ''} space-y-6 animate-in fade-in duration-300">
                                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                    <t:formField path="newClient.name" label="${msgFullname}" placeholder="e.g. John Doe" />
                                    <t:formField path="newClient.phoneNumber" label="${msgPhone}" placeholder="+212 6..." />
                                </div>
                                <t:formField path="newClient.address" label="${msgAddress}" placeholder="Physical location details" />
                            </div>
                        </div>
                    </section>

                    <!-- Assignment Section -->
                    <section class="bg-white border border-gray-200 rounded-2xl shadow-sm overflow-hidden">
                        <div class="p-4 border-b border-gray-100 bg-gray-50/50">
                            <t:sectionHeader title="Affectation">
                                <span class="text-xs font-bold text-slate-400 uppercase tracking-widest">Magasin et réparateur</span>
                            </t:sectionHeader>
                        </div>

                        <div class="p-8 grid grid-cols-1 md:grid-cols-2 gap-6">
                            <div class="space-y-2">
                                <label class="block text-xs font-bold text-gray-700 uppercase tracking-wide">Magasin</label>
                                <form:select path="storeId" id="storeSelect" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                    <form:option value="" label="Choisir un magasin"/>
                                    <c:forEach var="store" items="${stores}">
                                        <form:option value="${store.id}">${store.name} (${store.city})</form:option>
                                    </c:forEach>
                                </form:select>
                            </div>

                            <div class="space-y-2">
                                <label class="block text-xs font-bold text-gray-700 uppercase tracking-wide">Réparateur</label>
                                <form:select path="repairerId" id="repairerSelect" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                    <form:option value="" label="Choisir un réparateur"/>
                                    <c:forEach var="repairer" items="${repairers}">
                                        <c:set var="repairerStoreIds" value=","/>
                                        <c:forEach var="store" items="${repairer.stores}">
                                            <c:set var="repairerStoreIds" value="${repairerStoreIds}${store.id},"/>
                                        </c:forEach>
                                        <form:option value="${repairer.id}" data-store-ids="${repairerStoreIds}">
                                            ${repairer.firstName} ${repairer.lastName}
                                        </form:option>
                                    </c:forEach>
                                </form:select>
                                <p class="text-xs text-gray-500 mt-1">La liste change selon le magasin choisi.</p>
                            </div>
                        </div>
                    </section>

                    <!-- Hardware Section -->
                    <section class="bg-white border border-gray-200 rounded-2xl shadow-sm overflow-hidden">
                        <div class="p-4 border-b border-gray-100 bg-gray-50/50">
                            <t:sectionHeader title="${msgDevices}">
                                <t:button id="addDeviceBtn" variant="dark" cssClass="px-5 py-2 text-xs font-bold uppercase tracking-widest">+ ${msgAddDevice}</t:button>
                            </t:sectionHeader>
                        </div>

                        <div id="devicesContainer" class="p-8 space-y-12">
                            <c:forEach var="device" items="${repair.repairDevices}" varStatus="status">
                                <div class="device-row group relative ${not status.first ? 'pt-10 border-t border-gray-100' : ''}">
                                    <div class="space-y-6">
                                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                            <div class="space-y-1.5">
                                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${msgDeviceModel}</label>
                                                <input name="repairDevices[${status.index}].deviceName" value="${device.deviceName}" placeholder="e.g. iPhone 13" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                                <form:errors path="repairDevices[${status.index}].deviceName" class="text-[10px] font-bold text-red-600 uppercase mt-1" />
                                            </div>
                                            <div class="space-y-1.5">
                                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${msgDeviceImei}</label>
                                                <input name="repairDevices[${status.index}].imei" value="${device.imei}" placeholder="ID Number" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                                <form:errors path="repairDevices[${status.index}].imei" class="text-[10px] font-bold text-red-600 uppercase mt-1" />
                                            </div>
                                        </div>

                                        <div class="space-y-1.5">
                                            <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${msgDeviceDesc}</label>
                                            <input name="repairDevices[${status.index}].issue" value="${device.issue}" placeholder="Describe symptoms, visible damage, etc." class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                            <form:errors path="repairDevices[${status.index}].issue" class="text-[10px] font-bold text-red-600 uppercase mt-1" />
                                        </div>

                                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 items-end">
                                            <div class="space-y-1.5 device-price">
                                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${msgDevicePrice}</label>
                                                <input type="number" step="0.01" name="repairDevices[${status.index}].price" value="${device.price}" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                                <form:errors path="repairDevices[${status.index}].price" class="text-[10px] font-bold text-red-600 uppercase mt-1" />
                                            </div>
                                            <input type="hidden" name="repairDevices[${status.index}].status" value="${device.status}" />
                                        </div>
                                    </div>

                                    <c:if test="${not status.first}">
                                        <button type="button" class="remove-device-btn absolute top-[4px] end-[-8px] w-6 h-6 flex items-center justify-center bg-white border border-gray-200 rounded-full shadow-sm text-gray-400 hover:text-red-500 hover:border-red-200 transition-all opacity-0 group-hover:opacity-100 z-10">
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
                                        </button>
                                    </c:if>
                                </div>
                            </c:forEach>
                        </div>
                    </section>

                    <!-- Finalization -->
                    <section class="p-6 bg-gray-50 border border-gray-200 rounded-2xl">
                        <div class="flex flex-col md:flex-row md:items-center md:justify-between gap-8">
                            <div class="flex-1">
                                <form:hidden path="statusGlobal" />
                                <div class="flex items-center space-x-3 rtl:space-x-reverse text-gray-500">
                                    <span class="text-xs font-bold uppercase tracking-widest">${msgEntry}</span>
                                </div>
                            </div>

                            <div class="flex flex-col md:flex-row md:items-center gap-8">
                                <div class="text-start md:text-end">
                                    <span class="text-[10px] font-bold text-gray-400 uppercase tracking-widest block mb-1">${msgTotal}</span>
                                    <span id="totalPriceDisplay" class="text-3xl font-black text-gray-900">0.00 DH</span>
                                </div>
                                <div class="flex items-center space-x-4 rtl:space-x-reverse">
                                    <a href="${pageContext.request.contextPath}/dashboard/repairs" class="text-sm font-bold text-gray-400 hover:text-gray-600 transition-colors px-4">
                                        ${msgDiscard}
                                    </a>
                                    <t:button type="submit" cssClass="px-10 py-4 text-sm font-black uppercase tracking-widest bg-blue-600 hover:bg-blue-700 text-white shadow-md">
                                        ${msgSave}
                                    </t:button>
                                </div>
                            </div>
                        </div>
                    </section>
                </div>
            </form:form>
        </div>

        <script>
            const _labelModel = "${msgDeviceModel}";
            const _labelImei  = "${msgDeviceImei}";
            const _labelDesc  = "${msgDeviceDesc}";
            const _labelPrice = "${msgDevicePrice}";
            const _labelAdd   = "+ ${msgAddDevice}";

            document.addEventListener('DOMContentLoaded', function() {
                const container          = document.getElementById('devicesContainer');
                const addBtn             = document.getElementById('addDeviceBtn');
                const totalPriceDisplay  = document.getElementById('totalPriceDisplay');
                const existingBtn        = document.getElementById('toggleExisting');
                const newBtn             = document.getElementById('toggleNew');
                const existingSection    = document.getElementById('existingClientSection');
                const newSection         = document.getElementById('newClientSection');
                const clientIdSelect     = document.querySelector('select[name="clientId"]');
                const newClientInputs    = document.querySelectorAll('#newClientSection input');
                const storeSelect        = document.getElementById('storeSelect');
                const repairerSelect     = document.getElementById('repairerSelect');

                function calculateTotal() {
                    let total = 0;
                    document.querySelectorAll('.device-price input').forEach(input => {
                        const val = parseFloat(input.value);
                        if (!isNaN(val)) total += val;
                    });
                    totalPriceDisplay.textContent = total.toFixed(2) + ' DH';
                }

                function switchClientMode(isNew) {
                    if (isNew) {
                        newSection.classList.remove('hidden');
                        existingSection.classList.add('hidden');
                        newBtn.classList.add('bg-white', 'shadow-sm', 'text-gray-900');
                        newBtn.classList.remove('text-gray-500');
                        existingBtn.classList.remove('bg-white', 'shadow-sm', 'text-gray-900');
                        existingBtn.classList.add('text-gray-500');
                        clientIdSelect.value = "";
                    } else {
                        newSection.classList.add('hidden');
                        existingSection.classList.remove('hidden');
                        existingBtn.classList.add('bg-white', 'shadow-sm', 'text-gray-900');
                        existingBtn.classList.remove('text-gray-500');
                        newBtn.classList.remove('bg-white', 'shadow-sm', 'text-gray-900');
                        newBtn.classList.add('text-gray-500');
                        newClientInputs.forEach(i => i.value = "");
                    }
                }

                existingBtn.addEventListener('click', () => switchClientMode(false));
                newBtn.addEventListener('click',      () => switchClientMode(true));

                function filterRepairersByStore() {
                    if (!storeSelect || !repairerSelect) return;
                    const selectedStore = storeSelect.value;
                    Array.from(repairerSelect.options).forEach(option => {
                        if (!option.value) {
                            option.hidden = false;
                            return;
                        }
                        const storeIds = option.dataset.storeIds || '';
                        const visible = selectedStore && storeIds.includes(',' + selectedStore + ',');
                        option.hidden = !visible;
                        if (!visible && option.selected) option.selected = false;
                    });
                }

                if (storeSelect && repairerSelect) {
                    storeSelect.addEventListener('change', filterRepairersByStore);
                    filterRepairersByStore();
                }

                container.addEventListener('input', function(e) {
                    if (e.target.closest('.device-price')) calculateTotal();
                });

                function updateIndices() {
                    container.querySelectorAll('.device-row').forEach((row, index) => {
                        row.querySelectorAll('input, select').forEach(input => {
                            const name = input.getAttribute('name');
                            if (name) input.setAttribute('name', name.replace(/\[\d+\]/, '[' + index + ']'));
                        });
                    });
                }

                addBtn.addEventListener('click', function() {
                    const index      = container.querySelectorAll('.device-row').length;
                    const extraStyles = index > 0 ? 'pt-10 border-t border-gray-100 ' : '';
                    const removeBtn  = index > 0 ? `
                        <button type="button" class="remove-device-btn absolute top-[4px] end-[-8px] w-6 h-6 flex items-center justify-center bg-white border border-gray-200 rounded-full shadow-sm text-gray-400 hover:text-red-500 hover:border-red-200 transition-all opacity-0 group-hover:opacity-100 z-10">
                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12"></path></svg>
                        </button>` : '';

                    const newRow = document.createElement('div');
                    newRow.className = 'device-row group relative ' + extraStyles + 'animate-in fade-in slide-in-from-bottom-2 duration-300';
                    newRow.innerHTML = `
                        <div class="space-y-6">
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                <div class="space-y-1.5">
                                    <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${_labelModel}</label>
                                    <input name="repairDevices[` + index + `].deviceName" placeholder="e.g. iPhone 13" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                </div>
                                <div class="space-y-1.5">
                                    <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${_labelImei}</label>
                                    <input name="repairDevices[` + index + `].imei" placeholder="ID Number" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                </div>
                            </div>
                            <div class="space-y-1.5">
                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${_labelDesc}</label>
                                <input name="repairDevices[` + index + `].issue" placeholder="Describe symptoms..." class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                            </div>
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 items-end">
                                <div class="space-y-1.5 device-price">
                                    <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase">${_labelPrice}</label>
                                    <input type="number" step="0.01" name="repairDevices[` + index + `].price" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                </div>
                                <input type="hidden" name="repairDevices[` + index + `].status" value="0" />
                            </div>
                        </div>
                        ` + removeBtn;

                    container.appendChild(newRow);
                    calculateTotal();
                });

                container.addEventListener('click', function(e) {
                    const btn = e.target.closest('.remove-device-btn');
                    if (btn) {
                        btn.closest('.device-row').remove();
                        updateIndices();
                        calculateTotal();
                    }
                });

                if (container.querySelectorAll('.device-row').length === 0) {
                    addBtn.click();
                } else {
                    calculateTotal();
                }
            });
        </script>
    </jsp:body>
</t:dashboardLayout>
