<!-- 一、本人概況 -->
<h4>1.身份證統一編號</h4>
<div class="alert alert-success">
    <div class="row mb-3 custom-gutter">
        <!--身份證號-->
        <label for="stu_pid" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_PID}>
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_pid]" id="stu_pid" class="form-control <{$readonly|default:''}>" value="<{$student.stu_pid|default:''}>" placeholder="<{$smarty.const._MD_SCS_STU_PID}>" <{$readonly|default:''}>>
        </div>

        <!--身份註記-->
        <label for="scs_students_stu_identity" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_IDENTITY}>
        </label>
        <div class="col-md-2">
            <input id="scs_students_stu_identity" list="stu_identity" name="scs_students[stu_identity]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_identity|default:''}>" placeholder="可選亦可直接輸入" <{$readonly|default:''}>>
            <datalist id="stu_identity">
                <{foreach from=$stu_identity_arr key=k item=title}>
                    <option value="<{$title|default:''}>">
                <{/foreach}>
            </datalist>
        </div>
        <!--僑居地-->
        <label for="stu_residence" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_RESIDENCE}>
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_residence]" id="stu_residence" class="form-control " value="<{$student.stu_residence|default:''}>" placeholder="<{$smarty.const._MD_SCS_STU_RESIDENCE}>">
        </div>
    </div>
</div>


<h4>2.出生</h4>
<div class="alert alert-info">
    <div class="row mb-3 custom-gutter">
        <!--出生地-->
        <label for="scs_students_stu_birth_place" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_BIRTH_PLACE}>
        </label>
        <div class="col-md-4">
            <input id="scs_students_stu_birth_place" list="stu_birth_place" name="scs_students[stu_birth_place]" class="form-control" value="<{$student.stu_birth_place|default:''}>" placeholder="可選亦可直接輸入">
            <datalist id="stu_birth_place">
                <{foreach from=$stu_birth_place_arr key=k item=title}>
                    <option value="<{$title|default:''}>">
                <{/foreach}>
            </datalist>
        </div>
        <!--生日 date-->
        <label for="stu_birthday" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_BIRTHDAY}>
        </label>
        <div class="col-md-4">
            <input type="text" name="scs_students[stu_birthday]" id="stu_birthday" class="form-control <{$readonly|default:''}>" value="<{$student.stu_birthday|default:''}>"  onClick="WdatePicker({dateFmt:'yyyy-MM-dd', startDate:'%y-%M-%d'})" placeholder="<{$smarty.const._MD_SCS_STU_BIRTHDAY}>" <{$readonly|default:''}>>
        </div>
    </div>
</div>

<h4>3.血型</h4>
<div class="alert alert-success">
    <div class="row mb-3 custom-gutter">
        <!--血型-->
        <label for="stu_blood" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_BLOOD}>
        </label>
        <div class="col-md-4">
            <select name="scs_students[stu_blood]" id="stu_blood" class="form-control " size=1>
                <option value=""></option>
                <{foreach from=$stu_blood_arr key=k item=blood}>
                    <option value="<{$blood|default:''}>" <{if $student.stu_blood|default:'' == $blood|default:''}>selected="selected"<{/if}>><{$blood|default:''}></option>
                <{/foreach}>
            </select>
        </div>

        <!--宗教-->
        <label for="scs_students_stu_religion" class="col-md-2 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_RELIGION}>
        </label>
        <div class="col-md-4">
            <input id="scs_students_stu_religion" list="stu_religion" name="scs_students[stu_religion]" class="form-control" value="<{$student.stu_religion|default:''}>" placeholder="可選亦可直接輸入">
            <datalist id="stu_religion">
                <{foreach from=$stu_religion_arr key=k item=title}>
                    <option value="<{$title|default:''}>">
                <{/foreach}>
            </datalist>
        </div>
    </div>
</div>

