<table class="line"><caption class="visually-hidden">一、本人概況</caption>
    <tr>
        <th scope="rowgroup" class="c1" rowspan=10><div class="vertical">一、本人概況</div></th>
        <td class="c2">1.身份證統一編號</td>
        <td colspan=3>
            <span class="my_value"><{$student.stu_pid|default:''}></span>
            <span class="my_label">身份</span>
            <span class="my_value"><{$student.stu_identity|default:''}></span>
            <span class="my_label">僑居地</span>
            <span class="my_value"><{$student.stu_residence|default:''}></span>
        </td>
    </tr>
    <tr>
        <td class="c2">2.出生</td>
        <td colspan=3>
            <span class="my_label">出生地</span>
            <span class="my_value"><{$student.stu_birth_place|default:''}></span>
            <span class="my_label">生日</span>
            <span class="my_value"><{$student.tw_birthday|default:''}></span>
        </td>
    </tr>
    <tr>
        <td class="c2">3.血型</td>
        <td>
            <span class="my_value"><{$student.stu_blood|default:''}></span>
        </td>
        <td>宗教</td>
        <td>
            <span class="my_value"><{$student.stu_religion|default:''}></span>
        </td>
    </tr>
    <tr>
        <td class="c2" rowspan=2>4.通訊處</td>
        <td>
            <span class="my_label">永久</span>
            <span class="my_value"><{$student.stu_residence_zip|default:''}><{$student.stu_residence_county|default:''}><{$student.stu_residence_city|default:''}><{$student.stu_residence_addr|default:''}></span>
        </td>
        <td rowspan=2>電話</td>
        <td>
            <span class="my_value"><{$student.stu_tel1|default:''}></span>
        </td>
    </tr>
    <tr>
        <td>
            <span class="my_label">現在</span>
            <span class="my_value"><{$student.stu_zip|default:''}><{$student.stu_county|default:''}><{$student.stu_city|default:''}><{$student.stu_addr|default:''}></span>
        </td>
        <td>
            <span class="my_value"><{$student.stu_tel2|default:''}></span>
        </td>
    </tr>
    <tr>
        <td class="c2">5.緊急聯絡人</td>
        <td colspan=3>
            <span class="my_label">姓名</span>
            <span class="my_value"><{$guardian.guardian_name|default:''}></span>
            <span class="my_label">住址</span>
            <span class="my_value"><{$guardian.guardian_addr|default:''}></span>
            <span class="my_label">電話</span>
            <span class="my_value"><{$guardian.guardian_tel|default:''}></span>
        </td>
    </tr>
    <tr>
        <td class="c2">6.學歷及就學</td>
        <td colspan=3>
            民國
            <span class="my_value"><{$student.stu_education.g_time|default:''}></span>
            年畢（肄）業於
            <span class="my_value"><{$student.stu_education.g_school|default:''}></span>
            ，民國
            <span class="my_value"><{$student.stu_education.i_time|default:''}></span>
            年進入本校<br>
            <span class="my_value"><{$student.stu_education.o_time|default:''}></span>
            年自本校畢業，於
            <span class="my_value"><{$student.stu_education.jh_time|default:''}></span>
            年進入
            <span class="my_value"><{$student.stu_education.jh_school|default:''}></span>
            就讀
        </td>
    </tr>
    <tr>
        <td class="c2">7.身高及體重</td>
        <td colspan=3>
            <span class="my_label">身高</span>
            <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                <{$year|default:''}>
                <span class="my_value"><{$general.$stage.stu_height|default:''}></span>
                <span class="my_unit">公分</span>
            <{/foreach}>

            <span class="my_label">體重</span>
            <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                <{$year|default:''}>
                <span class="my_value"><{$general.$stage.stu_weight|default:''}></span>
                <span class="my_unit">公斤</span>
            <{/foreach}>
        </td>
    </tr>
    <tr>
        <td class="c2">8.生理缺陷</td>
        <td >
            <span class="my_label">1.</span>
            <span class="my_value"><{$student.physiological_defect.1|default:''}></span>
            <span class="my_label">2.</span>
            <span class="my_value"><{$student.physiological_defect.2|default:''}></span>
        </td>
        <td>特殊疾病</td>
        <td >
            <span class="my_label">1.</span>
            <span class="my_value"><{$student.special_disease.1|default:''}></span>
            <span class="my_label">2.</span>
            <span class="my_value"><{$student.special_disease.2|default:''}></span>
        </td>
    </tr>
</table>