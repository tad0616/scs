<?php
namespace XoopsModules\Scs;

defined('XOOPS_ROOT_PATH') || exit('Restricted access');

use XoopsModules\Scs\Scs_general;
use XoopsModules\Tadtools\TadDataCenter;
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

/**
 * Class Tools
 */
class Tools
{

    public static function isStudent()
    {
        global $xoopsUser, $xoopsDB;
        if (is_object($xoopsUser) && $xoopsUser->user_icq() == 'student') {
            $email     = $xoopsUser->email();
            $name      = $xoopsUser->name();
            $stu_grade = $xoopsUser->user_from();
            if ($stu_grade) {
                $_SESSION['stu_stage'] = ($stu_grade >= 7) ? '國中' : '國小';
                $_SESSION['stages']    = ($stu_grade >= 7) ? ['七' => 7, '八' => 8, '九' => 9] : ['一' => 1, '二' => 2, '三' => 3, '四' => 4, '五' => 5, '六' => 6];
            }
            $stu_class   = $xoopsUser->user_sig();
            $school_year = self::get_school_year();
            // 使用者資料可由使用者自行修改，寫入 SQL 前一律跳脫或轉型
            $email     = $xoopsDB->escape((string) $email);
            $name      = $xoopsDB->escape((string) $name);
            $stu_grade = (int) $stu_grade;
            $stu_class = (int) $stu_class;
            $stu_id    = 0;
            if ($email) {
                $sql = "select `stu_id` from `" . $xoopsDB->prefix("scs_students") . "`
                where `stu_email`='{$email}'";
                $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
                if ($row = $xoopsDB->fetchRow($result)) {
                    list($stu_id) = $row;
                }
            }

            if (empty($stu_id)) {
                $sql = "select a.`stu_id` from `" . $xoopsDB->prefix("scs_students") . "` as a
                join `" . $xoopsDB->prefix("scs_general") . "` as b on a.`stu_id` = b.`stu_id`
                where a.`stu_name`='{$name}' and b.`stu_grade`='{$stu_grade}' and b.`stu_class`='{$stu_class}' and b.`school_year`='{$school_year}'";
                // die($sql);
                $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
                $total  = $xoopsDB->getRowsNum($result);
                if ($total > 1) {
                    redirect_header($_SERVER['PHP_SELF'], 3, htmlspecialchars((string) $xoopsUser->name('n'), ENT_QUOTES, _CHARSET) . " 共有 {$total} 筆同名資料，請設定學生電子郵件（OpenID用的Email）以便精確判斷。");
                } elseif ($row = $xoopsDB->fetchRow($result)) {
                    list($stu_id) = $row;
                }
            }

            return $stu_id;
        }
        return false;
    }

