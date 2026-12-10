<h4>其他</h4>
<div class="alert alert-info">
    <{foreach from=$form2_other_arr key=other_title item=other name=form2_other_arr}>
        <{assign var="var_name" value=$other.var_name|default:''}>
        <{assign var="type" value=$other.type|default:''}>
        <div class="row mb-3 custom-gutter">
            <label class="col-md-2 col-form-label">
            <{$other_title|default:''}>
            </label>
            <div class="col-md-10">
                <div class="input-group">
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <span class="input-group-text"><{$year|default:''}>年級</span>
                        <{if $type|default:''=="select"}>
                            <{if $edit_grade.$stage|default:''==''}>
                                <select aria-label="<{$other_title|default:''}> <{$year|default:''}>年級" name="scs_general[<{$var_name|default:''}>][<{$stage|default:''}>]" id="<{$var_name|default:''}><{$stage|default:''}>" class="form-control " size=1>
                                    <option value=""></option>
                                    <{foreach from=$other_arr.$var_name key=k item=opt}>
                                        <option value="<{$opt|default:''}>" <{if $general.$stage.$var_name|default:'' == $opt|default:''}>selected="selected"<{/if}>><{$opt|default:''}></option>
                                    <{/foreach}>
                                </select>
                            <{else}>
                                <input aria-label="<{$other_title|default:''}> <{$year|default:''}>年級" type="text" name="scs_general[<{$var_name|default:''}>][<{$stage|default:''}>]" value="<{$general.$stage.$var_name|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                            <{/if}>
                        <{else}>
                            <{if $edit_grade.$stage|default:''==''}>
                                <input aria-label="<{$other_title|default:''}> <{$year|default:''}>年級" type="text" name="scs_general[money][<{$stage|default:''}>]" id="money<{$stage|default:''}>" class="form-control " value="<{$general.$stage.money|default:''}>" placeholder="<{$year|default:''}>年級">
                            <{else}>
                                <input aria-label="<{$other_title|default:''}> <{$year|default:''}>年級" type="text" name="scs_general[money][<{$stage|default:''}>]" value="<{$general.$stage.money|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                            <{/if}>
                        <{/if}>
                    <{/foreach}>
                </div>
            </div>
        </div>
    <{/foreach}>
