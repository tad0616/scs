
<h4>我目前遇到最大的困難是</h4>
<div class="alert alert-danger">
    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
        <div class="row mb-3 custom-gutter">
            <label for="stu_difficult<{$stage|default:''}>" class="col-md-1 col-form-label text-md-end control-label">
                <{$year|default:''}>年級
            </label>
            <div class="col-md-11">
                <input type="text" name="scs_general[stu_difficult][<{$stage|default:''}>]" id="stu_difficult<{$stage|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.stu_difficult|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
            </div>
        </div>
    <{/foreach}>
</div>

<h4>我目前最需要協助的是</h4>
<div class="alert alert-warning">
    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
    <div class="row mb-3 custom-gutter">
        <label for="stu_need_help<{$stage|default:''}>" class="col-md-1 col-form-label text-md-end control-label">
            <{$year|default:''}>年級
        </label>
        <div class="col-md-11">
            <input type="text" name="scs_general[stu_need_help][<{$stage|default:''}>]" id="stu_need_help<{$stage|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.stu_need_help|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
        </div>
    </div>
    <{/foreach}>
</div>