<h4>4.通訊處</h4>
<div class="alert alert-info">
    <{if $readonly|default:false}>
        <div class="row mb-3 custom-gutter">
            <!--戶籍地址-->
            <label for="scs_students_stu_residence_zip" class="col-md-1 col-form-label text-md-end control-label">
                永久
            </label>
            <div class="col-md-11">
                <input id="scs_students_stu_residence_zip" aria-label="<{$smarty.const._MD_SCS_STU_RESIDENCE_ZIP}>" type="text" name="scs_students[stu_residence_zip]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_residence_zip|default:''}>" <{$readonly|default:''}>>
                <input aria-label="<{$smarty.const._MD_SCS_STU_RESIDENCE_COUNTY}>" type="text" name="scs_students[stu_residence_county]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_residence_county|default:''}>" <{$readonly|default:''}>>
                <input aria-label="<{$smarty.const._MD_SCS_STU_RESIDENCE_CITY}>" type="text" name="scs_students[stu_residence_city]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_residence_city|default:''}>" <{$readonly|default:''}>>
                <input aria-label="<{$smarty.const._MD_SCS_STU_RESIDENCE_ADDR}>" type="text" name="scs_students[stu_residence_addr]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_residence_addr|default:''}>" <{$readonly|default:''}>>
            </div>
        </div>
    <{else}>
        <div class="row mb-3 custom-gutter" id="twzipcode1">
            <!--戶籍地址-->
            <label for="stu_residence_addr" class="col-md-1 col-form-label text-md-end control-label">
                永久
            </label>
            <div data-role="zipcode"
                data-name="scs_students[stu_residence_zip]"
                data-value="<{$student.stu_residence_zip|default:''}>"
                data-style="form-control"
                class="col-md-2">
            </div>
            <div data-role="county"
                data-name="scs_students[stu_residence_county]"
                data-value="<{$student.stu_residence_county|default:''}>"
                data-style="form-control"
                class="col-md-2">
            </div>
            <div data-role="district"
                data-name="scs_students[stu_residence_city]"
                data-value="<{$student.stu_residence_city|default:''}>"
                data-style="form-control"
                class="col-md-2">
            </div>
            <div class="col-md-5">
                <input type="text" name="scs_students[stu_residence_addr]" id="stu_residence_addr" aria-label="<{$smarty.const._MD_SCS_STU_RESIDENCE_ADDR}>" class="form-control" value="<{$student.stu_residence_addr|default:''}>" placeholder="<{$smarty.const._MD_SCS_STU_RESIDENCE_ADDR}>">
            </div>
        </div>
    <{/if}>
    <{if $readonly|default:false}>
        <div class="row mb-3 custom-gutter">
            <!--通訊地址-->
            <label for="scs_students_stu_zip" class="col-md-1 col-form-label text-md-end control-label">
                現在
            </label>
            <div class="col-md-11">
                <input id="scs_students_stu_zip" aria-label="<{$smarty.const._MD_SCS_STU_ZIP}>" type="text" name="scs_students[stu_zip]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_zip|default:''}>" <{$readonly|default:''}>>
                <input aria-label="<{$smarty.const._MD_SCS_STU_COUNTY}>" type="text" name="scs_students[stu_county]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_county|default:''}>" <{$readonly|default:''}>>
                <input aria-label="<{$smarty.const._MD_SCS_STU_CITY}>" type="text" name="scs_students[stu_city]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_city|default:''}>" <{$readonly|default:''}>>
                <input aria-label="<{$smarty.const._MD_SCS_STU_ADDR}>" type="text" name="scs_students[stu_addr]" class="form-control <{$readonly|default:''}>" value="<{$student.stu_addr|default:''}>" <{$readonly|default:''}>>
            </div>
        </div>
    <{else}>
        <div class="row mb-3 custom-gutter" id="twzipcode2">
            <!--通訊地址-->
            <label for="stu_addr" class="col-md-1 col-form-label text-md-end control-label">
                現在
            </label>
            <div data-role="zipcode"
                data-name="scs_students[stu_zip]"
                data-value="<{$student.stu_zip|default:''}>"
                data-style="form-control"
                class="col-md-2">
            </div>
            <div data-role="county"
                data-name="scs_students[stu_county]"
                data-value="<{$student.stu_county|default:''}>"
                data-style="form-control"
                class="col-md-2">
            </div>
            <div data-role="district"
                data-name="scs_students[stu_city]"
                data-value="<{$student.stu_city|default:''}>"
                data-style="form-control"
                class="col-md-2">
            </div>
            <div class="col-md-5">
                <input type="text" name="scs_students[stu_addr]" id="stu_addr" aria-label="<{$smarty.const._MD_SCS_STU_ADDR}>" class="form-control" value="<{$student.stu_addr|default:''}>" placeholder="<{$smarty.const._MD_SCS_STU_ADDR}>">
            </div>
        </div>
    <{/if}>

    <div class="row mb-3 custom-gutter">
        <!--電話1-->
        <label for="stu_tel1" class="col-md-1 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_TEL1}>
        </label>
        <div class="col-md-5">
            <input type="text" name="scs_students[stu_tel1]" id="stu_tel1" class="form-control " value="<{$student.stu_tel1|default:''}>" placeholder="<{$smarty.const._MD_SCS_STU_TEL1}>">
        </div>
        <!--電話2-->
        <label for="stu_tel2" class="col-md-1 col-form-label text-md-end control-label">
            <{$smarty.const._MD_SCS_STU_TEL2}>
        </label>
        <div class="col-md-5">
            <input type="text" name="scs_students[stu_tel2]" id="stu_tel2" class="form-control " value="<{$student.stu_tel2|default:''}>" placeholder="<{$smarty.const._MD_SCS_STU_TEL2}>">
        </div>
    </div>
