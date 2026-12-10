<table class="line"><caption class="visually-hidden">五、自我認識</caption>
    <tr>
        <th scope="row" class="c1"><div class="vertical">五、自我認識</div></th>
        <td class="z" colspan=3>
            <table><caption class="visually-hidden">五、自我認識</caption>
                <tr>
                    <th scope="col" class="c3">年級</th>
                    <th scope="col">我的個性（如：溫和、急躁）</th>
                    <th scope="col">我的優點</th>
                    <th scope="col">我需要改進的地方</th>
                    <th scope="col">填寫日期</th>
                </tr>
                <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                    <tr>
                        <th scope="row" class="c3"><{$year|default:''}>年級</th>
                        <td><span class="my_value"><{$general.$stage.stu_personality|default:''}></span></td>
                        <td><span class="my_value"><{$general.$stage.stu_advantage|default:''}></span></td>
                        <td><span class="my_value"><{$general.$stage.stu_improve|default:''}></span></td>
                        <td><span class="my_value"><{$general.$stage.fill_date|default:''}></span></td>
                    </tr>
                <{/foreach}>
            </table>
        </td>
    </tr>
</table>