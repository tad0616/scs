<script type="text/javascript" src="<{$xoops_url}>/modules/tadtools/My97DatePicker/WdatePicker.js"></script>

<h2 class="scs">編輯「<{$stu.stu_name|default:''}>」個別輔導紀錄</h2>

<div class="alert alert-info">
    <{include file="$xoops_rootpath/modules/scs/templates/sub_year_grade_class_menu.tpl"}>
</div>


<!--套用formValidator驗證機制-->
<form action="<{$smarty.server.PHP_SELF}>" method="post" id="myForm" enctype="multipart/form-data" class="form-horizontal">

    <!--會談日期-->
    <div class="row mb-3 custom-gutter">
        <label for="consult_date" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_CONSULT_DATE}>
        </label>
        <div class="col-md-2">
            <input type="text" name="consult_date" id="consult_date" class="form-control validate[required]" value="<{$DBV.consult_date|default:''}>"  onClick="WdatePicker({dateFmt:'yyyy-MM-dd', startDate:'%y-%M-%d'})" placeholder="<{$smarty.const._MD_SCS_CONSULT_DATE}>">
        </div>

        <!--會談開始時間-->
        <label for="consult_start" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_CONSULT_START}>
        </label>
        <div class="col-md-2">
            <input type="text" name="consult_start" id="consult_start" class="form-control " value="<{$DBV.consult_start|default:''}>"  onClick="WdatePicker({dateFmt:'HH:mm'})" placeholder="<{$smarty.const._MD_SCS_CONSULT_START}>">
        </div>

        <!--會談結束時間-->
        <label for="consult_end" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_CONSULT_END}>
        </label>
        <div class="col-md-2">
            <input type="text" name="consult_end" id="consult_end" class="form-control " value="<{$DBV.consult_end|default:''}>"  onClick="WdatePicker({dateFmt:'HH:mm'})" placeholder="<{$smarty.const._MD_SCS_CONSULT_END}>">
        </div>

    </div>

    <div class="row mb-3 custom-gutter">
        <!--來談動機-->
        <label for="consult_motivation_input" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_CONSULT_MOTIVATION}>
        </label>
        <div class="col-md-2">
            <input list="consult_motivation" name="consult_motivation" id="consult_motivation_input" class="form-control validate[required]" value="<{$DBV.consult_motivation|default:''}>" placeholder="可選亦可直接輸入">
            <datalist id="consult_motivation">
                <{foreach from=$consult_motivation_arr key=k item=title}>
                    <option value="<{$title|default:''}>">
                <{/foreach}>
            </datalist>
        </div>

        <!--問題類別-->
        <label for="consult_kind_input" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_CONSULT_KIND}>
        </label>
        <div class="col-md-2">
            <input list="consult_kind" name="consult_kind" id="consult_kind_input" class="form-control validate[required]" value="<{$DBV.consult_kind|default:''}>" placeholder="可選亦可直接輸入">
            <datalist id="consult_kind">
                <{foreach from=$consult_kind_arr key=k item=title}>
                    <option value="<{$title|default:''}>">
                <{/foreach}>
            </datalist>
        </div>
        <!--處理方式-->
        <label for="consult_method_input" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_CONSULT_METHOD}>
        </label>
        <div class="col-md-2">
            <input list="consult_method" name="consult_method" id="consult_method_input" class="form-control validate[required]" value="<{$DBV.consult_method|default:''}>" placeholder="可選亦可直接輸入">
            <datalist id="consult_method">
                <{foreach from=$consult_method_arr key=k item=title}>
                    <option value="<{$title|default:''}>">
                <{/foreach}>
            </datalist>
        </div>
    </div>

    <div class="alert alert-warning">
        <!--主要原因-->
        <div class="row mb-3 custom-gutter">
            <div class="col-md-12">
                <label for="consult_reason" class="visually-hidden"><{$smarty.const._MD_SCS_CONSULT_REASON}></label>
                <input type="text" name="consult_reason" id="consult_reason" class="form-control " value="<{$DBV.consult_reason|default:''}>" placeholder="<{$smarty.const._MD_SCS_CONSULT_REASON}>">
            </div>
        </div>


        <!--會談紀要-->
        <div class="row mb-3 custom-gutter">
            <div class="col-md-12">
                <label for="consult_note" class="visually-hidden"><{$smarty.const._MD_SCS_CONSULT_NOTE}></label>
                <textarea name="consult_note" rows=10 id="consult_note" class="form-control " placeholder="<{$smarty.const._MD_SCS_CONSULT_NOTE}>"><{$DBV.consult_note|default:''}></textarea>
            </div>
        </div>
    </div>

    <!--上傳-->
    <div class="row mb-3 custom-gutter">
        <div class="col-md-2 col-form-label text-md-end">
            相關檔案
        </div>
        <div class="col-md-10">
            <{$up_consult_id_create|default:''}>
        </div>
    </div>

    <div class="text-center">

        <!--學生編號-->
        <input type='hidden' name="stu_id" value="<{$stu_id|default:''}>">

        <{$token_form|default:''}>

        <input type="hidden" name="op" value="<{$next_op|default:''}>">
        <input type="hidden" name="stu_grade" value="<{$stu_grade|default:''}>">
        <input type="hidden" name="stu_class" value="<{$stu_class|default:''}>">
        <input type="hidden" name="stu_seat_no" value="<{$stu_seat_no|default:''}>">
        <input type="hidden" name="consult_id" value="<{$consult_id|default:''}>">
        <button type="submit" class="btn btn-primary"><{$smarty.const._TAD_SAVE}></button>
    </div>
</form>
