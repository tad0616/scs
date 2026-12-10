
<h4>我的個性（如：溫和、急躁）</h4>
<div class="alert alert-info">
    <div class="input-group">
        <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
            <span class="input-group-text"><{$year|default:''}>年級</span>
            <input aria-label="我的個性（如：溫和、急躁） <{$year|default:''}>年級" type="text" name="scs_general[stu_personality][<{$stage|default:''}>]" id="stu_personality<{$stage|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.stu_personality|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
        <{/foreach}>
    </div>
</div>

<h4>我的優點</h4>
<div class="alert alert-info">
    <div class="input-group">
        <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
            <span class="input-group-text"><{$year|default:''}>年級</span>
            <input aria-label="我的優點 <{$year|default:''}>年級" type="text" name="scs_general[stu_advantage][<{$stage|default:''}>]" id="stu_advantage<{$stage|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.stu_advantage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
        <{/foreach}>
    </div>
</div>

<h4>我需要改進的地方</h4>
<div class="alert alert-info">
    <div class="input-group">
        <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
            <span class="input-group-text"><{$year|default:''}>年級</span>
            <input aria-label="我需要改進的地方 <{$year|default:''}>年級" type="text" name="scs_general[stu_improve][<{$stage|default:''}>]" id="stu_improve<{$stage|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.stu_improve|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
        <{/foreach}>
    </div>
</div>

<h4>填寫日期</h4>
<div class="alert alert-info">
    <div class="input-group">
        <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
            <span class="input-group-text"><{$year|default:''}>年級</span>
            <input aria-label="填寫日期 <{$year|default:''}>年級" type="text" name="scs_general[fill_date][<{$stage|default:''}>]" id="fill_date<{$stage|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.fill_date|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
        <{/foreach}>
    </div>
</div>