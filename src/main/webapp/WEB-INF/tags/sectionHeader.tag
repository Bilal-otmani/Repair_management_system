<%@tag description="Section Header" pageEncoding="utf-8"%>
<%@attribute name="title" required="true"%>
<%@attribute name="color" required="false"%>
<div class="flex justify-between items-center">
    <h3 class="text-xs font-bold text-slate-400 uppercase tracking-widest flex items-center">
        ${title}
    </h3>
    <jsp:doBody />
</div>
