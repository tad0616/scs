<table class="line"><caption class="visually-hidden">三、學習狀況</caption>
    <tr>
        <th scope="rowgroup" class="c1" rowspan=12><div class="vertical">三、學習狀況</div></th>
    <tr>
        <td class="c2">22.最喜歡的學科</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">22.最喜歡的學科</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>">
                            <{if isset($general.$stage.favorite_subject)}>
                                <{foreach from=$general.$stage.favorite_subject item=favorite_subject}>
                                    <span class="my_value"><{$favorite_subject|default:''}></span>
                                <{/foreach}>
                            <{/if}>
                        </td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">23.最感困難的學科</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">23.最感困難的學科</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>">
                            <{if isset($general.$stage.difficult_subject)}>
                                <{foreach from=$general.$stage.difficult_subject item=difficult_subject}>
                                    <span class="my_value"><{$difficult_subject|default:''}></span>
                                <{/foreach}>
                            <{/if}>
                        </td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">24.特殊專長</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">24.特殊專長</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>">
                            <{if isset($general.$stage.expertise)}>
                                <{foreach from=$general.$stage.expertise item=expertise}>
                                    <span class="my_value"><{$expertise|default:''}></span>
                                <{/foreach}>
                            <{/if}>
                        </td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">25.休閒興趣</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">25.休閒興趣</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>">
                            <{if isset($general.$stage.interest)}>
                                <{foreach from=$general.$stage.interest item=interest}>
                                    <span class="my_value"><{$interest|default:''}></span>
                                <{/foreach}>
                            <{/if}>
                        </td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">26.參加校內社團<br>擔任班級幹部</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">26.參加校內社團擔任班級幹部</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>">
                            <span class="my_label">社團：</span>
                            <span class="my_value"><{$general.$stage.club|default:''}></span>
                            <br>
                            <span class="my_label">幹部：</span>
                            <span class="my_value"><{$general.$stage.cadre|default:''}></span>
                        </td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
</table>