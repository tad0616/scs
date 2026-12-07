<{if $all_scs_general|default:false}>
    <h2  class="scs">
    <{$school_year|default:''}>學年度
    <{if $stu_grade|default:false}>
        <{$stu_grade|default:''}>年
    <{/if}>
    <{if $stu_class|default:false}>
        <{$stu_class|default:''}>班
    <{/if}>
    所有學生（共 <{$total|default:''}> 人）
    </h2>

    <div class="alert alert-info">
        <{include file="$xoops_rootpath/modules/scs/templates/sub_year_grade_class_menu.tpl"}>
    </div>

    <table class="table table-striped table-hover table-sm table-bordered bg-white">
        <caption class="visually-hidden"><{$school_year|default:''}>學年度學生綜合資料列表</caption>
        <thead>
            <tr class="table-info">

                <!--班級-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_STU_CLASS}>
                </th>
                <!--座號-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_STU_SEAT_NO}>
                </th>
                <!--姓名-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_STU_NAME}>
                </th>
                <!--學號-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_STU_NO}>
                </th>
                <!--性別-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_STU_SEX}>
                </th>
                <!--生日-->
                <th scope="col">
                    <{$smarty.const._MD_SCS_STU_BIRTHDAY}>
                </th>
                <!--緊急聯絡人姓名-->
                <th scope="col">
                    緊急聯絡人
                </th>

                <!--緊急聯絡人電話-->
                <th scope="col">
                    聯絡人電話
                </th>
                <!--填寫日期-->
                <th scope="col">
                    填寫日期
                </th>
                <th scope="col">功能</th>
            </tr>
        </thead>

        <tbody id="scs_general_sort">
            <{foreach from=$all_scs_general item=data}>
                <tr id="tr_<{$data.stu_id|default:''}>">

                    <!--班級-->
                    <td>
                        <{$data.stu_grade}>-<{$data.stu_class}>
                    </td>

                    <!--座號-->
                    <td>
                        <{$data.stu_seat_no}>
                    </td>

                    <!--姓名-->
                    <td>
                        <a href="index.php?stu_id=<{$data.stu_id}>"><{$data.stu_name}></a>
                    </td>

                    <!--學號-->
                    <td>
                        <{$data.stu_no}>
                    </td>

                    <!--性別-->
                    <td>
                        <{$data.stu_sex}>
                    </td>

                    <!--生日-->
                    <td>
                        <{$data.stu_birthday}>
                    </td>

                    <!--緊急聯絡人姓名-->
                    <td>
                        <{$data.emergency_contact.name}>
                    </td>

                    <!--緊急聯絡人電話-->
                    <td>
                        <{$data.emergency_contact.tel}>
                    </td>

                    <!--填寫日期-->
                    <td>
                        <{$data.fill_date}>
                    </td>

                    <td class="text-nowrap">
                        <{if 'index'|have_consult_power:$data.stu_id:$data.school_year:$data.stu_grade:$data.stu_class}>
                            <a href="<{$xoops_url}>/modules/scs/consult.php?op=scs_consult_index&stu_id=<{$data.stu_id}>" class="btn btn-sm btn-primary" title="<{$data.stu_name}>的個別輔導" aria-label="<{$data.stu_name}>的個別輔導" data-bs-toggle="tooltip"><i class="fa fa-heart" aria-hidden="true"></i></a>
                        <{/if}>
                        <{if 'update'|have_scs_power:$data.stu_id:$data.school_year}>
                            <a href="<{$xoops_url}>/modules/scs/index.php?op=scs_students_edit&school_year=<{$data.school_year}>&stu_id=<{$data.stu_id}>" class="btn btn-sm btn-warning" title="編輯「<{$data.stu_name}>」綜合資料紀錄表" aria-label="編輯「<{$data.stu_name}>」綜合資料紀錄表" data-bs-toggle="tooltip"><i class="fa fa-pencil" aria-hidden="true"></i></a>
                        <{/if}>
                    </td>
                </tr>
            <{/foreach}>
        </tbody>
    </table>



    <{if 'create'|have_scs_power}>
        <div class="text-end">
            <a href="<{$xoops_url}>/modules/scs/index.php?op=scs_students_edit" class="btn btn-info">
            <i class="fa fa-plus" aria-hidden="true"></i> <{$smarty.const._TAD_ADD}>
            </a>
        </div>
    <{/if}>

    <{$bar|default:''}>
<{else}>
    <h2 class="scs"><{$school_year|default:''}>學年度無任何資料</h2>
    <div class="p-5 mb-4 bg-light rounded-3 text-center">
        請先至臺南市學籍系統匯出所有學生資料，並於<a href="admin/main.php">後台進行匯入</a>。
        <{if 'create'|have_scs_power}>
            <a href="<{$xoops_url}>/modules/scs/index.php?op=scs_students_edit" class="btn btn-info">
            <i class="fa fa-plus" aria-hidden="true"></i> 手動新增
            </a>
        <{/if}>
    </div>
<{/if}>
