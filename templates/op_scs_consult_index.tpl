<h2 class="scs">「<{$stu.stu_name|default:''}>」個別輔導紀錄列表</h2>

<div class="alert alert-info">
    <{include file="$xoops_rootpath/modules/scs/templates/sub_year_grade_class_menu.tpl"}>
</div>
<div class="alert alert-success">
    <{include file="$xoops_rootpath/modules/scs/templates/sub_consult_date_menu.tpl"}>
</div>
<{if $all_scs_consult|default:false}>

    <div id="scs_consult_save_msg"></div>

    <table class="table table-striped table-hover bg-white">
        <caption class="visually-hidden">「<{$stu.stu_name|default:''}>」個別輔導紀錄列表</caption>
        <thead>
            <tr class="table-info">
                <!--會談日期-->
                <th scope="col">
                    會談日期
                </th>
                <!--會談時間-->
                <th scope="col">
                    會談時間
                </th>
                <!--來談動機-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_CONSULT_MOTIVATION}>
                </th>
                <!--問題類別-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_CONSULT_KIND}>
                </th>
                <!--主要原因-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_CONSULT_REASON}>
                </th>
                <!--處理方式-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_CONSULT_METHOD}>
                </th>
                <th scope="col">
                    輔導者
                </th>
                <th scope="col">
                    功能
                </th>
            </tr>
        </thead>

        <tbody id="scs_consult_sort">
            <{foreach from=$all_scs_consult item=data}>
                <{assign var="can_view" value='show'|have_consult_power:$stu_id:$data.consult_id}>
                <tr id="tr_<{$data.consult_id|default:''}>">

                        <!--會談日期-->
                        <td>
                            <{$data.consult_cdate|default:''}>
                        </td>
                        <!--會談時間-->
                        <td>
                            <{$data.consult_start|default:''}>~<{$data.consult_end|default:''}>
                        </td>

                        <!--來談動機-->
                        <td>
                            <{$data.consult_motivation|default:''}>
                        </td>

                        <!--問題類別-->
                        <td>
                            <{$data.consult_kind|default:''}>
                        </td>

                        <!--主要原因-->
                        <td>
                            <{if $can_view|default:false}>
                                <a href="<{$xoops_url}>/modules/scs/consult.php?stu_id=<{$data.stu_id|default:''}>&consult_id=<{$data.consult_id|default:''}>">
                                <{if $data.consult_reason|default:''}><{$data.consult_reason|default:''}><{else}><{$smarty.const._MD_SCS_VIEW_CONSULT}><{/if}>
                                </a>
                                <{$data.files|default:''}>
                            <{else}>
                                無權觀看
                            <{/if}>
                        </td>

                        <!--處理方式-->
                        <td>
                            <{$data.consult_method|default:''}>
                        </td>

                        <!--輔導者-->
                        <td>
                            <{if $can_view|default:false}>
                                <a href="consult.php?consult_uid=<{$data.consult_uid|default:''}>"><{$data.consult_uid_name|default:''}></a>
                            <{else}>
                                <{$data.consult_uid_name|default:''}>
                            <{/if}>
                        </td>
                        <td class="text-nowrap">
                        <{if 'destroy'|have_consult_power:$data.stu_id:$data.consult_id}>
                            <button type="button" onclick="scs_consult_destroy_func(<{$data.consult_id|default:''}>);" class="btn btn-sm btn-danger" title="<{$smarty.const._TAD_DEL}>「<{$data.consult_cdate|default:''}>」輔導紀錄" aria-label="<{$smarty.const._TAD_DEL}>「<{$data.consult_cdate|default:''}>」輔導紀錄"><i class="fa fa-trash" aria-hidden="true"></i></button>
                        <{/if}>
                        <{if 'update'|have_consult_power:$data.stu_id:$data.consult_id}>
                            <a href="<{$xoops_url}>/modules/scs/consult.php?op=scs_consult_edit&consult_id=<{$data.consult_id|default:''}>&stu_id=<{$data.stu_id|default:''}>" class="btn btn-sm btn-warning" title="<{$smarty.const._TAD_EDIT}>「<{$data.consult_cdate|default:''}>」輔導紀錄" aria-label="<{$smarty.const._TAD_EDIT}>「<{$data.consult_cdate|default:''}>」輔導紀錄"><i class="fa fa-pencil" aria-hidden="true"></i></a>
                        <{/if}>

                        </td>
                </tr>
            <{/foreach}>
        </tbody>
    </table>
    <{$bar|default:''}>
<{else}>
    <div class="p-5 mb-4 bg-light rounded-3 text-center">
        <{if 'create'|have_consult_power:$stu_id}>
            <a href="<{$xoops_url}>/modules/scs/consult.php?op=scs_consult_create&stu_id=<{$stu_id|default:''}>" class="btn btn-primary">
            <i class="fa fa-plus" aria-hidden="true"></i> 新增輔導紀錄
            </a>
        <{else}>
            <h3><{$smarty.const._TAD_EMPTY}></h3>
        <{/if}>
    </div>
<{/if}>
