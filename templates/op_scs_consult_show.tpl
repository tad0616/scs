<h2 class="scs"><{$consult_date|default:''}> <{$stu.stu_name|default:''}>：<{$consult_reason|default:''}></h2>

<div class="alert alert-info">
    <{include file="$xoops_rootpath/modules/scs/templates/sub_year_grade_class_menu.tpl"}>
</div>

<div style="padding:20px 5px;font-size:1.1em;line-height:1.5;">
    <{$consult_note|default:''}>
</div>


<div class="alert alert-success">
    <span data-bs-toggle="tooltip" title="<{$smarty.const._MD_SCS_CONSULT_DATE}>"><{$consult_date|default:''}></span>
    <span data-bs-toggle="tooltip" title="<{$smarty.const._MD_SCS_CONSULT_TIME}>"><{$consult_start|default:''}>~<{$consult_end|default:''}></span>
    /
    <span data-bs-toggle="tooltip" title="<{$smarty.const._MD_SCS_CONSULT_UID_NAME}>"><{$consult_uid_name|default:''}></span>
    /
    <span data-bs-toggle="tooltip" title="<{$smarty.const._MD_SCS_CONSULT_MOTIVATION}>"><{$consult_motivation|default:''}></span>
    /
    <span data-bs-toggle="tooltip" title="<{$smarty.const._MD_SCS_CONSULT_KIND}>"><{$consult_kind|default:''}></span>
    /
    <span data-bs-toggle="tooltip" title="<{$smarty.const._MD_SCS_CONSULT_METHOD}>"><{$consult_method|default:''}></span>
</div>


<!-- All Files -->
<{$show_consult_id_files|default:''}>

<div class="text-end">
    <{if 'destroy'|have_consult_power:$stu_id:$consult_id}>
        <button type="button" onclick="scs_consult_destroy_func(<{$consult_id|default:''}>);" class="btn btn-danger"><i class="fa fa-trash" aria-hidden="true"></i> <{$smarty.const._TAD_DEL}></button>
    <{/if}>
    <{if 'create'|have_consult_power:$stu_id}>
        <a href="<{$xoops_url}>/modules/scs/consult.php?op=scs_consult_create&stu_id=<{$stu_id|default:''}>" class="btn btn-primary"><i class="fa fa-plus" aria-hidden="true"></i> 新增輔導紀錄</a>
    <{/if}>
    <{if 'update'|have_consult_power:$stu_id:$consult_id}>
        <a href="<{$xoops_url}>/modules/scs/consult.php?op=scs_consult_edit&consult_id=<{$consult_id|default:''}>&stu_id=<{$stu_id|default:''}>" class="btn btn-warning"><i class="fa fa-pencil" aria-hidden="true"></i> <{$smarty.const._TAD_EDIT}></a>
    <{/if}>
</div>