    public static function isTeacher($kind = '', $uid = '', $return_arr = true)
    {
        global $xoopsUser, $xoopsDB;
        if (!empty($uid) || (is_object($xoopsUser) && $xoopsUser->user_icq() == 'teacher')) {

            $and_data_name = !empty($kind) ? "and `data_name`='" . $xoopsDB->escape((string) $kind) . "'" : '';

            $uid = empty($uid) ? (is_object($xoopsUser) ? (int) $xoopsUser->uid() : 0) : (int) $uid;
            if (empty($uid)) {
                return false;
            }
            $sql = "select `col_sn`,`data_name` from `" . $xoopsDB->prefix("scs_data_center") . "`
            where `col_name`='school_year_class' and `data_value`='{$uid}' $and_data_name order by col_sn desc";
            $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);

            if (!empty($kind)) {
                $year = [];
                while (list($year, $class) = $xoopsDB->fetchRow($result)) {
                    $years[$year] = $year;
                }
                if (!empty($years)) {
                    if ($return_arr) {
                        return $years;
                    } else {
                        return true;
                    }
                }
            } else {
                $tea_class_arr = [];
                while (list($year, $class) = $xoopsDB->fetchRow($result)) {
                    if (strpos($class, '-') !== false) {
                        $tea_class_arr[$year] = $class;
                    }
                }
                if (!empty($tea_class_arr)) {
                    if ($return_arr) {
                        return $tea_class_arr;
                    } else {
                        return true;
                    }
                }
            }
        }
        return false;
    }

    public static function get_school_teachers()
    {
        global $xoopsDB, $xoopsModule;

        $modhandler        = xoops_gethandler('module');
        $xoopsModule       = $modhandler->getByDirname("scs");
        $config_handler    = xoops_gethandler('config');
        $xoopsModuleConfig = $config_handler->getConfigsByCat(0, $xoopsModule->mid());

        if (empty($xoopsModuleConfig['school_code'])) {
            $mid = $xoopsModule->mid();
            redirect_header(XOOPS_URL . '/modules/system/admin.php?fct=preferences&op=showmod&mod=' . $mid, 3, '請先至偏好設定，設定「教育部學校代碼」');
        }

        $teachers = [];
        $schools  = explode(';', $xoopsModuleConfig['school_code']);
        foreach ($schools as $school_code) {
            $school_code = $xoopsDB->escape(trim($school_code));
            $sql = "select `uid`,`name`,`uname` from `" . $xoopsDB->prefix("users") . "`
            where `user_intrest`='{$school_code}' and `user_icq`='teacher' order by `name`,`uname`";
            $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
            while (list($uid, $name, $uname) = $xoopsDB->fetchRow($result)) {
                $teachers[$uid]['name']  = $name;
                $teachers[$uid]['uname'] = $uname;
            }

        }

        return $teachers;
    }

    // 檢查是否有權限
    public static function chk_scs_power($file, $line, $kind = '', $stu_id = '', $school_year = '', $stu_grade = '', $stu_class = '', $mode = '')
    {

        //          觀看學生資料    編輯學生資料    刪除學生資料    新增學生資料
        // 管 理 員  全部           全部            全部            全部
        // 輔導主任  全部           全部            全部            全部
        // 專輔教師  全部           不可            不可            不可
        // 班級導師  自己班學生     自己班學生       不可            不可
        // 班級學生  自己           自己(限制時程內) 不可            不可
        $check_year    = !empty($school_year) ? (int) $school_year : (int) self::get_school_year();
        $is_adm        = !empty($_SESSION['scs_adm']);
        $is_counselor  = is_array($_SESSION['counselor'] ?? null) && in_array($check_year, $_SESSION['counselor']);
        $is_tutor      = is_array($_SESSION['tutor'] ?? null) && in_array($check_year, $_SESSION['tutor']);
        $tea_class_arr = is_array($_SESSION['tea_class_arr'] ?? null) ? $_SESSION['tea_class_arr'] : [];
        $session_stu   = !empty($_SESSION['stu_id']) ? (int) $_SESSION['stu_id'] : 0;

        switch ($kind) {
            case 'index':
                if ($is_adm || (!empty($school_year) && ($is_counselor || $is_tutor))) {
                    return true;
                } elseif (!empty($tea_class_arr)) {
                    if (in_array("{$school_year}-{$stu_grade}-{$stu_class}", $tea_class_arr)) {
                        return true;
                    }
                }
                break;

            case 'show':
                if ($is_adm || $is_counselor || $is_tutor) {
                    return true;
                } elseif (!empty($tea_class_arr)) {
                    $stu = (array) Scs_general::get($stu_id);
                    foreach ($stu as $student) {
                        if (in_array($student['grade_class'], $tea_class_arr)) {
                            return true;
                        }
                    }
                } elseif ($session_stu && $session_stu === (int) $stu_id) {
                    return true;
                }
                break;

            case 'create':
                if ($is_adm || $is_counselor) {
                    return true;
                } elseif (!empty($tea_class_arr)) {
                    $stu = (array) Scs_general::get($stu_id);
                    foreach ($stu as $student) {
                        if (in_array($student['grade_class'], $tea_class_arr)) {
                            return true;
                        }
                    }
                } elseif ($session_stu && $session_stu === (int) $stu_id && self::stu_edit_able()) {
                    return true;
                }
                break;

            case 'update':
                if ($is_adm || $is_counselor) {
                    return true;
                } elseif (!empty($tea_class_arr)) {
                    $stu = (array) Scs_general::get($stu_id);
                    foreach ($stu as $student) {
                        if (in_array($student['grade_class'], $tea_class_arr)) {
                            return true;
                        }
                    }
                } elseif ($session_stu && $session_stu === (int) $stu_id && self::stu_edit_able()) {
                    return true;
                }
                break;

            case 'destroy':
                if ($is_adm || $is_counselor) {
                    return true;
                }
                break;
        }

        if ($mode == 'return') {
            return false;
        } else {
            redirect_header(self::safe_referer('index.php'), 3, _TAD_PERMISSION_DENIED);
        }

    }
    // 檢查是否有輔導權限
    public static function chk_consult_power($file, $line, $kind = '', $stu_id = '', $consult_id = '', $consult_uid = '', $mode = '')
    {
        global $xoopsUser;
        //             新增輔導紀錄     觀看輔導紀錄
        // 管 理 員     不可               不可
        // 輔導主任     任一學生            任一學生/導師.專輔紀錄
        // 專輔教師     任一學生            自己個案紀錄/導師紀錄
        // 班級導師     自己班學生          自己班學生/自己的紀錄
        // 班級學生     不可                不可

        $is_adm        = !empty($_SESSION['scs_adm']);
        $is_counselor  = !empty($_SESSION['counselor']);
        $is_tutor      = !empty($_SESSION['tutor']);
        $tea_class_arr = is_array($_SESSION['tea_class_arr'] ?? null) ? $_SESSION['tea_class_arr'] : [];
        $now_uid       = is_object($xoopsUser) ? (int) $xoopsUser->uid() : 0;

        switch ($kind) {
            // 觀看學生的輔導列表
            case 'index':
                if ($is_counselor || $is_tutor) {
                    return true;
                } elseif (!empty($tea_class_arr)) {
                    $stu = (array) Scs_general::get($stu_id);
                    foreach ($stu as $student) {
                        if (isset($student['grade_class']) && in_array($student['grade_class'], $tea_class_arr)) {
                            return true;
                        }
                    }
                }
                break;

            // 觀看輔導員輔導紀錄列表
            case 'counselor_index':
                if ($is_counselor) {
                    return true;
                } elseif ($is_tutor && $now_uid > 0) {
                    $consult = Scs_consult::get($consult_id);
                    if (!empty($consult) && (int) $consult['consult_uid'] === $now_uid) {
                        return true;
                    }
                }
                break;

            // 觀看某學生完整紀錄pdf
            case 'show':
                if ($is_counselor) {
                    return true;
                } elseif ($is_tutor && $now_uid > 0) {
                    $consult = Scs_consult::get($consult_id);
                    if (!empty($consult) && ((int) $consult['consult_uid'] === $now_uid || self::isTeacher('', $consult['consult_uid'], false))) {
                        return true;
                    }
                } elseif (!empty($tea_class_arr) && $now_uid > 0) {
                    $stu     = (array) Scs_general::get($stu_id);
                    $consult = Scs_consult::get($consult_id);
                    if (empty($consult)) {
                        break;
                    }

                    foreach ($stu as $student) {
                        if (isset($student['grade_class']) && in_array($student['grade_class'], $tea_class_arr)) {
                            if ((int) $consult['consult_uid'] === $now_uid) {
                                return true;
                            } else {
                                // 若之前的發布者是舊班導，那也可以看，但無法刪或編輯
                                if (self::isTeacher('', $consult['consult_uid'], false)) {
                                    return true;
                                }
                            }
                        }
                    }
                }
                break;

            case 'create':
                if ($is_counselor || $is_tutor) {
                    return true;
                } elseif (!empty($tea_class_arr)) {
                    $stu = (array) Scs_general::get($stu_id);
                    foreach ($stu as $student) {
                        if (isset($student['grade_class']) && in_array($student['grade_class'], $tea_class_arr)) {
                            return true;
                        }
                    }
                }
                break;

            case 'update':
                if ($is_counselor) {
                    return true;
                } elseif ($is_tutor && $now_uid > 0) {
                    $consult = Scs_consult::get($consult_id);
                    if (!empty($consult) && (int) $consult['consult_uid'] === $now_uid) {
                        return true;
                    }
                } elseif (!empty($tea_class_arr) && $now_uid > 0) {
                    $stu     = (array) Scs_general::get($stu_id);
                    $consult = Scs_consult::get($consult_id);
                    // 導師只能修改自己寫的紀錄，避免讀取或竄改輔導教師的紀錄
                    if (empty($consult) || (int) $consult['consult_uid'] !== $now_uid) {
                        break;
                    }
                    foreach ($stu as $student) {
                        if (isset($student['grade_class']) && in_array($student['grade_class'], $tea_class_arr)) {
                            return true;
                        }
                    }
                }
                break;

            // 觀看統計或報表界面
            case 'statistics':
                if ($is_counselor) {
                    return true;
                } elseif ($is_tutor && $now_uid > 0) {
                    if ((int) $consult_uid === $now_uid) {
                        return true;
                    }
                }
                break;

            // 下載某學生完整紀錄pdf
            case 'download':
                if ($is_counselor || $is_tutor) {
                    return true;
                } elseif (!empty($tea_class_arr)) {
                    $stu = (array) Scs_general::get($stu_id);
                    foreach ($stu as $student) {
                        if (isset($student['grade_class']) && in_array($student['grade_class'], $tea_class_arr)) {
                            return true;
                        }
                    }
                }
                break;

            case 'destroy':
                if ($is_adm || $is_counselor) {
                    return true;
                }
                break;

        }

        if ($mode == 'return') {
            return false;
        } else {
            redirect_header(self::safe_referer('index.php'), 3, _TAD_PERMISSION_DENIED);
        }

    }

    public static function stu_edit_able()
    {
        global $xoopsTpl;
        $TadDataCenter = new TadDataCenter('scs');
        $school_year   = Tools::get_school_year();
        $TadDataCenter->set_col('school_year_class', $school_year);
        $setup = $TadDataCenter->getData();
        $xoopsTpl->assign('setup', $setup);
        $now       = time();
        $start_str = $setup['stu_start_sign'][0] ?? '';
        $stop_str  = $setup['stu_stop_sign'][0] ?? '';
        $start     = $start_str !== '' ? strtotime($start_str) : false;
        $stop      = $stop_str !== '' ? strtotime($stop_str) : false;
        $edit_able = ($start !== false && $stop !== false && $now >= $start && $now <= $stop);
        $xoopsTpl->assign('edit_able', $edit_able);
        return $edit_able;
    }

    //取得學年度
    public static function get_school_year()
    {
        global $xoopsDB;
        // $sql = "select max(school_year) from `" . $xoopsDB->prefix("scs_general") . "`";
        // $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
        // list($school_year) = $xoopsDB->fetchRow($result);
        // if (empty($school_year)) {
        $y = date('Y');
        $m = date('n');
        if ($m >= 8) {
            $school_year = $y - 1911;
        } else {
            $school_year = $y - 1912;
        }
        // }
        return $school_year;
    }

    // 給選單用
    public static function menu_option($stu_id = '', $def_school_year = '', $def_stu_grade = '', $def_stu_class = '')
    {
        global $xoopsTpl, $xoopsDB;
        $stu_id          = (int) $stu_id;
        $def_school_year = (int) $def_school_year;
        $def_stu_grade   = (int) $def_stu_grade;
        $def_stu_class   = (int) $def_stu_class;
        $xoopsTpl->assign('stu_id', $stu_id);

        // 先給選單用的樣板變數預設值，避免樣板讀取未定義變數
        $empty_stu = ['stu_id' => '', 'stu_seat_no' => '', 'stu_name' => ''];
        $xoopsTpl->assign('stu_grade', '');
        $xoopsTpl->assign('stu_class', '');
        $xoopsTpl->assign('stu_class_arr', []);
        $xoopsTpl->assign('stu_arr', []);
        $xoopsTpl->assign('next', $empty_stu);
        $xoopsTpl->assign('previous', $empty_stu);

        $school_year = $def_school_year ? $def_school_year : self::get_school_year();
        $xoopsTpl->assign('school_year', $school_year);

        $and_stu_id = '';
        if ($stu_id) {
            $and_stu_id = "and `stu_id` = '{$stu_id}'";
        }

        $and_school_year = '';
        if (!$stu_id && $school_year) {
            $and_school_year = "and `school_year` = '{$school_year}'";
        }

        $and_stu_grade = '';
        if ($def_stu_grade) {
            $and_stu_grade = "and `stu_grade` = '{$def_stu_grade}'";
            $xoopsTpl->assign('stu_grade', $def_stu_grade);
        }

        $and_stu_class = '';
        if ($def_stu_class) {
            $and_stu_class = "and `stu_class` = '{$def_stu_class}'";
            $xoopsTpl->assign('stu_class', $def_stu_class);
        }

        $sql = "select * from `" . $xoopsDB->prefix("scs_general") . "`
        where 1 {$and_stu_id} {$and_school_year} {$and_stu_grade} {$and_stu_class} order by `stu_grade`, `stu_class`, `stu_seat_no`";

        $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
        $arr    = $school_year_to_grade    = [];
        while ($data = $xoopsDB->fetchArray($result)) {
            $g                            = $data['stu_grade'];
            $y                            = $data['school_year'];
            $arr[$g]                      = $data;
            $arr[$g]['favorite_subject']  = explode(';', (string) $data['favorite_subject']);
            $arr[$g]['difficult_subject'] = explode(';', (string) $data['difficult_subject']);
            $arr[$g]['expertise']         = explode(';', (string) $data['expertise']);
            $arr[$g]['interest']          = explode(';', (string) $data['interest']);
            $arr[$g]['grade_class']       = "{$y}-{$g}-{$data['stu_class']}";
            $school_year_to_grade[$y]     = $g;
        }

        $school_year_arr = self::get_general_data_arr('scs_general', 'school_year');
        $xoopsTpl->assign('school_year_arr', $school_year_arr);

        $condition['school_year'] = $school_year;
        $stu_grade_arr            = self::get_general_data_arr('scs_general', 'stu_grade', $condition);
        $xoopsTpl->assign('stu_grade_arr', $stu_grade_arr);

        $menu_stu_grade = $school_year_to_grade[$school_year] ?? '';

        if (!empty($menu_stu_grade)) {
            if ($stu_id) {
                $xoopsTpl->assign('stu_grade', $menu_stu_grade);
            }

            $condition['stu_grade'] = $menu_stu_grade;
            $stu_class_arr          = self::get_general_data_arr('scs_general', 'stu_class', $condition);
            $xoopsTpl->assign('stu_class_arr', $stu_class_arr);
        }

        if (!empty($arr[$menu_stu_grade]['stu_class'])) {
            if ($stu_id) {
                $xoopsTpl->assign('stu_class', $arr[$menu_stu_grade]['stu_class']);
            }

            $condition['stu_class'] = $arr[$menu_stu_grade]['stu_class'];
            $stu_arr                = Scs_general::get_general_stu_arr($condition);
            $xoopsTpl->assign('stu_arr', self::html_escape($stu_arr));
        }

        if ($stu_id) {
            $sql = "select stu_seat_no,school_year,stu_grade,stu_class from `" . $xoopsDB->prefix("scs_general") . "`
            where stu_id ='{$stu_id}' order by school_year desc limit 1";
            $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
            if ($row = $xoopsDB->fetchRow($result)) {
                list($stu_seat_no, $school_year, $stu_grade, $stu_class) = $row;
                $stu_seat_no = (int) $stu_seat_no;
                $school_year = (int) $school_year;
                $stu_grade   = (int) $stu_grade;
                $stu_class   = (int) $stu_class;
                $xoopsTpl->assign('stu_seat_no', $stu_seat_no);

                // 下一筆
                $sql = "select a.stu_id,a.stu_seat_no,b.stu_name from `" . $xoopsDB->prefix("scs_general") . "` as a
                join `" . $xoopsDB->prefix("scs_students") . "` as b on a.stu_id=b.stu_id
                where a.stu_seat_no > {$stu_seat_no} and a.school_year='{$school_year}' and a.stu_grade='{$stu_grade}' and a.stu_class='{$stu_class}'
                order by a.`stu_seat_no`  LIMIT 0,1";
                $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
                $next   = $xoopsDB->fetchArray($result);
                $xoopsTpl->assign('next', self::html_escape($next ?: $empty_stu));

                // 上一筆
                $sql = "select a.stu_id,a.stu_seat_no,b.stu_name from `" . $xoopsDB->prefix("scs_general") . "` as a
                join `" . $xoopsDB->prefix("scs_students") . "` as b on a.stu_id=b.stu_id
                where a.stu_seat_no < {$stu_seat_no} and a.school_year='{$school_year}' and a.stu_grade='{$stu_grade}' and a.stu_class='{$stu_class}'
                order by a.`stu_seat_no` DESC LIMIT 0,1";
                $result   = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
                $previous = $xoopsDB->fetchArray($result);
                $xoopsTpl->assign('previous', self::html_escape($previous ?: $empty_stu));
            }
        }
    }

    // 將偏好設定轉為陣列
    public static function get_config_arr($name = '', $col = '', $mode = 'assign')
    {
        global $xoopsTpl, $xoopsModuleConfig;

        $def_arr = explode(';', $xoopsModuleConfig[$name]);
        // $col = empty($col) ? $name : $col;
        // $db_arr = self::get_general_data_arr($table, $col);
        // $all_arr = array_merge($def_arr, $db_arr);
        $arr = array_unique($def_arr);

        if ($mode == 'return') {
            return $arr;
        } else {
            $xoopsTpl->assign($name . '_arr', $arr);
        }
    }

    //轉為民國
    public static function tw_birthday($birthday = '', $stu_id = '')
    {
        $parts = explode('-', (string) $birthday);
        if (count($parts) < 3) {
            return '';
        }
        list($y, $m, $d) = $parts;
        if (empty($y) || \is_numeric($y) === false) {
            return '';
        }

        $y = (int) $y - 1911;
        return "{$y}-{$m}-{$d}";
    }

    //取得某項陣列
    public static function get_general_data_arr($table = '', $col = 'school_year', $condition = [])
    {
        global $xoopsDB;
        if (!preg_match('/^[A-Za-z0-9_]+$/', (string) $table) || !preg_match('/^[A-Za-z0-9_]+$/', (string) $col)) {
            return [];
        }
        $arr   = $where_condition   = $params   = [];
        $types = '';
        $where = '';
        if ($condition) {
            foreach ($condition as $k => $v) {
                if (!preg_match('/^[A-Za-z0-9_]+$/', (string) $k)) {
                    return [];
                }
                $where_condition[] = "`{$k}`=?";
                $types .= is_int($v) ? 'i' : 's';
                $params[] = $v;
            }
            $where = 'WHERE ' . implode(' AND ', $where_condition);
        }
        $sql    = 'SELECT `' . $col . '` FROM `' . $xoopsDB->prefix($table) . "` {$where} GROUP BY `" . $col . '` ORDER BY `' . $col . '`';
        $result = $condition ? Utility::query($sql, $types, $params) : Utility::query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
        while (list($data) = $xoopsDB->fetchRow($result)) {
            if (empty($data)) {
                continue;
            }
            if (strpos($data, ';') !== false) {
                $opt_arr = explode(';', $data);
                foreach ($opt_arr as $opt) {
                    $arr[] = $opt;
                }
            } else {
                $arr[] = $data;
            }

        }
        return $arr;
    }

    // public static function get_general_data_arr($table = '', $col = 'school_year', $condition = [])
    // {
    //     global $xoopsDB;
    //     $arr   = $where_condition   = [];
    //     $where = "";
    //     if ($condition) {
    //         foreach ($condition as $k => $v) {
    //             $where_condition[] = "`{$k}`='{$v}'";
    //         }
    //         $where = "where " . implode(' and ', $where_condition);
    //     }
    //     $sql    = "select `{$col}` from `" . $xoopsDB->prefix($table) . "` $where group by `{$col}` order by `{$col}`";
    //     $result = $xoopsDB->query($sql) or Utility::web_error($sql, __FILE__, __LINE__);
    //     while (list($data) = $xoopsDB->fetchRow($result)) {
    //         if (empty($data)) {
    //             continue;
    //         }
    //         if (strpos($data, ';') !== false) {
    //             $opt_arr = explode(';', $data);
    //             foreach ($opt_arr as $opt) {
    //                 $arr[] = $opt;
    //             }
    //         } else {
    //             $arr[] = $data;
    //         }

    //     }
    //     return $arr;
    // }

    // 將陣列（可多層）中的字串轉為 HTML 安全字串，供模板輸出用
    public static function html_escape($data)
    {
        if (is_array($data)) {
            foreach ($data as $k => $v) {
                $data[$k] = self::html_escape($v);
            }
            return $data;
        }
        if (is_string($data)) {
            return htmlspecialchars($data, ENT_QUOTES, _CHARSET);
        }
        return $data;
    }

    // 檢查日期格式（YYYY-MM-DD），不合法傳回空字串
    public static function safe_date($date = '')
    {
        $date = (string) $date;
        return preg_match('/^[0-9]{4}-[0-9]{2}-[0-9]{2}$/', $date) ? $date : '';
    }

    public static function array_key_last($array)
    {
        if (!is_array($array) || empty($array)) {
            return null;
        }

        return array_keys($array)[count($array) - 1];
    }

    public static function array_key_first(array $arr)
    {
        foreach ($arr as $key => $unused) {
            return $key;
        }
        return null;
    }

    // 取得安全的站內來源網址，避免開放重導向與未定義 HTTP_REFERER
    public static function safe_referer($default = 'index.php')
    {
        $referer = $_SERVER['HTTP_REFERER'] ?? '';
        if ($referer !== '' && defined('XOOPS_URL') && strpos($referer, XOOPS_URL) === 0) {
            return $referer;
        }
        return $default;
    }

    // 檢查是否已安裝並啟用 tad_base 模組（提供 PhpSpreadsheet 等 PHP 8+ 工具庫）
    public static function has_tad_base()
    {
        $autoload = XOOPS_ROOT_PATH . '/modules/tad_base/vendor/autoload.php';
        if (!file_exists($autoload)) {
            return false;
        }
        if (function_exists('xoops_gethandler')) {
            $moduleHandler = xoops_gethandler('module');
            $tadBase       = is_object($moduleHandler) ? $moduleHandler->getByDirname('tad_base') : null;
            if (!is_object($tadBase) || !$tadBase->getVar('isactive')) {
                return false;
            }
        }
        return true;
    }

    // 載入 tad_base 的 PhpSpreadsheet 自動載入檔，若未安裝則導向並提醒
    public static function load_phpspreadsheet($redirect_url = 'index.php')
    {
        if (!self::has_tad_base()) {
            redirect_header(self::safe_referer($redirect_url), 5, '本功能需要安裝並啟用「tad_base（Tad Base 工具包）」模組，請通知管理員先行安裝。');
        }
        require_once XOOPS_ROOT_PATH . '/modules/tad_base/vendor/autoload.php';
    }

    // 若未安裝 tad_base，對管理者輸出 Bootstrap 5 提醒訊息
    public static function check_tad_base_notice($xoopsTpl = null)
    {
        global $xoopsUser;
        $is_adm = !empty($_SESSION['scs_adm']) || (is_object($xoopsUser) && $xoopsUser->isAdmin());
        $notice = '';
        if ($is_adm && !self::has_tad_base()) {
            $notice = '<div class="alert alert-warning" role="alert"><strong>提醒：</strong>本模組的 Excel 學籍匯入與報表匯出功能依賴 <strong>tad_base（Tad Base 工具包）</strong> 模組，目前尚未安裝或尚未啟用，請先安裝並啟用 <code>tad_base</code> 模組。</div>';
        }
        if (is_object($xoopsTpl) && method_exists($xoopsTpl, 'assign')) {
            $xoopsTpl->assign('tad_base_notice', $notice);
        }
        return $notice;
    }

    // 以 SweetAlert 確認後透過 POST 表單送出刪除請求（含 XOOPS CSRF Token）
    public static function render_delete_post_js($func_name, $action_url, $id_field, $extra_fields = [])
    {
        global $xoTheme;
        if (!is_object($xoTheme)) {
            return;
        }
        xoops_loadLanguage('main', 'tadtools');
        $title   = defined('_TAD_DEL_CONFIRM_TITLE') ? _TAD_DEL_CONFIRM_TITLE : '確定要刪除此資料？';
        $text    = defined('_TAD_DEL_CONFIRM_TEXT') ? _TAD_DEL_CONFIRM_TEXT : '刪除後資料將無法復原';
        $btn     = defined('_TAD_DEL_CONFIRM_BTN') ? _TAD_DEL_CONFIRM_BTN : '確定刪除';
        $token   = $GLOBALS['xoopsSecurity']->createToken();
        $fields  = array_merge($extra_fields, ['XOOPS_TOKEN_REQUEST' => $token]);

        $xoTheme->addStylesheet('modules/tadtools/sweet-alert/sweet-alert.css');
        $xoTheme->addScript('modules/tadtools/sweet-alert/sweet-alert.js');

        $action_js = json_encode((string) $action_url, JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE);
        $id_js     = json_encode((string) $id_field, JSON_UNESCAPED_UNICODE);
        $fields_js = json_encode($fields, JSON_UNESCAPED_UNICODE);
        $title_js  = json_encode($title, JSON_UNESCAPED_UNICODE);
        $text_js   = json_encode($text, JSON_UNESCAPED_UNICODE);
        $btn_js    = json_encode($btn, JSON_UNESCAPED_UNICODE);

        $xoTheme->addScript('', null, "
        function {$func_name}(targetId){
            swal({
                title: {$title_js},
                text: {$text_js},
                type: 'warning',
                showCancelButton: true,
                confirmButtonColor: '#DD6B55',
                confirmButtonText: {$btn_js},
                closeOnConfirm: false,
                allowOutsideClick: true
            }, function(){
                var form = document.createElement('form');
                form.method = 'POST';
                form.action = {$action_js};
                var fields = {$fields_js};
                fields[{$id_js}] = targetId;
                Object.keys(fields).forEach(function(k){
                    var input = document.createElement('input');
                    input.type = 'hidden';
                    input.name = k;
                    input.value = fields[k];
                    form.appendChild(input);
                });
                document.body.appendChild(form);
                form.submit();
            });
        }
        ");
    }
}
