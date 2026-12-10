<?php
use Xmf\Request;
use XoopsModules\Scs\Scs_consult;
use XoopsModules\Scs\Tools;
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
$GLOBALS['xoopsOption']['template_main'] = 'scs_consult.tpl';
require_once XOOPS_ROOT_PATH . '/header.php';
scs_register_smarty_plugins($xoopsTpl);
Tools::check_tad_base_notice($xoopsTpl);
if (empty($_SESSION['counselor']) && empty($_SESSION['tutor']) && empty($_SESSION['tea_class_arr'])) {
    redirect_header('index.php', 3, '無權限');
}
/*-----------功能函數區----------*/

/*-----------變數過濾----------*/
$op          = Request::getString('op');
$consult_id  = Request::getInt('consult_id');
$files_sn    = Request::getInt('files_sn');
$stu_id      = Request::getInt('stu_id');
$consult_uid = Request::getInt('consult_uid');
$start       = Request::getString('start');
$end         = Request::getString('end');

if (($start !== '' && !preg_match('/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/', $start)) || ($end !== '' && !preg_match('/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/', $end))) {
    http_response_code(400);
    exit;
}

/*-----------執行動作判斷區----------*/
switch ($op) {

    //新增資料
    case 'scs_consult_store':
        $consult_id = Scs_consult::store();
        header("location: {$_SERVER['PHP_SELF']}?consult_id=$consult_id&stu_id=$stu_id");
        exit;

    //更新資料
    case 'scs_consult_update':
        Scs_consult::update($consult_id);
        header("location: {$_SERVER['PHP_SELF']}?consult_id=$consult_id&stu_id=$stu_id");
        exit;

    //下載檔案
    case 'tufdl':
        Scs_consult::download($files_sn, $stu_id, $consult_id);
        exit;

    //新增用表單
    case 'scs_consult_create':
        Scs_consult::create('', $stu_id);
        Tools::menu_option($stu_id);
        break;

    //修改用表單
    case 'scs_consult_edit':
        Scs_consult::create($consult_id, $stu_id);
        Tools::menu_option($stu_id);
        $op = 'scs_consult_create';
        break;

    //刪除資料
    case 'scs_consult_destroy':
        if (($_SERVER['REQUEST_METHOD'] ?? '') !== 'POST') {
            redirect_header($_SERVER['PHP_SELF'], 3, _TAD_PERMISSION_DENIED);
        }
        Utility::xoops_security_check();
        Scs_consult::destroy($stu_id, $consult_id);
        header("location: {$_SERVER['PHP_SELF']}?stu_id=$stu_id");
        exit;

    //列出所資料
    case 'scs_consult_index':
        Scs_consult::index($stu_id);
        Tools::menu_option($stu_id);
        break;

    //顯示某筆資料
    case 'scs_consult_show':
        Scs_consult::show($consult_id, $stu_id);
        Tools::menu_option($stu_id);
        break;

    //預設動作
    default:
        if (!empty($consult_uid)) {
            Scs_consult::statistics($consult_uid, $start, $end);
            $op = 'scs_consult_statistics';
        } elseif (empty($consult_id) and empty($stu_id)) {
            Scs_consult::statistics_all($start, $end);
            $op = 'scs_consult_statistics_all';

        } elseif (empty($consult_id) and !empty($stu_id)) {
            Scs_consult::index($stu_id, $start, $end);
            Tools::menu_option($stu_id);
            $op = 'scs_consult_index';
        } else {
            Scs_consult::show($consult_id, $stu_id);
            Tools::menu_option($stu_id);
            $op = 'scs_consult_show';
        }
        break;
}

/*-----------秀出結果區--------------*/
$xoopsTpl->assign('toolbar', Utility::toolbar_bootstrap($interface_menu, false, $interface_icon));
$xoopsTpl->assign('now_op', $op);
$xoTheme->addStylesheet(XOOPS_URL . '/modules/scs/css/module.css');
require_once XOOPS_ROOT_PATH . '/footer.php';
