<?php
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

defined('XOOPS_ROOT_PATH') || die('Restricted access.');

/**
 * Class ScsCorePreload
 */
class ScsCorePreload extends XoopsPreloadItem
{
    // to add PSR-4 autoloader

    /**
     * @param $args
     */
    public static function eventCoreIncludeCommonEnd($args)
    {
        require __DIR__ . '/autoloader.php';
        self::lockStudentFields();
    }

    /**
     * 學生自行編輯個人資料時，姓名、年級（user_from）、班級（user_sig）保留資料庫原值，
     * 因為 Tools::isStudent() 以這三個欄位辨識學生身分；後台管理員仍可修改。
     */
    private static function lockStudentFields()
    {
        global $xoopsUser;

        if ('POST' !== ($_SERVER['REQUEST_METHOD'] ?? '') || !is_object($xoopsUser)
            || 'student' !== $xoopsUser->getVar('user_icq', 'n')) {
            return;
        }

        // 以實際檔案路徑判斷，涵蓋核心與 profile 模組的 edituser.php
        $script = realpath((string) ($_SERVER['SCRIPT_FILENAME'] ?? ''));
        if (false === $script || 'edituser.php' !== strtolower(basename($script))) {
            return;
        }

        foreach (['name', 'user_from', 'user_sig'] as $field) {
            $value            = (string) $xoopsUser->getVar($field, 'n');
            $_POST[$field]    = $value;
            $_REQUEST[$field] = $value;
        }
    }
}
