
<h4>學習狀況</h4>
<div class="alert alert-info">
    <div class="row mb-3 custom-gutter">
        <label class="col-md-2 col-form-label">
        最喜歡的學科
        </label>
        <div class="col-md-10">
            <div class="input-group">
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <span class="input-group-text"><{$year|default:''}>年級</span>
                    <{if $edit_grade.$stage|default:''==''}>
                        <select aria-label="最喜歡的學科 <{$year|default:''}>年級" name="scs_general[favorite_subject][<{$stage|default:''}>][]" id="favorite_subject<{$stage|default:''}>" class="form-control " size=1>
                            <option value=""></option>
                            <{foreach from=$favorite_subject_arr key=k item=opt}>
                                <option value="<{$opt|default:''}>" <{if $general.$stage.favorite_subject|default:null|is_array && $opt|in_array:$general.$stage.favorite_subject}>selected="selected"<{/if}>><{$opt|default:''}></option>
                            <{/foreach}>
                        </select>
                    <{else}>
                        <input aria-label="最喜歡的學科 <{$year|default:''}>年級" type="text" name="scs_general[favorite_subject][<{$stage|default:''}>][]" value="<{$general.$stage.favorite_subject_str|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                    <{/if}>
                <{/foreach}>
            </div>
        </div>
    </div>


    <div class="row mb-3 custom-gutter">
        <label class="col-md-2 col-form-label">
        最感困難的學科
        </label>
        <div class="col-md-10">
            <div class="input-group">
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <span class="input-group-text"><{$year|default:''}>年級</span>
                    <{if $edit_grade.$stage|default:''==''}>
                        <select aria-label="最感困難的學科 <{$year|default:''}>年級" name="scs_general[difficult_subject][<{$stage|default:''}>][]" id="difficult_subject<{$stage|default:''}>" class="form-control " size=1>
                            <option value=""></option>
                            <{foreach from=$difficult_subject_arr key=k item=opt}>
                                <option value="<{$opt|default:''}>" <{if $general.$stage.difficult_subject|default:null|is_array && $opt|in_array:$general.$stage.difficult_subject}>selected="selected"<{/if}>><{$opt|default:''}></option>
                            <{/foreach}>
                        </select>
                    <{else}>
                        <input aria-label="最感困難的學科 <{$year|default:''}>年級" type="text" name="scs_general[difficult_subject][<{$stage|default:''}>][]" value="<{$general.$stage.difficult_subject_str|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                    <{/if}>
                <{/foreach}>
            </div>
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label class="col-md-2 col-form-label">
        特殊專長
        </label>
        <div class="col-md-10">
            <div class="input-group">
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <span class="input-group-text"><{$year|default:''}>年級</span>
                    <{if $edit_grade.$stage|default:''==''}>
                        <select aria-label="特殊專長 <{$year|default:''}>年級" name="scs_general[expertise][<{$stage|default:''}>][]" id="expertise<{$stage|default:''}>" class="form-control " size=1>
                            <option value=""></option>
                            <{foreach from=$expertise_arr key=k item=opt}>
                                <option value="<{$opt|default:''}>" <{if $general.$stage.expertise|default:null|is_array && $opt|in_array:$general.$stage.expertise}>selected="selected"<{/if}>><{$opt|default:''}></option>
                            <{/foreach}>
                        </select>
                    <{else}>
                        <input aria-label="特殊專長 <{$year|default:''}>年級" type="text" name="scs_general[expertise][<{$stage|default:''}>][]" value="<{$general.$stage.expertise_str|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                    <{/if}>
                <{/foreach}>
            </div>
        </div>
    </div>


    <div class="row mb-3 custom-gutter">
        <label class="col-md-2 col-form-label">
        休閒興趣
        </label>
        <div class="col-md-10">
            <div class="input-group">
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <span class="input-group-text"><{$year|default:''}>年級</span>
                    <{if $edit_grade.$stage|default:''==''}>
                        <select aria-label="休閒興趣 <{$year|default:''}>年級" name="scs_general[interest][<{$stage|default:''}>][]" id="interest<{$stage|default:''}>" class="form-control " size=1>
                            <option value=""></option>
                            <{foreach from=$interest_arr key=k item=opt}>
                                <option value="<{$opt|default:''}>" <{if $general.$stage.interest|default:null|is_array && $opt|in_array:$general.$stage.interest}>selected="selected"<{/if}>><{$opt|default:''}></option>
                            <{/foreach}>
                        </select>
                    <{else}>
                        <input aria-label="休閒興趣 <{$year|default:''}>年級" type="text" name="scs_general[interest][<{$stage|default:''}>][]" value="<{$general.$stage.interest_str|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                    <{/if}>
                <{/foreach}>
            </div>
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label class="col-md-2 col-form-label">
        參加校內社團
        </label>
        <div class="col-md-10">
            <div class="input-group">
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <span class="input-group-text"><{$year|default:''}>年級</span>
                    <input aria-label="參加校內社團 <{$year|default:''}>年級" type="text" name="scs_general[club][<{$stage|default:''}>]" id="club<{$stage|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.club|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                <{/foreach}>
            </div>
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label class="col-md-2 col-form-label">
        擔任班級幹部
        </label>
        <div class="col-md-10">
            <div class="input-group">
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <span class="input-group-text"><{$year|default:''}>年級</span>
                    <{if $edit_grade.$stage|default:''==''}>
                        <select aria-label="擔任班級幹部 <{$year|default:''}>年級" name="scs_general[cadre][<{$stage|default:''}>][]" id="cadre<{$stage|default:''}>" class="form-control " size=1>
                            <option value=""></option>
                            <{foreach from=$cadre_arr key=k item=opt}>
                                <option value="<{$opt|default:''}>" <{if $general.$stage.cadre|default:null|is_array && $opt|in_array:$general.$stage.cadre}>selected="selected"<{/if}>><{$opt|default:''}></option>
                            <{/foreach}>
                        </select>
                    <{else}>
                        <input aria-label="擔任班級幹部 <{$year|default:''}>年級" type="text" name="scs_general[cadre][<{$stage|default:''}>][]" value="<{$general.$stage.cadre_str|default:''}>" class="form-control <{$edit_grade.$stage|default:''}>" placeholder="" <{$edit_grade.$stage|default:''}>>
                    <{/if}>
                <{/foreach}>
            </div>
        </div>
    </div>
</div>