<?php
namespace XoopsModules\Scs;

use XoopsModules\Scs\Tools;
use XoopsModules\Tadtools\DataList;
use XoopsModules\Tadtools\FormValidator;
use XoopsModules\Tadtools\SweetAlert;
use XoopsModules\Tadtools\TadUpFiles;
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

class Scs_students
{
    //列出所有 scs_students 資料
    public static function index()
    {
        global $xoopsDB, $xoopsTpl;
        $myts = \MyTextSanitizer::getInstance();

        $sql = "select * from `" . $xoopsDB->prefix("scs_students") . "` ";

        //Utility::getPageBar($原sql語法, 每頁顯示幾筆資料, 最多顯示幾個頁數選項);
        $PageBar = Utility::getPageBar($sql, 20, 10);
        $bar     = $PageBar['bar'];
        $sql     = $PageBar['sql'];
        $total   = $PageBar['total'];
        $xoopsTpl->assign('bar', $bar);
        $xoopsTpl->assign('total', $total);

        $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);

        $all_scs_students = [];
        while ($all = $xoopsDB->fetchArray($result)) {
            //過濾讀出的變數值
            $all['stu_id']               = (int) $all['stu_id'];
            $all['stu_no']               = $myts->htmlSpecialChars($all['stu_no']);
            $all['stu_name']             = $myts->htmlSpecialChars($all['stu_name']);
            $all['stu_pid']              = $myts->htmlSpecialChars($all['stu_pid']);
            $all['stu_sex']              = $myts->htmlSpecialChars($all['stu_sex']);
            $all['stu_birthday']         = $myts->htmlSpecialChars($all['stu_birthday']);
            $all['stu_blood']            = $myts->htmlSpecialChars($all['stu_blood']);
            $all['stu_religion']         = $myts->htmlSpecialChars($all['stu_religion']);
            $all['stu_residence']        = $myts->htmlSpecialChars($all['stu_residence']);
            $all['stu_birth_place']      = $myts->htmlSpecialChars($all['stu_birth_place']);
            $all['stu_email']            = $myts->htmlSpecialChars($all['stu_email']);
            $all['stu_residence_zip']    = $myts->htmlSpecialChars($all['stu_residence_zip']);
            $all['stu_residence_county'] = $myts->htmlSpecialChars($all['stu_residence_county']);
            $all['stu_residence_city']   = $myts->htmlSpecialChars($all['stu_residence_city']);
            $all['stu_residence_addr']   = $myts->htmlSpecialChars($all['stu_residence_addr']);
            $all['stu_zip']              = $myts->htmlSpecialChars($all['stu_zip']);
            $all['stu_county']           = $myts->htmlSpecialChars($all['stu_county']);
            $all['stu_city']             = $myts->htmlSpecialChars($all['stu_city']);
            $all['stu_addr']             = $myts->htmlSpecialChars($all['stu_addr']);
            $all['stu_tel1']             = $myts->htmlSpecialChars($all['stu_tel1']);
            $all['stu_tel2']             = $myts->htmlSpecialChars($all['stu_tel2']);
            $all['stu_identity']         = $myts->htmlSpecialChars($all['stu_identity']);
            $all['stu_education']        = $myts->displayTarea($all['stu_education'], 0, 1, 0, 1, 1);
            $all['stu_autobiography']    = $myts->displayTarea($all['stu_autobiography'], 0, 1, 0, 1, 1);
            $all['post_graduation_plan'] = $myts->displayTarea($all['post_graduation_plan'], 0, 1, 0, 1, 1);
            $all['note']                 = $myts->displayTarea($all['note'], 0, 1, 0, 1, 1);
            $all['emergency_contact']    = $myts->displayTarea($all['emergency_contact'], 0, 1, 0, 1, 1);
            $all['physiological_defect'] = $myts->displayTarea($all['physiological_defect'], 0, 1, 0, 1, 1);
            $all['special_disease']      = $myts->displayTarea($all['special_disease'], 0, 1, 0, 1, 1);
            $all['ys']                   = $myts->htmlSpecialChars($all['ys']);

            $all_scs_students[] = $all;
        }

