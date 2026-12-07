<h2  class="scs">輔導報表及統計</h2>
<div class="alert alert-success">
    <{include file="$xoops_rootpath/modules/scs/templates/sub_consult_date_menu.tpl"}>
</div>
<table class="table table-striped table-hover bg-white">
    <caption class="visually-hidden">輔導報表及統計列表</caption>
    <thead>
        <tr class="table-info">
            <th scope="col">
                姓名
            </th>
            <th scope="col">
                所有輔導紀錄
            </th>
            <th scope="col">
                個別輔導期末報表
            </th>
            <th scope="col">
                個別輔導月報表
            </th>
            <th scope="col">
                教育部每月輔導統計
            </th>
        </tr>
    </thead>

    <tbody id="scs_consult_sort">
        <{foreach from=$data_arr key=uid item=data}>
            <tr id="tr_<{$data.consult_id|default:$uid}>">
                <td>
                    <{$data.name|default:''|escape}>（<{if $data.kind=='counselor'}>輔導主任<{else}>專任輔導教師<{/if}>）
                </td>

                <td>
                    <{if 'statistics'|have_consult_power:'':'':$uid}>
                        <a href="consult.php?consult_uid=<{$uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>">共 <{$data.num}> 筆輔導紀錄</a>
                    <{else}>
                        共 <{$data.num}> 筆輔導紀錄
                    <{/if}>
                </td>


                <td>
                    <{if 'statistics'|have_consult_power:'':'':$uid}>
                        <a href="pdf_consult_all.php?consult_uid=<{$uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>" title="下載「<{$data.name|default:''|escape}>」個別輔導期末報表 PDF"><img src="images/pdf.png" alt="下載「<{$data.name|default:''|escape}>」個別輔導期末報表 PDF"></a>
                        <a href="excel_consult_all.php?consult_uid=<{$uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>" title="下載「<{$data.name|default:''|escape}>」個別輔導期末報表 Excel"><img src="images/xls.png" alt="下載「<{$data.name|default:''|escape}>」個別輔導期末報表 Excel"></a>
                    <{/if}>
                </td>

                <td>
                    <{if 'statistics'|have_consult_power:'':'':$uid}>
                        <a href="pdf_consult_month.php?consult_uid=<{$uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>" title="下載「<{$data.name|default:''|escape}>」個別輔導月報表 PDF"><img src="images/pdf.png" alt="下載「<{$data.name|default:''|escape}>」個別輔導月報表 PDF"></a>
                        <a href="excel_consult_month.php?consult_uid=<{$uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>" title="下載「<{$data.name|default:''|escape}>」個別輔導月報表 Excel"><img src="images/xls.png" alt="下載「<{$data.name|default:''|escape}>」個別輔導月報表 Excel"></a>
                    <{/if}>
                </td>

                <td>
                    <{if 'statistics'|have_consult_power:'':'':$uid}>
                        <a href="excel_edu_month.php?consult_uid=<{$uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>" title="下載「<{$data.name|default:''|escape}>」教育部每月輔導統計 Excel"><img src="images/xls.png" alt="下載「<{$data.name|default:''|escape}>」教育部每月輔導統計 Excel"></a>
                    <{/if}>
                </td>
            </tr>
        <{/foreach}>
    </tbody>
</table>
<{$bar|default:''}>
