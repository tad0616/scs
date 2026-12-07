<h2  class="scs">「<{$consult_name|default:''|escape}>」個別輔導紀錄統計報表</h2>
<div class="alert alert-success">
    <{include file="$xoops_rootpath/modules/scs/templates/sub_consult_date_menu.tpl"}>
</div>
<{if 'statistics'|have_consult_power:'':'':$consult_uid}>
    <a href="pdf_consult_all.php?consult_uid=<{$consult_uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>"><img src="images/pdf.png" alt="" aria-hidden="true">期末報表PDF</a>
    <a href="excel_consult_all.php?consult_uid=<{$consult_uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>"><img src="images/xls.png" alt="" aria-hidden="true">期末報表Excel</a>
    <a href="pdf_consult_month.php?consult_uid=<{$consult_uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>"><img src="images/pdf.png" alt="" aria-hidden="true">月報表PDF</a>
    <a href="excel_consult_month.php?consult_uid=<{$consult_uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>"><img src="images/xls.png" alt="" aria-hidden="true">月報表Excel</a>
    <a href="excel_edu_month.php?consult_uid=<{$consult_uid|default:''}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>"><img src="images/xls.png" alt="" aria-hidden="true">教育部每月輔導統計</a>
<{/if}>
<table class="table table-striped table-hover bg-white">
    <caption class="visually-hidden">「<{$consult_name|default:''|escape}>」個別輔導紀錄統計報表</caption>
    <thead>
        <tr class="table-info">
            <th scope="col">班級</th>
            <th scope="col">座號</th>
            <th scope="col">姓名</th>
            <th scope="col">會談日期</th>
            <th scope="col">星期</th>
            <th scope="col">會談時間</th>
            <th scope="col">來談動機</th>
            <th scope="col">問題類別</th>
            <th scope="col">處理方式</th>
        </tr>
    </thead>

    <tbody id="scs_consult_sort">
        <{foreach from=$data_arr item=data}>
            <tr id="tr_<{$data.consult_id}>">
                <td><{$data.stu_grade}>-<{$data.stu_class}></td>
                <td><{$data.stu_seat_no}></td>
                <{if 'statistics'|have_consult_power:'':'':$data.consult_uid}>
                    <td><a href="consult.php?stu_id=<{$data.stu_id}>&start=<{$smarty.get.start|default:''|escape:'url'}>&end=<{$smarty.get.end|default:''|escape:'url'}>"><{$data.stu_name}></a></td>
                <{else}>
                    <td><{$data.stu_name}></td>
                <{/if}>
                <td><{$data.consult_cdate}></td>
                <td><{$data.consult_week}></td>
                <td><{$data.consult_start}>~<{$data.consult_end}></td>
                <td><{$data.consult_motivation}></td>
                <td><{$data.consult_kind}></td>
                <td><{$data.consult_method}></td>
            </tr>
        <{/foreach}>
    </tbody>
</table>
<{$bar|default:''}>
