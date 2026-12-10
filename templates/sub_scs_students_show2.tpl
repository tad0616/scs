<table class="line"><caption class="visually-hidden">二、家長狀況</caption>
    <tr>
        <th scope="rowgroup" class="c1" rowspan=12><div class="vertical">二、家長狀況</div></th>
        <td class="c2">10.直系血親</td>
        <td colspan=3>
            <span class="my_label">父</span>
            <span class="my_value"><{$parents.f.parent_name|default:''}></span>
            [<span class="my_value2"><{$parents.f.parent_survive|default:''}></span>]
            <span class="my_value"><{$parents.f.parent_year|default:''}></span>
            <span class="my_unit">年生</span>

            <!-- <span class="my_label">祖父</span>
            <span class="my_value"><{$parents.f.parent_gf_name|default:''}></span>
            [<span class="my_value2"><{$parents.f.parent_gf_survive|default:''}></span>] -->
            <br>
            <span class="my_label">母</span>
            <span class="my_value"><{$parents.m.parent_name|default:''}></span>
            [<span class="my_value2"><{$parents.m.parent_survive|default:''}></span>]
            <span class="my_value"><{$parents.m.parent_year|default:''}></span>
            <span class="my_unit">年生</span>

            <!-- <span class="my_label">祖母</span>
            <span class="my_value"><{$parents.m.parent_gm_name|default:''}></span>
            [<span class="my_value2"><{$parents.m.parent_gm_survive|default:''}></span>] -->
        </td>
    </tr>
    <tr>
        <td class="c2">11.父母教育程度</td>
        <td class="z" colspan=3>
            <table class="no"><caption class="visually-hidden">11.父母教育程度</caption>
                <tr>
                    <th scope="row" class="s">父</th>
                    <td><span class="my_value"><{$parents.f.parent_edu|default:''}></span></td>
                    <th scope="row" class="s">母</th>
                    <td><span class="my_value"><{$parents.m.parent_edu|default:''}></span></td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">12.家長</td>
        <td class="z" colspan=3>
            <table><caption class="visually-hidden">12.家長</caption>
            <tr>
                <th scope="col">稱謂</th>
                <th scope="col">姓名</th>
                <th scope="col">職業</th>
                <th scope="col">工作機構與職稱</th>
                <th scope="col">公司電話</th>
                <th scope="col">手機</th>
            </tr>
            <tr>
                <td>父</td>
                <td><span class="my_value"><{$parents.f.parent_name|default:''}></span></td>
                <td><span class="my_value"><{$parents.f.parent_job|default:''}></span></td>
                <td><span class="my_value"><{$parents.f.parent_company|default:''}><{$parents.f.parent_title|default:''}></span></td>
                <td><span class="my_value"><{$parents.f.parent_company_tel|default:''}></span></td>
                <td><span class="my_value"><{$parents.f.parent_phone|default:''}></span></td>
            </tr>
            <tr>
                <td>母</td>
                <td><span class="my_value"><{$parents.m.parent_name|default:''}></span></td>
                <td><span class="my_value"><{$parents.m.parent_job|default:''}></span></td>
                <td><span class="my_value"><{$parents.m.parent_company|default:''}><{$parents.m.parent_title|default:''}></span></td>
                <td><span class="my_value"><{$parents.m.parent_company_tel|default:''}></span></td>
                <td><span class="my_value"><{$parents.m.parent_phone|default:''}></span></td>
            </tr>
            </table>

            <table class="no"><caption class="visually-hidden">12.家長</caption>
                <tr>
                    <th scope="row" class="s" nowrap>父電郵</th>
                    <td><span class="my_value"><{$parents.f.parent_email|default:''}></span></td>
                    <th scope="row" class="s" nowrap>母電郵</th>
                    <td><span class="my_value"><{$parents.m.parent_email|default:''}></span></td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">13.監護人</td>
        <td colspan=3>
            <span class="my_label">姓名</span>
            <span class="my_value"><{$guardian.guardian_name|default:''}></span>
            <span class="my_label">性別</span>
            <span class="my_value"><{$guardian.guardian_sex|default:''}></span>
            <span class="my_label">關係</span>
            <span class="my_value"><{$guardian.guardian_title|default:''}></span>
            <span class="my_label">電話</span>
            <span class="my_value"><{$guardian.guardian_tel|default:''}></span><br>
            <span class="my_label">通訊處</span>
            <span class="my_value"><{$guardian.guardian_addr|default:''}></span>
        </td>
    </tr>
    <tr>
        <td class="c2">14.兄弟姊妹</td>
        <td class="z" colspan=3>
            <{if $brother_sister|default:false}>
                <table><caption class="visually-hidden">14.兄弟姊妹</caption>
                <tr>
                    <th scope="col">稱謂</th>
                    <th scope="col">姓名</th>
                    <th scope="col">畢業（肄）學校</th>
                    <th scope="col">出生年次</th>
                    <th scope="col">備註</th>
                </tr>
                <{foreach from=$brother_sister key=i item=bs}>
                    <{if $i|default:''!='my_rank'}>
                    <tr>
                        <td><span class="my_value"><{$bs.bs_relationship|default:''}></span></td>
                        <td><span class="my_value"><{$bs.bs_name|default:''}></span></td>
                        <td><span class="my_value"><{$bs.bs_school|default:''}></span></td>
                        <td><span class="my_value"><{$bs.bs_year|default:''}></span></td>
                        <td><span class="my_value"><{$bs.bs_note|default:''}></span></td>
                    </tr>
                    <{/if}>
                <{/foreach}>
                </table>
            <{else}>
                無
            <{/if}>
        </td>
    </tr>
    <tr>
        <td class="c2">15.父母關係</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">15.父母關係</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>"><span class="my_value"><{$general.$stage.parental_relationship|default:''}></span></td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">16.家庭氣氛</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">16.家庭氣氛</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>"><span class="my_value"><{$general.$stage.family_atmosphere|default:''}></span></td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">17.父母管教方式</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">17.父母管教方式</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>">
                            <span class="my_label">父：</span>
                            <span class="my_value"><{$general.$stage.father_discipline|default:''}></span>
                            <br>
                            <span class="my_label">母：</span>
                            <span class="my_value"><{$general.$stage.mother_discipline|default:''}></span>
                        </td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">18.居住環境</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">18.居住環境</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>"><span class="my_value"><{$general.$stage.environment|default:''}></span></td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">19.本人住宿</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">19.本人住宿</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>"><span class="my_value"><{$general.$stage.accommodation|default:''}></span></td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">20.經濟狀況</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">20.經濟狀況</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>"><span class="my_value"><{$general.$stage.economic|default:''}></span></td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td class="c2">21.每週零用錢約</td>
        <td colspan=3 class="z">
            <table class="no"><caption class="visually-hidden">21.每週零用錢約</caption>
                <tr>
                    <{foreach from=$smarty.session.stages key=year item=stage name=stages}>
                        <th scope="row" class="s"><{$year|default:''}></th>
                        <td class="sv<{if $stage|default:''<=6}>6<{else}>3<{/if}>">
                            <span class="my_value"><{$general.$stage.money|default:''}></span><span class="my_unit">元</span>
                            我覺得<span class="my_value"><{$general.$stage.feel|default:''}></span>
                        </td>
                    <{/foreach}>
                </tr>
            </table>
        </td>
    </tr>
</table>