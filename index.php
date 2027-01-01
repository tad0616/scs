<?php
use Xmf\Request;
use XoopsModules\Scs\Scs_brother_sister;
use XoopsModules\Scs\Scs_consult;
use XoopsModules\Scs\Scs_general;
use XoopsModules\Scs\Scs_guardian;
use XoopsModules\Scs\Scs_parents;
use XoopsModules\Scs\Scs_students;
use XoopsModules\Scs\Tools;
use XoopsModules\Tadtools\EasyResponsiveTabs;
use XoopsModules\Tadtools\Utility;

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

/*-----------引入檔案區--------------*/
require_once __DIR__ . '/header.php';
$GLOBALS['xoopsOption']['template_main'] = 'scs_index.tpl';
require_once XOOPS_ROOT_PATH . '/header.php';
scs_register_smarty_plugins($xoopsTpl);
Tools::check_tad_base_notice($xoopsTpl);
if (!$xoopsUser) {
    redirect_header(XOOPS_URL, 3, '無權限');
}
/*-----------功能函數區----------*/

/*-----------變數過濾----------*/
$op                     = Request::getString('op');
$stu_id                 = !empty($_SESSION['stu_id']) ? (int) $_SESSION['stu_id'] : Request::getInt('stu_id');
$school_year            = Request::getInt('school_year');
$parent_kind            = Request::getString('parent_kind');
$bs_relationship        = Request::getString('bs_relationship');
$files_sn               = Request::getInt('files_sn');
$stu_id_parent_kind     = Request::getString('stu_id_parent_kind');
$stu_id_school_year     = Request::getString('stu_id_school_year');
$stu_id_bs_relationship = Request::getString('stu_id_bs_relationship');
$stu_grade              = Request::getInt('stu_grade');
if ($stu_grade) {
    $_SESSION['stu_stage'] = ($stu_grade >= 7) ? '國中' : '國小';
    $_SESSION['stages']    = ($stu_grade >= 7) ? ['七' => 7, '八' => 8, '九' => 9] : ['一' => 1, '二' => 2, '三' => 3, '四' => 4, '五' => 5, '六' => 6];
}

$stu_class          = Request::getInt('stu_class');
$scs_students       = Request::getArray('scs_students');
$scs_general        = Request::getArray('scs_general');
$scs_parents        = Request::getArray('scs_parents');
$scs_guardian       = Request::getArray('scs_guardian');
$scs_brother_sister = Request::getArray('scs_brother_sister');
$class              = Request::getString('class');

if ($class and strpos($class, '-') !== false) {
    list($school_year, $stu_grade, $stu_class) = array_map('intval', array_pad(explode('-', $class, 3), 3, 0));
}

