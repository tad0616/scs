<?php
use XoopsModules\Scs\Update;
use XoopsModules\Tadtools\Utility;

if (!class_exists('XoopsModules\Tadtools\Utility')) {
    require XOOPS_ROOT_PATH . '/modules/tadtools/preloads/autoloader.php';
}
if (!class_exists('XoopsModules\Scs\Update')) {
    require dirname(__DIR__) . '/preloads/autoloader.php';
}

/**
 * Scs module
 *
 * You may not change or alter any portion of this comment or credits
 * of supporting developers from this source code or any supporting source code
 * which is considered copyrighted (c) material of the original comment or credit authors.
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *
 * @copyright  The XOOPS Project http://sourceforge.net/projects/xoops/
 * @license    http://www.fsf.org/copyleft/gpl.html GNU public license
 * @package    Scs
 * @since      2.5
 * @author     tad
 * @version    $Id $
 **/

function xoops_module_update_scs($module, $old_version)
{
    global $xoopsDB;

    // data_center 加入 sort
    if (Update::chk_dc_sort()) {
        Update::go_dc_sort();
    }

    // 補建缺少的刪除備份資料表（舊版升級可能缺 scs_brother_sister_del 等）
    Update::ensure_del_tables();

    // 補齊常用查詢複合索引（含對應 *_del 資料表）
    $indexes = [
        ['scs_general', 'idx_year_grade_class_seat', '`school_year`,`stu_grade`,`stu_class`,`stu_seat_no`'],
        ['scs_general_del', 'idx_year_grade_class_seat', '`school_year`,`stu_grade`,`stu_class`,`stu_seat_no`'],
        ['scs_consult', 'idx_consult_uid_date', '`consult_uid`,`consult_date`'],
        ['scs_consult_del', 'idx_consult_uid_date', '`consult_uid`,`consult_date`'],
        ['scs_students', 'idx_stu_email', '`stu_email`'],
        ['scs_students_del', 'idx_stu_email', '`stu_email`'],
    ];
    foreach ($indexes as [$table, $index_name, $cols]) {
        if (Update::chk_index($table, $index_name)) {
            Update::go_add_index($table, $index_name, $cols);
        }
    }

    return true;
}