</div>

<h4>5.緊急聯絡人</h4>
<div class="alert alert-success">
    <!--緊急聯絡人-->
    <div class="row mb-3 custom-gutter">
        <label for="emergency_contact_name" class="col-md-1 col-form-label text-md-end control-label">
            姓名
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[emergency_contact][name]" id="emergency_contact_name" class="form-control" value="<{$student.emergency_contact.name|default:''}>" placeholder="緊急聯絡人姓名">
        </div>
        <label for="emergency_contact_tel" class="col-md-1 col-form-label text-md-end control-label">
            電話
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[emergency_contact][tel]" id="emergency_contact_tel" class="form-control" value="<{$student.emergency_contact.tel|default:''}>" placeholder="緊急聯絡人電話">
        </div>
        <label for="emergency_contact_addr" class="col-md-1 col-form-label text-md-end control-label">
            住址
        </label>
        <div class="col-md-5">
            <input type="text" name="scs_students[emergency_contact][addr]" id="emergency_contact_addr" class="form-control" value="<{$student.emergency_contact.addr|default:''}>" placeholder="緊急聯絡人住址">
        </div>
    </div>
</div>

<h4>6.學歷及就學</h4>
<div class="alert alert-info">
    <!--學歷及就學（國小）-->
    <div class="row mb-3 custom-gutter">
        <label for="stu_education_g_time" class="col-md-2 col-form-label text-md-end control-label">
            國小畢業民國年
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_education][g_time]" id="stu_education_g_time" class="form-control" value="<{$student.stu_education.g_time|default:''}>" placeholder="國小畢業年度">
        </div>
        <label for="stu_education_g_school" class="col-md-2 col-form-label text-md-end control-label">
            國小畢業學校
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_education][g_school]" id="stu_education_g_school" class="form-control" value="<{$student.stu_education.g_school|default:''}>" placeholder="畢業學校">
        </div>
        <label for="stu_education_i_time" class="col-md-2 col-form-label text-md-end control-label">
            進入本校民國年
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_education][i_time]" id="stu_education_i_time" class="form-control" value="<{$student.stu_education.i_time|default:''}>" placeholder="進入本校年度">
        </div>

    </div>
    <div class="row mb-3 custom-gutter">
        <label for="stu_education_o_time" class="col-md-2 col-form-label text-md-end control-label">
            本校畢業民國年
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_education][o_time]" id="stu_education_o_time" class="form-control" value="<{$student.stu_education.o_time|default:''}>" placeholder="本校畢業年">
        </div>
        <label for="stu_education_jh_school" class="col-md-2 col-form-label text-md-end control-label">
            畢業後就讀學校
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_education][jh_school]" id="stu_education_jh_school" class="form-control" value="<{$student.stu_education.jh_school|default:''}>" placeholder="進入高中職校">
        </div>
        <label for="stu_education_jh_time" class="col-md-2 col-form-label text-md-end control-label">
            就讀民國年
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_education][jh_time]" id="stu_education_jh_time" class="form-control" value="<{$student.stu_education.jh_time|default:''}>" placeholder="進入高中職年度">
        </div>
    </div>
