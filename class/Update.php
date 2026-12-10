<?php
namespace XoopsModules\Scs;

defined('XOOPS_ROOT_PATH') || exit('Restricted access');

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

class Update
{
    //data_center 加入 sort
    public static function chk_dc_sort()
    {
        global $xoopsDB;
        $sql = 'select count(`sort`) from ' . $xoopsDB->prefix('scs_data_center');
        $result = $xoopsDB->query($sql);
        if (empty($result)) {
            return true;
        }

        return false;
    }

    public static function go_dc_sort()
    {
        global $xoopsDB;
        $sql = 'ALTER TABLE ' . $xoopsDB->prefix('scs_data_center') . " ADD `sort` mediumint(9) unsigned COMMENT '顯示順序' after `col_id`";
        $xoopsDB->queryF($sql) or redirect_header(XOOPS_URL . '/modules/scs/admin/index.php', 30, $xoopsDB->error());
    }

    // 檢查資料表是否缺少指定索引
    public static function chk_index($table, $index_name)
    {
        global $xoopsDB;
        $table_name = $xoopsDB->prefix($table);
        $idx        = $xoopsDB->escape((string) $index_name);
        $sql        = "SHOW INDEX FROM `{$table_name}` WHERE Key_name = '{$idx}'";
        $result     = $xoopsDB->query($sql);
        if (empty($result)) {
            return false;
        }
        return ($xoopsDB->getRowsNum($result) === 0);
    }

    // 補建缺少的刪除備份資料表（*_del），以原資料表結構建立，確保 replace into ... select * 欄位一致
    public static function ensure_del_tables()
    {
        global $xoopsDB;
        $tables = ['scs_brother_sister', 'scs_consult', 'scs_general', 'scs_guardian', 'scs_parents', 'scs_students'];
        foreach ($tables as $table) {
            $src = $xoopsDB->prefix($table);
            $del = $xoopsDB->prefix($table . '_del');
            if (self::table_exists($del) || !self::table_exists($src)) {
                continue;
            }
            $sql = "CREATE TABLE IF NOT EXISTS `{$del}` LIKE `{$src}`";
            $xoopsDB->queryF($sql) or redirect_header(XOOPS_URL . '/modules/scs/admin/index.php', 30, $xoopsDB->error());
        }
    }

    // 檢查資料表是否存在（傳入含前置字串的完整表名）
    private static function table_exists($table_name)
    {
        global $xoopsDB;
        $name   = $xoopsDB->escape((string) $table_name);
        $result = $xoopsDB->queryF("SHOW TABLES LIKE '{$name}'");
        return !empty($result) && $xoopsDB->getRowsNum($result) > 0;
    }

    // 新增資料表索引（可重複執行，呼叫前應先透過 chk_index 檢查）
    public static function go_add_index($table, $index_name, $cols)
    {
        global $xoopsDB;
        $table_name = $xoopsDB->prefix($table);
        $sql        = "ALTER TABLE `{$table_name}` ADD KEY `{$index_name}` ({$cols})";
        $xoopsDB->queryF($sql) or redirect_header(XOOPS_URL . '/modules/scs/admin/index.php', 30, $xoopsDB->error());
    }
}
