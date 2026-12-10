<table class="line"><caption class="visually-hidden">六、生活感想</caption>
    <tr>
        <th scope="row" class="c1"><div class="vertical">六、生活感想</div></th>
        <td class="z" colspan=3>
            <table><caption class="visually-hidden">六、生活感想</caption>
                <tr>
                    <th scope="col" class="c3">年級</th>
                    <th scope="col">我目前遇到最大的困難是</th>
                    <th scope="col">我目前最需要協助的是</th>
                </tr>
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <tr>
                        <th scope="row" class="c3"><{$year|default:''}>年級</th>
                        <td><span class="my_value"><{$general.$stage.stu_difficult|default:''}></span></td>
                        <td><span class="my_value"><{$general.$stage.stu_need_help|default:''}></span></td>
                    </tr>
                <{/foreach}>
            </table>
        </td>
    </tr>
</table>