/*-----------執行動作判斷區----------*/
switch ($op) {

    //刪除資料
    case 'scs_students_destroy':
        // 刪除僅接受 POST 並驗證 token 與刪除權限
        if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
            redirect_header($_SERVER['PHP_SELF'], 3, _TAD_PERMISSION_DENIED);
        }
        Utility::xoops_security_check();
        Tools::chk_scs_power(__FILE__, __LINE__, 'destroy', $stu_id, $school_year);
        Scs_brother_sister::destroy($stu_id, $school_year);
        Scs_guardian::destroy($stu_id, $school_year);
        Scs_parents::destroy($stu_id, $school_year);
        Scs_general::destroy($stu_id, $school_year);
        Scs_students::destroy($stu_id, $school_year);
        Scs_consult::destroy($stu_id);
        header("location: {$_SERVER['PHP_SELF']}");
        exit;

    //更新資料
    case 'scs_students_store':
    case 'scs_students_update':
        Utility::xoops_security_check();
        // 由於下方各 update 不再檢查，這裡統一檢查新增／修改權限
        Tools::chk_scs_power(__FILE__, __LINE__, empty($stu_id) ? 'create' : 'update', $stu_id, $school_year);
        if (!empty($_SESSION['stu_id']) && (int) $_SESSION['stu_id'] === (int) $stu_id
            && empty($_SESSION['scs_adm']) && empty($_SESSION['counselor'])
            && empty($_SESSION['tutor']) && empty($_SESSION['tea_class_arr'])) {
            // stu_email 用來辨識學生身分，學生本人填寫時不接受修改，導師／管理員照常
            unset($scs_students['stu_email']);
        }
        $stu_id = Scs_students::update($stu_id, $school_year, $scs_students, false, false);
        if ($stu_id) {
            Scs_general::update($stu_id, $school_year, $scs_general, false, false);
            Scs_parents::update($stu_id, $school_year, $scs_parents, false, false);
            Scs_guardian::update($stu_id, $school_year, $scs_guardian, false, false);
            Scs_brother_sister::update($stu_id, $school_year, $scs_brother_sister, false);
            header("location: {$_SERVER['PHP_SELF']}?stu_id=$stu_id");
            exit;
        } else {
            redirect_header($_SERVER['PHP_SELF'], 3, "無法取得學生編號，手動新增學生失敗。");
        }

    //修改用表單
    case 'scs_students_edit':
    case 'scs_students_create':
        $readonly   = '';
        $edit_grade = [];
        if (!empty($_SESSION['stu_id'])) {
            $edit_able = Tools::stu_edit_able();
            if (!$edit_able) {
                redirect_header($_SERVER['PHP_SELF'], 3, '尚未開放填寫');
            }
            $readonly    = 'readonly';
            $edit_grade  = [1 => 'readonly', 'readonly', 'readonly', 'readonly', 'readonly', 'readonly', 'readonly', 'readonly', 'readonly'];
            $school_year = Tools::get_school_year();
            $year_arr    = (array) Scs_general::get($stu_id, '', true);
            $grade       = $year_arr[$school_year] ?? '';
            if ($grade !== '') {
                $edit_grade[$grade] = '';
            }
        }
        $xoopsTpl->assign('readonly', $readonly);
        $xoopsTpl->assign('edit_grade', $edit_grade);
        Scs_students::create($stu_id, $school_year);
        Scs_general::create($stu_id, $school_year);
        Scs_parents::create($stu_id, $school_year);
        Scs_guardian::create($stu_id, $school_year);
        Scs_brother_sister::create($stu_id, $school_year);
        Tools::menu_option($stu_id, $school_year);

        $EasyResponsiveTabs = new EasyResponsiveTabs('#demoTab');
        $EasyResponsiveTabs->rander();
        $op = 'scs_students_create';

        break;

    default:
        if (!empty($_SESSION['stu_id'])) {
            Tools::stu_edit_able();
        }
        if (!empty($stu_id)) {
            if (!empty($_SESSION['scs_adm']) or !empty($_SESSION['counselor']) or !empty($_SESSION['tutor'])) {
                $school_year = $school_year ? $school_year : Tools::get_school_year();
            } elseif (!empty($_SESSION['tea_class_arr']) && is_array($_SESSION['tea_class_arr'])) {
                $school_year = $school_year ? $school_year : Tools::get_school_year();
                $tea_class_str = $_SESSION['tea_class_arr'][$school_year] ?? reset($_SESSION['tea_class_arr']);
                if (!empty($tea_class_str) && strpos((string) $tea_class_str, '-') !== false) {
                    list($school_year, $stu_grade, $stu_class) = array_map('intval', array_pad(explode('-', (string) $tea_class_str, 3), 3, 0));
                    $_SESSION['stu_stage'] = ($stu_grade >= 7) ? '國中' : '國小';
                    $_SESSION['stages']    = ($stu_grade >= 7) ? ['七' => 7, '八' => 8, '九' => 9] : ['一' => 1, '二' => 2, '三' => 3, '四' => 4, '五' => 5, '六' => 6];
                }
                $stu_arr   = (array) Scs_general::get($stu_id);
                $is_my_stu = false;
                foreach ($stu_arr as $student) {
                    if (isset($student['grade_class']) && in_array($student['grade_class'], $_SESSION['tea_class_arr'])) {
                        $is_my_stu = true;
                        break;
                    }
                }
                if (!$is_my_stu) {
                    redirect_header($_SERVER['PHP_SELF'], 3, "該學生並非您任教的學生，故無法管理。");
                }
            }
            Scs_general::show($stu_id, $school_year);
            Scs_students::show($stu_id, $school_year);
            Scs_parents::show($stu_id, $school_year);
            Scs_guardian::show($stu_id, $school_year);
            Scs_brother_sister::show($stu_id, $school_year);
            Tools::menu_option($stu_id, $school_year);

            $op = 'scs_students_show';
        } else {
            if (!empty($_SESSION['scs_adm']) or !empty($_SESSION['counselor']) or !empty($_SESSION['tutor'])) {
                $school_year = $school_year ? $school_year : Tools::get_school_year();
            } elseif (!empty($_SESSION['tea_class_arr']) && is_array($_SESSION['tea_class_arr'])) {
                $target_year   = $school_year ? $school_year : Tools::get_school_year();
                $tea_class_str = $_SESSION['tea_class_arr'][$target_year] ?? reset($_SESSION['tea_class_arr']);
                if (empty($stu_grade) && empty($stu_class) && !empty($tea_class_str) && strpos((string) $tea_class_str, '-') !== false) {
                    list($school_year, $stu_grade, $stu_class) = array_map('intval', array_pad(explode('-', (string) $tea_class_str, 3), 3, 0));
                }
            }
            Scs_general::index($school_year, $stu_grade, $stu_class);
            Tools::menu_option($stu_id, $school_year, $stu_grade, $stu_class);
            $op = 'scs_general_index';

        }

        break;
}

/*-----------秀出結果區--------------*/
$xoopsTpl->assign('toolbar', Utility::toolbar_bootstrap($interface_menu, false, $interface_icon));
$xoopsTpl->assign('now_op', $op);
$xoTheme->addStylesheet(XOOPS_URL . '/modules/scs/css/module.css');
$xoTheme->addStylesheet(XOOPS_URL . '/modules/tadtools/css/my-input.css');
require_once XOOPS_ROOT_PATH . '/footer.php';