</div>

<h4>7.身高及體重</h4>
<div class="alert alert-warning">
    <!--身高-->
    <div class="input-group">
        <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
            <span class="input-group-text"><{$year|default:''}>年級<{$smarty.const._MD_SCS_STU_HEIGHT}></span>
            <input aria-label="<{$smarty.const._MD_SCS_STU_HEIGHT}> <{$year|default:''}>年級" type="number" name="scs_general[stu_height][<{$stage|default:''}>]" id="stu_height<{$stage|default:''}>" class="form-control validate[custom[number]] <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.stu_height|default:''}>" placeholder="幾公分" <{$edit_grade.$stage|default:''}>>
        <{/foreach}>
    </div>
    <!--體重-->
    <div class="input-group" style="margin-top: 0.6rem;">
        <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
            <span class="input-group-text"><{$year|default:''}>年級<{$smarty.const._MD_SCS_STU_WEIGHT}></span>
            <input aria-label="<{$smarty.const._MD_SCS_STU_WEIGHT}> <{$year|default:''}>年級" type="number" name="scs_general[stu_weight][<{$stage|default:''}>]" id="stu_weight<{$stage|default:''}>" class="form-control validate[custom[number]] <{$edit_grade.$stage|default:''}>" value="<{$general.$stage.stu_weight|default:''}>" placeholder="幾公斤" <{$edit_grade.$stage|default:''}>>
        <{/foreach}>
    </div>
</div>

<h4>8.生理缺陷</h4>
<div class="alert alert-danger">
    <div class="row mb-3 custom-gutter">
        <!--生理缺陷-->
        <label for="physiological_defect_1" class="col-md-2 col-form-label text-md-end control-label">
            生理缺陷
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[physiological_defect][1]" id="physiological_defect_1" aria-label="<{$smarty.const._MD_SCS_PHYSIOLOGICAL_DEFECT}>1" class="form-control" value="<{$student.physiological_defect.1|default:''}>" placeholder="生理缺陷1">
        </div>
        <div class="col-md-2">
            <input aria-label="<{$smarty.const._MD_SCS_PHYSIOLOGICAL_DEFECT}>2" type="text" name="scs_students[physiological_defect][2]" id="physiological_defect_2" class="form-control" value="<{$student.physiological_defect.2|default:''}>" placeholder="生理缺陷2">
        </div>

        <!--特殊疾病-->
        <label for="special_disease_1" class="col-md-2 col-form-label text-md-end control-label">
            曾患特殊疾病
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[special_disease][1]" id="special_disease_1" aria-label="<{$smarty.const._MD_SCS_SPECIAL_DISEASE}>1" class="form-control" value="<{$student.special_disease.1|default:''}>" placeholder="特殊疾病1">
        </div>
        <div class="col-md-2">
            <input aria-label="<{$smarty.const._MD_SCS_SPECIAL_DISEASE}>2" type="text" name="scs_students[special_disease][2]" id="special_disease_2" class="form-control" value="<{$student.special_disease.2|default:''}>" placeholder="特殊疾病2">
        </div>
    </div>
</div>