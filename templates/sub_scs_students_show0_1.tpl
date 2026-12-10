<table class="line"><caption class="visually-hidden">班級</caption>
    <tr>
        <th scope="col">班級</th><th scope="col">座號</th><th scope="col">班級</th><th scope="col">座號</th><th scope="col">導師姓名</th>
    </tr>
    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
        <tr>
            <td class="c"><span class="my_value"><{$general.$stage.stu_grade|default:''}>-<{$general.$stage.stu_class|default:''}></span></td>
            <td class="c"><span class="my_value"><{$general.$stage.stu_seat_no|default:''}></span></td>
            <td class="c"><span class="my_value"><{$general.$stage.stu_grade|default:''}>-<{$general.$stage.stu_class|default:''}></span></td>
            <td class="c"><span class="my_value"><{$general.$stage.stu_seat_no|default:''}></span></td>
            <td class="c"><span class="my_value"><{$general.$stage.class_tea|default:''}></span></td>
        </tr>
    <{/foreach}>
</table>