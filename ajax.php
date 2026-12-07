<?php
use Xmf\Request;
use XoopsModules\Scs\Scs_general;
use XoopsModules\Scs\Tools;
use XoopsModules\Tadtools\Utility;

include_once '../../mainfile.php';
include_once 'header.php';

if (!is_object($xoopsUser) || (empty($_SESSION['scs_adm']) && empty($_SESSION['counselor']) && empty($_SESSION['tutor']) && empty($_SESSION['tea_class_arr']))) {
    http_response_code(403);
    exit;
}

$op = Request::getString('op');
$school_year = Request::getInt('school_year');
$stu_grade = Request::getInt('stu_grade');
$stu_class = Request::getInt('stu_class');
$stu_id = Request::getInt('stu_id');
$isFullYearAccess = static function () use ($school_year): bool {
    if (!empty($_SESSION['scs_adm'])) {
        return true;
    }
    if ($school_year > 0) {
        if (is_array($_SESSION['counselor'] ?? null) && in_array($school_year, $_SESSION['counselor'])) {
            return true;
        }
        if (is_array($_SESSION['tutor'] ?? null) && in_array($school_year, $_SESSION['tutor'])) {
            return true;
        }
    }
    return false;
};
$getTeacherAllowedClasses = static function () use ($school_year): array {
    $allowed = [];
    if (!is_array($_SESSION['tea_class_arr'] ?? null)) {
        return $allowed;
    }
    foreach ($_SESSION['tea_class_arr'] as $class_str) {
        if (strpos((string) $class_str, '-') === false) {
            continue;
        }
        list($y, $g, $c) = array_map('intval', array_pad(explode('-', (string) $class_str, 3), 3, 0));
        if ($y === $school_year && $g > 0 && $c > 0) {
            $allowed[$g][$c] = $c;
        }
    }
    ksort($allowed);
    foreach ($allowed as &$classes) {
        ksort($classes);
    }
    unset($classes);
    return $allowed;
};
$checkClassAccess = static function () use ($school_year, $stu_grade, $stu_class): void {
    if (!Tools::chk_scs_power(__FILE__, __LINE__, 'index', '', $school_year, $stu_grade, $stu_class, 'return')) {
        http_response_code(403);
        exit;
    }
};

switch ($op) {
    case 'get_teachers':
        if (empty($_SESSION['scs_adm'])) {
            http_response_code(403);
            exit;
        }
        $all_teachers = [];
        foreach (Tools::get_school_teachers() as $uid => $teacher) {
            $all_teachers[] = ['label' => htmlspecialchars((string) $teacher['name'] . ' (' . $teacher['uname'] . ')', ENT_QUOTES, _CHARSET), 'value' => (int) $uid];
        }
        header('Content-Type: application/json; charset=UTF-8');
        echo json_encode($all_teachers, JSON_UNESCAPED_UNICODE);
        exit;
    case 'get_stu_grade_option':
        $option = '<option value="">請選擇年級</option>';
        if ($isFullYearAccess()) {
            $grades = Tools::get_general_data_arr('scs_general', 'stu_grade', ['school_year' => $school_year]);
        } else {
            $grades = array_keys($getTeacherAllowedClasses());
        }
        foreach ($grades as $val) {
            $option .= '<option value="' . (int) $val . '">' . (int) $val . '</option>';
        }
        die($option);
    case 'get_stu_class_option':
        $option = '<option value="">請選擇班級</option>';
        if ($isFullYearAccess()) {
            $classes = Tools::get_general_data_arr('scs_general', 'stu_class', ['school_year' => $school_year, 'stu_grade' => $stu_grade]);
        } else {
            $allowed = $getTeacherAllowedClasses();
            $classes = isset($allowed[$stu_grade]) ? array_values($allowed[$stu_grade]) : [];
        }
        foreach ($classes as $val) {
            $option .= '<option value="' . (int) $val . '">' . (int) $val . '</option>';
        }
        die($option);
    case 'get_stu_name_option':
        $checkClassAccess();
        $option = '<option value="">請選擇學生</option>';
        foreach (Scs_general::get_general_stu_arr(['school_year' => $school_year, 'stu_grade' => $stu_grade, 'stu_class' => $stu_class]) as $stu) {
            $selected = ((int) $stu['stu_id'] === $stu_id) ? 'selected' : '';
            $option .= '<option value="' . (int) $stu['stu_id'] . '" ' . $selected . '>' . htmlspecialchars((string) $stu['stu_name'], ENT_QUOTES, _CHARSET) . '</option>';
        }
        die($option);
}
