
<h4>升學意願（不升學者免填）</h4>
<div class="alert alert-info">
    <textarea aria-label="升學意願（不升學者免填）" name="scs_students[post_graduation_plan][further_education]" id="further_education" class="form-control"><{$student.post_graduation_plan.further_education|default:''}></textarea>
</div>

<h4>就業意願（升學者免填）</h4>
<div class="alert alert-success">
    <textarea aria-label="就業意願（升學者免填）" name="scs_students[post_graduation_plan][employment]" id="employment" class="form-control"><{$student.post_graduation_plan.employment|default:''}></textarea>
</div>

<h4>如未能升學希望參加職業訓練種類及地區</h4>
<div class="alert alert-info">
    <div class="row mb-3 custom-gutter">
        <label for="training_kind" class="col-md-2 col-form-label text-md-end control-label">
            職訓種類：
        </label>
        <div class="col-md-4">
            <input type="text" name="scs_students[post_graduation_plan][training_kind]" id="training_kind" class="form-control " value="<{$student.post_graduation_plan.training_kind|default:''}>" placeholder="職訓種類">
        </div>
        <label for="training_zone" class="col-md-2 col-form-label text-md-end control-label">
            受訓地區：
        </label>
        <div class="col-md-4">
            <input type="text" name="scs_students[post_graduation_plan][training_zone]" id="training_zone" class="form-control " value="<{$student.post_graduation_plan.training_zone|default:''}>" placeholder="受訓地區">
        </div>
    </div>
</div>

<h4>將來職業意願</h4>
<div class="alert alert-info">
    <div class="row mb-3 custom-gutter">
        <label for="job_kind" class="col-md-2 col-form-label text-md-end control-label">
            職業種類：
        </label>
        <div class="col-md-4">
            <input type="text" name="scs_students[post_graduation_plan][job_kind]" id="job_kind" class="form-control " value="<{$student.post_graduation_plan.job_kind|default:''}>" placeholder="職業種類">
        </div>
        <label for="job_zone" class="col-md-2 col-form-label text-md-end control-label">
            就業地區：
        </label>
        <div class="col-md-4">
            <input type="text" name="scs_students[post_graduation_plan][job_zone]" id="job_zone" class="form-control " value="<{$student.post_graduation_plan.job_zone|default:''}>" placeholder="就業地區">
        </div>
    </div>
</div>