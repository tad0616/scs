<table class="line"><caption class="visually-hidden">學號</caption>
    <tr>
        <th scope="row">學號</th><td colspan=3><span class="my_value"><{$student.stu_no|default:''}></span></td>
    </tr>
    <tr>
        <th scope="row">姓名</th><td><span class="my_value"><{$student.stu_name|default:''}></span></td>
        <th scope="row">性別</th><td><span class="my_value"><{$student.stu_sex|default:''}></span></td>
    </tr>
    <tr>
        <th scope="row">初填日期</th><td colspan=3><span class="my_value"><{$general.1.fill_date|default:''}></span></td>
    </tr>
</table>