        //刪除確認的JS（附上 token 防止 CSRF）
        $del_token  = $GLOBALS['xoopsSecurity']->createToken();
        $SweetAlert = new SweetAlert();
        $SweetAlert->render('scs_students_destroy_func',
            "{$_SERVER['PHP_SELF']}?op=scs_students_destroy&XOOPS_TOKEN_REQUEST={$del_token}&stu_id=", "stu_id");

        $xoopsTpl->assign('action', $_SERVER['PHP_SELF']);
        $xoopsTpl->assign('all_scs_students', $all_scs_students);
    }

    //scs_students編輯表單
    public static function create($stu_id = '', $school_year = '')
    {
        global $xoopsTpl;

        Tools::chk_scs_power(__FILE__, __LINE__, 'create', $stu_id, $school_year);

        //抓取預設值
        $DBV = !empty($stu_id) ? self::get($stu_id) : [];

        $xoopsTpl->assign('student', Tools::html_escape($DBV));
        //預設值設定

        Tools::get_config_arr('stu_blood');
        Tools::get_config_arr('stu_religion');
        Tools::get_config_arr('stu_birth_place');
        Tools::get_config_arr('stu_identity');

        $op = empty($stu_id) ? "scs_students_store" : "scs_students_update";

        //套用formValidator驗證機制
        $formValidator = new FormValidator("#myForm", true);
        $formValidator->render();

        //上傳表單
        $TadUpFiles = new TadUpFiles("scs");
        $TadUpFiles->set_col("stu_id", $stu_id);
        $TadUpFiles->set_var("show_tip", false);
        $TadUpFiles->set_thumb('150px', '100px', '#000000');
        $up_stu_id_create = $TadUpFiles->upform(false, "up_stu_id", "1", true, null, true, null, false);
        $xoopsTpl->assign('up_stu_id_create', $up_stu_id_create);

        //加入Token安全機制
        include_once XOOPS_ROOT_PATH . "/class/xoopsformloader.php";
        $token      = new \XoopsFormHiddenToken();
        $token_form = $token->render();
        $xoopsTpl->assign("token_form", $token_form);
        $xoopsTpl->assign('action', $_SERVER["PHP_SELF"]);
        $xoopsTpl->assign('next_op', $op);

        DataList::render();
    }

    // //新增資料到scs_students中
    // public static function store($data = [], $check = true)
    // {
    //     global $xoopsDB, $xoopsUser;

    //     //XOOPS表單安全檢查
    //     if ($check) {
    //         Tools::chk_scs_power(__FILE__, __LINE__, 'create');
    //         Utility::xoops_security_check();
    //     }

    //     $myts = \MyTextSanitizer::getInstance();

    //     $stu_no               = addslashes($data['stu_no']);
    //     $stu_name             = addslashes($data['stu_name']);
    //     $stu_pid              = addslashes($data['stu_pid']);
    //     $stu_sex              = addslashes($data['stu_sex']);
    //     $stu_birthday         = addslashes($data['stu_birthday']);
    //     $stu_blood            = addslashes($data['stu_blood']);
    //     $stu_religion         = addslashes($data['stu_religion']);
    //     $stu_residence        = addslashes($data['stu_residence']);
    //     $stu_birth_place      = addslashes($data['stu_birth_place']);
    //     $stu_email            = addslashes($data['stu_email']);
    //     $stu_residence_zip    = addslashes($data['stu_residence_zip']);
    //     $stu_residence_county = addslashes($data['stu_residence_county']);
    //     $stu_residence_city   = addslashes($data['stu_residence_city']);
    //     $stu_residence_addr   = addslashes($data['stu_residence_addr']);
    //     $stu_zip              = addslashes($data['stu_zip']);
    //     $stu_county           = addslashes($data['stu_county']);
    //     $stu_city             = addslashes($data['stu_city']);
    //     $stu_addr             = addslashes($data['stu_addr']);
    //     $stu_tel1             = addslashes($data['stu_tel1']);
    //     $stu_tel2             = addslashes($data['stu_tel2']);
    //     $stu_identity         = addslashes($data['stu_identity']);
    //     $stu_education        = json_encode($data['stu_education'], 256);
    //     $stu_autobiography    = json_encode($data['stu_autobiography'], 256);
    //     $post_graduation_plan = json_encode($data['post_graduation_plan'], 256);
    //     $note                 = addslashes($data['note']);
    //     $emergency_contact    = json_encode($data['emergency_contact'], 256);
    //     $physiological_defect = json_encode($data['physiological_defect'], 256);
    //     $special_disease      = json_encode($data['special_disease'], 256);

    //     $sql = "replace into `" . $xoopsDB->prefix("scs_students") . "` (
    //     `stu_no`,
    //     `stu_name`,
    //     `stu_pid`,
    //     `stu_sex`,
    //     `stu_birthday`,
    //     `stu_blood`,
    //     `stu_religion`,
    //     `stu_residence`,
    //     `stu_birth_place`,
    //     `stu_email`,
    //     `stu_residence_zip`,
    //     `stu_residence_county`,
    //     `stu_residence_city`,
    //     `stu_residence_addr`,
    //     `stu_zip`,
    //     `stu_county`,
    //     `stu_city`,
    //     `stu_addr`,
    //     `stu_tel1`,
    //     `stu_tel2`,
    //     `stu_identity`,
    //     `stu_education`,
    //     `stu_autobiography`,
    //     `post_graduation_plan`,
    //     `note`,
    //     `emergency_contact`,
    //     `physiological_defect`,
    //     `special_disease`
    //     ) values(
    //     '{$stu_no}',
    //     '{$stu_name}',
    //     '{$stu_pid}',
    //     '{$stu_sex}',
    //     '{$stu_birthday}',
    //     '{$stu_blood}',
    //     '{$stu_religion}',
    //     '{$stu_residence}',
    //     '{$stu_birth_place}',
    //     '{$stu_email}',
    //     '{$stu_residence_zip}',
    //     '{$stu_residence_county}',
    //     '{$stu_residence_city}',
    //     '{$stu_residence_addr}',
    //     '{$stu_zip}',
    //     '{$stu_county}',
    //     '{$stu_city}',
    //     '{$stu_addr}',
    //     '{$stu_tel1}',
    //     '{$stu_tel2}',
    //     '{$stu_identity}',
    //     '{$stu_education}',
    //     '{$stu_autobiography}',
    //     '{$post_graduation_plan}',
    //     '{$note}',
    //     '{$emergency_contact}',
    //     '{$physiological_defect}',
    //     '{$special_disease}'
    //     )";
    //     $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);

    //     //取得最後新增資料的流水編號
    //     $stu_id = $xoopsDB->getInsertId();

    //     $TadUpFiles = new TadUpFiles("scs");
    //     $TadUpFiles->set_col("stu_id", $stu_id);
    //     $TadUpFiles->upload_file('up_stu_id', '', '', '', '', true, false);
    //     return $stu_id;
    // }

    //以流水號秀出某筆scs_students::show資料內容
    public static function show($stu_id = '', $school_year = '')
    {
        global $xoopsDB, $xoopsTpl;

        if (empty($stu_id)) {
            return;
        } else {
            $stu_id = (int) $stu_id;
        }
        Tools::chk_scs_power(__FILE__, __LINE__, 'show', $stu_id, $school_year);

        $myts = \MyTextSanitizer::getInstance();

        $all = self::get($stu_id);

        //以下會產生這些變數： $stu_no, $stu_name, $stu_pid, $stu_sex, $stu_birthday, $stu_blood, $stu_religion, $stu_residence, $stu_birth_place, $stu_email, $stu_residence_zip, $stu_residence_county, $stu_residence_city, $stu_residence_addr, $stu_zip, $stu_county, $stu_city, $stu_addr, $stu_tel1, $stu_tel2, $stu_identity, $stu_education, $stu_autobiography, $post_graduation_plan, $note, $emergency_contact, $physiological_defect, $special_disease
        $arr = [];

        foreach ($all as $k => $v) {
            if (is_array($v)) {
                foreach ($v as $kk => $vv) {
                    $arr[$k][$kk] = empty($vv) ? '　' : $myts->htmlSpecialChars($vv);
                }
            } else {
                $arr[$k] = empty($v) ? '　' : $myts->htmlSpecialChars($v);
            }
        }
        $xoopsTpl->assign('student', $arr);

        //上傳工具
        $TadUpFiles = new TadUpFiles("scs");
        $TadUpFiles->set_var("show_width", "160px");
        $TadUpFiles->set_var("show_height", "160px");
        $TadUpFiles->set_var("background_size", "cover");
        $TadUpFiles->set_col("stu_id", $stu_id);
        $show_stu_id_files = $TadUpFiles->show_files('up_stu_id', false, 'thumb', false, false, null, null, false);
        $xoopsTpl->assign('show_stu_id_files', $show_stu_id_files);

        $del_token  = $GLOBALS['xoopsSecurity']->createToken();
        $SweetAlert = new SweetAlert();
        $SweetAlert->render('scs_students_destroy_func', "{$_SERVER['PHP_SELF']}?op=scs_students_destroy&XOOPS_TOKEN_REQUEST={$del_token}&stu_id=", "stu_id");

        $xoopsTpl->assign('action', $_SERVER['PHP_SELF']);
    }

    //更新scs_students某一筆資料
    public static function update($stu_id = '', $school_year = '', $data = [], $check = true, $pass_empty = true)
    {
        global $xoopsDB, $xoopsUser;

        //XOOPS表單安全檢查
        if ($check) {
            Tools::chk_scs_power(__FILE__, __LINE__, 'update', $stu_id, $school_year);
            Utility::xoops_security_check();
        }

        $myts        = \MyTextSanitizer::getInstance();
        $update_item = $col_arr = $val_arr = [];
        $allowed_cols = ['stu_no', 'stu_name', 'stu_pid', 'stu_sex', 'stu_birthday', 'stu_blood', 'stu_religion', 'stu_residence', 'stu_birth_place', 'stu_email', 'stu_residence_zip', 'stu_residence_county', 'stu_residence_city', 'stu_residence_addr', 'stu_zip', 'stu_county', 'stu_city', 'stu_addr', 'stu_tel1', 'stu_tel2', 'stu_identity', 'stu_education', 'stu_autobiography', 'post_graduation_plan', 'note', 'emergency_contact', 'physiological_defect', 'special_disease', 'ys'];
        foreach ($data as $col => $val) {
            if (!in_array($col, $allowed_cols, true)) {
                continue;
            }
            if (empty($val) and $pass_empty) {
                continue;
            }
            // 陣列先轉 JSON，再對整個字串跳脫一次（先跳脫再 json_encode 會讓單引號跳出字串）
            if (is_array($val)) {
                $val = $xoopsDB->escape(json_encode($val, 256));
            } else {
                $val = $xoopsDB->escape((string) $val);
            }
            $col_arr[]     = "`{$col}`";
            $val_arr[]     = "'{$val}'";
            $update_item[] = "`$col` = '{$val}'";
        }
        $insert_col = implode(", ", $col_arr);
        $insert_val = implode(", ", $val_arr);
        $update_sql = implode(", \n", $update_item);

        $stu_id = (int) $stu_id;
        if ($stu_id) {
            // 已有學生編號：只更新該筆，避免透過 stu_pid 唯一鍵覆寫到其他學生
            if ($update_sql) {
                $sql = "UPDATE `" . $xoopsDB->prefix("scs_students") . "` SET
                $update_sql
                WHERE `stu_id` = '{$stu_id}'";
                $xoopsDB->queryF($sql) or Utility::web_error($sql, __FILE__, __LINE__);
            }
        } elseif ($insert_col) {
            $sql = "
            INSERT INTO `" . $xoopsDB->prefix("scs_students") . "`($insert_col) VALUES($insert_val)
            ON DUPLICATE KEY UPDATE
            `stu_id` = LAST_INSERT_ID(`stu_id`),
            $update_sql";
            $xoopsDB->queryF($sql) or Utility::web_error($sql, __FILE__, __LINE__);

            //取得最後新增資料的流水編號（資料重複時以 LAST_INSERT_ID 取得既有編號）
            $stu_id = (int) $xoopsDB->getInsertId();
        }

        $TadUpFiles = new TadUpFiles("scs");
        $TadUpFiles->set_col("stu_id", $stu_id);
        $TadUpFiles->upload_file('up_stu_id', '', '', '', '', true, false);
        return $stu_id;
    }

    //刪除scs_students某筆資料資料
    public static function destroy($stu_id = '', $school_year = '')
    {
        global $xoopsDB;
        $stu_id = (int) $stu_id;
        Tools::chk_scs_power(__FILE__, __LINE__, 'destroy', $stu_id, $school_year);

        if (empty($stu_id)) {
            return;
        }

        $sql = "replace into " . $xoopsDB->prefix("scs_students_del") . " select *
        from " . $xoopsDB->prefix("scs_students") . " where `stu_id` = '{$stu_id}'";
        $xoopsDB->queryF($sql) or Utility::web_error($sql, __FILE__, __LINE__);

        $sql = "delete from `" . $xoopsDB->prefix("scs_students") . "`
        where `stu_id` = '{$stu_id}'";
        $xoopsDB->queryF($sql) or Utility::web_error($sql, __FILE__, __LINE__);

    }

    //以流水號取得某筆scs_students資料
    public static function get($stu_id = '', $stu_pid = '')
    {
        global $xoopsDB;

        if (!empty($stu_id)) {
            $where = "where `stu_id` = '" . (int) $stu_id . "'";
        } elseif (!empty($stu_pid)) {
            $where = "where `stu_pid` = '" . $xoopsDB->escape((string) $stu_pid) . "'";
        } else {
            return;
        }

        $sql = "select * from `" . $xoopsDB->prefix("scs_students") . "`
        $where";
        $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
        $data   = $xoopsDB->fetchArray($result);

        $data['stu_education']        = $data['stu_education'] ? json_decode($data['stu_education'], true) : [];
        $data['emergency_contact']    = $data['emergency_contact'] ? json_decode($data['emergency_contact'], true) : [];
        $data['physiological_defect'] = $data['physiological_defect'] ? json_decode($data['physiological_defect'], true) : [];
        $data['special_disease']      = $data['special_disease'] ? json_decode($data['special_disease'], true) : [];
        $data['stu_autobiography']    = $data['stu_autobiography'] ? json_decode($data['stu_autobiography'], true) : [];
        $data['post_graduation_plan'] = $data['post_graduation_plan'] ? json_decode($data['post_graduation_plan'], true) : [];
        $data['tw_birthday']          = Tools::tw_birthday($data['stu_birthday'], $data['stu_id']);

        return $data;
    }

    //取得scs_students所有資料陣列
    public static function get_all()
    {
        global $xoopsDB;
        $sql      = "select * from `" . $xoopsDB->prefix("scs_students") . "`";
        $result   = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
        $data_arr = [];
        while ($data = $xoopsDB->fetchArray($result)) {
            $stu_id            = $data['stu_id'];
            $data_arr[$stu_id] = $data;
        }
        return $data_arr;
    }

}
