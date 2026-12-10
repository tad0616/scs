<table class="line"><caption class="visually-hidden">七、畢業後計畫</caption>
    <tr>
        <th scope="rowgroup" class="c1" rowspan=4><div class="vertical">七、畢業後計畫</div></th>
        <th scope="row" class="c2">升學意願<br>（不升學者免填）</th>
        <td><span class="my_value"><{$student.post_graduation_plan.further_education|default:''}></span></td>
    </tr>
    <tr>
        <th scope="row" class="c2">就業意願<br>（升學者免填）</th>
        <td><span class="my_value"><{$student.post_graduation_plan.employment|default:''}></span></td>
    </tr>
    <tr>
        <th scope="row" class="c2">如未能升學希望參加<br>職業訓練種類及地區</th>
        <td>
            <span class="my_label">職訓種類：</span>
            <span class="my_value"><{$student.post_graduation_plan.training_kind|default:''}></span>
            <span class="my_label">受訓地區：</span>
            <span class="my_value"><{$student.post_graduation_plan.training_zone|default:''}></span>
        </td>
    </tr>
    <tr>
        <th scope="row" class="c2">將來職業意願</th>
        <td>
            <span class="my_label">職業種類：</span>
            <span class="my_value"><{$student.post_graduation_plan.job_kind|default:''}></span>
            <span class="my_label">就業地區：</span>
            <span class="my_value"><{$student.post_graduation_plan.job_zone|default:''}></span>
        </td>
    </tr>
</table>