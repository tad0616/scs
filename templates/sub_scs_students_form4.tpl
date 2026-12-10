<h4>自傳</h4>
<div class="alert alert-success">
    <div class="row mb-3 custom-gutter">
        <label for="understand" class="col-md-3 col-form-label text-md-end control-label">
            家中最理解我的人是：
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_autobiography][understand]" id="understand" class="form-control " value="<{$student.stu_autobiography.understand|default:''}>" placeholder="">
        </div>
        <label for="understand_reason" class="col-md-1 col-form-label text-md-end control-label">
            因為
        </label>
        <div class="col-md-6">
            <input type="text" name="scs_students[stu_autobiography][understand_reason]" id="understand_reason" class="form-control " value="<{$student.stu_autobiography.understand_reason|default:''}>" placeholder="原因">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="homework" class="col-md-3 col-form-label text-md-end control-label">
            家中指導我做功課的人是：
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_autobiography][homework]" id="homework" class="form-control " value="<{$student.stu_autobiography.homework|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="afraid" class="col-md-3 col-form-label text-md-end control-label">
            我在家中最怕的人是：
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_autobiography][afraid]" id="afraid" class="form-control " value="<{$student.stu_autobiography.afraid|default:''}>" placeholder="">
        </div>
        <label for="afraid_reason" class="col-md-1 col-form-label text-md-end control-label">
            因為
        </label>
        <div class="col-md-6">
            <input type="text" name="scs_students[stu_autobiography][afraid_reason]" id="afraid_reason" class="form-control " value="<{$student.stu_autobiography.afraid_reason|default:''}>" placeholder="原因">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="advantage" class="col-md-3 col-form-label text-md-end control-label">
            我覺得我家的優點是：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][advantage]" id="advantage" class="form-control " value="<{$student.stu_autobiography.advantage|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="disadvantage" class="col-md-3 col-form-label text-md-end control-label">
            我覺得我家的缺點是：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][disadvantage]" id="disadvantage" class="form-control " value="<{$student.stu_autobiography.disadvantage|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="friend" class="col-md-3 col-form-label text-md-end control-label">
            我最要好的朋友是：
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_autobiography][friend]" id="friend" class="form-control " value="<{$student.stu_autobiography.friend|default:''}>" placeholder="">
        </div>
        <label for="friend_reason" class="col-md-2 col-form-label text-md-end control-label">
            他是怎樣的人？
        </label>
        <div class="col-md-5">
            <input type="text" name="scs_students[stu_autobiography][friend_reason]" id="friend_reason" class="form-control " value="<{$student.stu_autobiography.friend_reason|default:''}>" placeholder="請描述">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="teacher" class="col-md-3 col-form-label text-md-end control-label">
            我最喜歡的國小老師是：
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_autobiography][teacher]" id="teacher" class="form-control " value="<{$student.stu_autobiography.teacher|default:''}>" placeholder="">
        </div>
        <label for="teacher_reason" class="col-md-2 col-form-label text-md-end control-label">
            他是怎樣的人？
        </label>
        <div class="col-md-5">
            <input type="text" name="scs_students[stu_autobiography][teacher_reason]" id="teacher_reason" class="form-control " value="<{$student.stu_autobiography.teacher_reason|default:''}>" placeholder="請描述">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="impression" class="col-md-3 col-form-label text-md-end control-label">
            小學老師或同學常說我是：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][impression]" id="impression" class="form-control " value="<{$student.stu_autobiography.impression|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="position" class="col-md-3 col-form-label text-md-end control-label">
            小學時我曾在班上擔任過的職務有：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][position]" id="position" class="form-control " value="<{$student.stu_autobiography.position|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="award" class="col-md-3 col-form-label text-md-end control-label">
            我在小學得過的獎有：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][award]" id="award" class="form-control " value="<{$student.stu_autobiography.award|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="iq" class="col-md-3 col-form-label text-md-end control-label">
            我國小畢業時的智育成績是：
        </label>
        <div class="col-md-3">
            <input type="text" name="scs_students[stu_autobiography][iq]" id="iq" class="form-control " value="<{$student.stu_autobiography.iq|default:''}>" placeholder="">
        </div>
        <label for="eq" class="col-md-3 col-form-label text-md-end control-label">
            我國小畢業時的德育成績是：
        </label>
        <div class="col-md-3">
            <input type="text" name="scs_students[stu_autobiography][eq]" id="eq" class="form-control " value="<{$student.stu_autobiography.eq|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="satisfaction" class="col-md-3 col-form-label text-md-end control-label">
            我覺得自己的過去最滿意的是：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][satisfaction]" id="satisfaction" class="form-control " value="<{$student.stu_autobiography.satisfaction|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="failure" class="col-md-3 col-form-label text-md-end control-label">
            我覺得自己的過去最失敗的是：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][failure]" id="failure" class="form-control " value="<{$student.stu_autobiography.failure|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="like" class="col-md-3 col-form-label text-md-end control-label">
            我最喜歡做的事是：
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_autobiography][like]" id="like" class="form-control " value="<{$student.stu_autobiography.like|default:''}>" placeholder="">
        </div>
        <label for="like_reason" class="col-md-1 col-form-label text-md-end control-label">
            因為
        </label>
        <div class="col-md-6">
            <input type="text" name="scs_students[stu_autobiography][like_reason]" id="like_reason" class="form-control " value="<{$student.stu_autobiography.like_reason|default:''}>" placeholder="原因">
        </div>
    </div>


    <div class="row mb-3 custom-gutter">
        <label for="dislike" class="col-md-3 col-form-label text-md-end control-label">
            我最不喜歡做的事是：
        </label>
        <div class="col-md-2">
            <input type="text" name="scs_students[stu_autobiography][dislike]" id="dislike" class="form-control " value="<{$student.stu_autobiography.dislike|default:''}>" placeholder="">
        </div>
        <label for="dislike_reason" class="col-md-1 col-form-label text-md-end control-label">
            因為
        </label>
        <div class="col-md-6">
            <input type="text" name="scs_students[stu_autobiography][dislike_reason]" id="dislike_reason" class="form-control " value="<{$student.stu_autobiography.dislike_reason|default:''}>" placeholder="原因">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="leisure" class="col-md-3 col-form-label text-md-end control-label">
            我排遣休閒時間的方法是：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][leisure]" id="leisure" class="form-control " value="<{$student.stu_autobiography.leisure|default:''}>" placeholder="">
        </div>
    </div>

    <div class="row mb-3 custom-gutter">
        <label for="memorable" class="col-md-3 col-form-label text-md-end control-label">
            我最難忘的一件事是：
        </label>
        <div class="col-md-9">
            <input type="text" name="scs_students[stu_autobiography][memorable]" id="memorable" class="form-control " value="<{$student.stu_autobiography.memorable|default:''}>" placeholder="">
        </div>
    </div>

</div>