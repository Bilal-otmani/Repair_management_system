<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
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
<spring:message code="repair.form.assignment" var="msgAssignment" />
<spring:message code="repair.form.assigned.repairer" var="msgAssignedRepairer" />
<spring:message code="repair.form.repairer" var="msgRepairer" />
<spring:message code="repair.form.select.repairer" var="msgSelectRepairer" />
<spring:message code="repair.form.store.filter.hint" var="msgStoreFilterHint" />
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

            <form:form modelAttribute="repair" action="${pageContext.request.contextPath}/dashboard/repairs/${empty repair.id ? 'save' : 'update/' += repair.id}" method="post" enctype="multipart/form-data">
                <div class="space-y-8">

                    <!-- Client Section -->
                    <section class="bg-white border border-gray-200 rounded-2xl shadow-sm">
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
                                <div class="space-y-4">
                                    <div class="space-y-2 relative" id="clientSearchContainer">
                                        <label class="block text-xs font-bold text-gray-700 uppercase tracking-wide">${msgSelectRegistered}</label>
                                        
                                        <!-- Custom Searchable Select -->
                                        <div class="relative group">
                                            <div class="absolute inset-y-0 start-0 ps-4 flex items-center pointer-events-none">
                                                <svg class="w-4 h-4 text-slate-400 group-focus-within:text-red-500 transition-colors" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                                                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M21 21l-6-6m2-5a7 7 0 11-14 0 7 7 0 0114 0z"></path>
                                                </svg>
                                            </div>
                                            <input type="text" id="clientSearchDisplay" placeholder="${msgChooseClient}" autocomplete="off"
                                                   class="w-full ps-10 pe-10 py-3 bg-white border border-slate-200 rounded-2xl focus:ring-4 focus:ring-red-50 focus:border-red-500 transition-all text-sm outline-none placeholder:text-slate-300 cursor-pointer">
                                            <div class="absolute inset-y-0 end-0 pe-4 flex items-center pointer-events-none">
                                                <svg class="w-4 h-4 text-slate-300" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M19 9l-7 7-7-7"/></svg>
                                            </div>
                                            
                                            <!-- Results List -->
                                            <div id="clientResultsList" class="hidden absolute top-full start-0 mt-2 w-full bg-white border border-slate-200 rounded-2xl shadow-2xl overflow-hidden z-50 max-h-64 overflow-y-auto animate-in fade-in zoom-in-95 duration-200">
                                                <div class="p-2 space-y-1" id="clientOptionsContainer">
                                                    <c:forEach var="client" items="${clients}">
                                                        <div class="client-option flex items-center justify-between px-4 py-3 rounded-xl hover:bg-red-50 hover:text-red-600 transition-all cursor-pointer" 
                                                             data-id="${client.id}" 
                                                             data-name="${client.name}" 
                                                             data-phone="${client.phoneNumber}"
                                                             data-search="${client.name.toLowerCase()} ${client.phoneNumber}">
                                                            <div class="flex items-center gap-3">
                                                                <div class="w-8 h-8 rounded-lg overflow-hidden border border-slate-100 bg-slate-50 flex items-center justify-center shrink-0">
                                                                    <c:choose>
                                                                        <c:when test="${not empty client.profileImage}">
                                                                            <img src="${pageContext.request.contextPath}/uploads/profiles/${client.profileImage}" class="w-full h-full object-cover" alt="Profile">
                                                                        </c:when>
                                                                        <c:otherwise>
                                                                            <img src="https://ui-avatars.com/api/?name=${client.name}&background=f1f5f9&color=cbd5e1&size=64" class="w-full h-full object-cover" alt="Profile">
                                                                        </c:otherwise>
                                                                    </c:choose>
                                                                </div>
                                                                <div class="flex flex-col">
                                                                    <span class="text-xs font-black uppercase tracking-wide">${client.name}</span>
                                                                    <span class="text-[9px] font-medium opacity-60">${client.phoneNumber}</span>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </c:forEach>
                                                    <div id="noClientResults" class="hidden px-4 py-8 text-center">
                                                        <p class="text-xs font-bold text-slate-300 uppercase tracking-widest"><spring:message code="repair.form.no.client" /></p>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        
                                        <form:hidden path="clientId" id="clientIdHidden" />
                                    </div>
                                    <form:errors path="clientId" class="text-xs text-red-600 mt-1" />
                                </div>
                            </div>

                            <!-- New Client Form -->
                            <div id="newClientSection" class="${empty repair.newClient.name ? 'hidden' : ''} space-y-8 animate-in fade-in duration-300">
                                <!-- Client Profile Image -->
                                <div class="flex flex-col items-center md:items-start md:flex-row md:gap-8 bg-slate-50 p-6 rounded-3xl border border-slate-100">
                                    <div class="relative group mb-4 md:mb-0">
                                        <div class="w-24 h-24 rounded-2xl overflow-hidden border-4 border-white shadow-lg bg-white flex items-center justify-center">
                                            <img id="clientProfilePreview" src="https://ui-avatars.com/api/?name=New+Client&background=f1f5f9&color=cbd5e1&size=128" class="w-full h-full object-cover" alt="Client Profile">
                                        </div>
                                        <label for="clientProfileImageFile" class="absolute bottom-[-8px] right-[-8px] w-8 h-8 bg-red-600 text-white rounded-xl flex items-center justify-center shadow-lg cursor-pointer hover:bg-red-700 transition-all">
                                            <svg class="w-4 h-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M3 9a2 2 0 012-2h.93a2 2 0 001.664-.89l.812-1.22A2 2 0 0110.07 4h3.86a2 2 0 011.664.89l.812 1.22A2 2 0 0018.07 7H19a2 2 0 012 2v9a2 2 0 01-2 2H5a2 2 0 01-2-2V9z"/><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2.5" d="M15 13a3 3 0 11-6 0 3 3 0 016 0z"/></svg>
                                            <input type="file" id="clientProfileImageFile" name="newClient.profileImageFile" class="hidden" accept="image/*" onchange="previewImageClient(this)">
                                        </label>
                                    </div>
                                    <div class="text-center md:text-start pt-2">
                                        <p class="text-[11px] font-black text-slate-900 uppercase tracking-widest mb-1">Photo du client</p>
                                        <p class="text-[10px] text-slate-400 font-bold leading-relaxed">Téléchargez une photo pour identifier le client rapidement.</p>
                                    </div>
                                </div>

                                <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
                                    <t:formField path="newClient.name" label="${msgFullname}" placeholder="e.g. John Doe" />
                                    <t:formField path="newClient.phoneNumber" label="${msgPhone}" placeholder="+212 6..." />
                                </div>
                                <t:formField path="newClient.address" label="${msgAddress}" placeholder="Physical location details" />
                            </div>
                        </div>
                    </section>

                    <!-- Assignment Section -->
                    <form:hidden path="storeId" id="storeSelect" />
                    <sec:authorize access="hasRole('OWNER')">
                        <section class="bg-white border border-gray-200 rounded-2xl shadow-sm">
                            <div class="p-4 border-b border-gray-100 bg-gray-50/50">
                                <t:sectionHeader title="${msgAssignment}">
                                    <span class="text-xs font-bold text-slate-400 uppercase tracking-widest">${msgAssignedRepairer}</span>
                                </t:sectionHeader>
                            </div>

                            <div class="p-8">
                                <div class="max-w-md space-y-2">
                                    <label class="block text-xs font-bold text-gray-700 uppercase tracking-wide">${msgRepairer}</label>
                                    <form:select path="repairerId" id="repairerSelect" class="w-full px-4 py-2.5 bg-slate-50 border border-slate-200 rounded-xl focus:ring-2 focus:ring-red-500 focus:border-red-500 transition-all text-sm outline-none appearance-none cursor-pointer">
                                        <form:option value="" label="${msgSelectRepairer}"/>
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
                                    <p class="text-xs text-gray-500 mt-1">${msgStoreFilterHint}</p>
                                </div>
                            </div>
                        </section>
                    </sec:authorize>
                    <sec:authorize access="!hasRole('OWNER')">
                        <form:hidden path="repairerId" />
                    </sec:authorize>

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
                                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDeviceModel}</label>
                                                <input name="repairDevices[${status.index}].deviceName" value="${device.deviceName}" placeholder="e.g. iPhone 13" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                                <form:errors path="repairDevices[${status.index}].deviceName" class="text-[10px] font-bold text-red-600 uppercase mt-1" />
                                            </div>
                                            <div class="space-y-1.5">
                                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDeviceImei}</label>
                                                <input name="repairDevices[${status.index}].imei" value="${device.imei}" placeholder="ID Number" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                                <form:errors path="repairDevices[${status.index}].imei" class="text-[10px] font-bold text-red-600 uppercase mt-1" />
                                            </div>
                                        </div>

                                        <div class="space-y-1.5">
                                            <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDeviceDesc}</label>
                                            <input name="repairDevices[${status.index}].issue" value="${device.issue}" placeholder="Describe symptoms, visible damage, etc." class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                            <form:errors path="repairDevices[${status.index}].issue" class="text-[10px] font-bold text-red-600 uppercase mt-1" />
                                        </div>

                                        <div class="grid grid-cols-1 md:grid-cols-2 gap-6 items-end">
                                            <div class="space-y-1.5 device-price">
                                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDevicePrice}</label>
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
                const clientIdHidden     = document.getElementById('clientIdHidden');
                const clientSearchDisplay = document.getElementById('clientSearchDisplay');
                const clientResultsList  = document.getElementById('clientResultsList');
                const clientOptions      = document.querySelectorAll('.client-option');
                const newClientInputs    = document.querySelectorAll('#newClientSection input');
                const storeSelect        = document.getElementById('storeSelect');
                const repairerSelect     = document.getElementById('repairerSelect');

                // Searchable Dropdown Logic
                function openDropdown() {
                    clientResultsList.classList.remove('hidden');
                }

                function closeDropdown() {
                    clientResultsList.classList.add('hidden');
                }

                if (clientSearchDisplay) {
                    clientSearchDisplay.addEventListener('focus', openDropdown);
                    
                    clientSearchDisplay.addEventListener('input', function() {
                        const query = this.value.toLowerCase().trim();
                        let count = 0;
                        clientOptions.forEach(option => {
                            const searchData = option.dataset.search || '';
                            const visible = searchData.includes(query);
                            option.classList.toggle('hidden', !visible);
                            if (visible) count++;
                        });
                        
                        const noResults = document.getElementById('noClientResults');
                        if (noResults) noResults.classList.toggle('hidden', count > 0);
                        
                        openDropdown();
                    });

                    document.addEventListener('click', function(e) {
                        if (!e.target.closest('#clientSearchContainer')) {
                            closeDropdown();
                        }
                    });

                    clientOptions.forEach(option => {
                        option.addEventListener('click', function() {
                            const id = this.dataset.id;
                            const name = this.dataset.name;
                            const phone = this.dataset.phone;
                            
                            clientIdHidden.value = id;
                            clientSearchDisplay.value = name + " (" + phone + ")";
                            closeDropdown();
                        });
                    });
                    
                    if (clientIdHidden && clientIdHidden.value) {
                        const selected = Array.from(clientOptions).find(opt => opt.dataset.id === clientIdHidden.value);
                        if (selected) {
                            clientSearchDisplay.value = selected.dataset.name + " (" + selected.dataset.phone + ")";
                        }
                    }
                }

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
                        clientIdHidden.value = "";
                        clientSearchDisplay.value = "";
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
                                    <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDeviceModel}</label>
                                    <input name="repairDevices[` + index + `].deviceName" placeholder="e.g. iPhone 13" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                </div>
                                <div class="space-y-1.5">
                                    <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDeviceImei}</label>
                                    <input name="repairDevices[` + index + `].imei" placeholder="ID Number" class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                                </div>
                            </div>
                            <div class="space-y-1.5">
                                <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDeviceDesc}</label>
                                <input name="repairDevices[` + index + `].issue" placeholder="Describe symptoms..." class="w-full bg-slate-50 border border-slate-200 rounded-2xl py-3 px-6 text-sm font-semibold text-slate-900 focus:outline-none focus:border-red-500 transition-all placeholder:text-slate-300" />
                            </div>
                            <div class="grid grid-cols-1 md:grid-cols-2 gap-6 items-end">
                                <div class="space-y-1.5 device-price">
                                    <label class="block font-bold text-xs text-slate-500 tracking-wide uppercase mb-1.5">${msgDevicePrice}</label>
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

            function previewImageClient(input) {
                if (input.files && input.files[0]) {
                    var reader = new FileReader();
                    reader.onload = function(e) {
                        document.getElementById('clientProfilePreview').src = e.target.result;
                    }
                    reader.readAsDataURL(input.files[0]);
                }
            }
        </script>
    </jsp:body>
</t:dashboardLayout>
