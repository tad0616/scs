<h2  class="scs">匯入臺南市學籍系統 Excel（國小版）</h2>
<div class="row">
    <div class="col-md-6">
        <ol>
            <li style="line-height:1.5em;">請從臺南市國小學籍子系統匯出學生資料（如右圖），下載後請另存成xlsx格式</li>
            <li style="line-height:1.5em;">欄位需和<a href="../demo_es.xlsx">範例檔</a>一致<span class="text-danger">（請勿刪除或清空「XX國民小學全校學生名冊」那一行，會導致匯入失敗！）</span></li>
            <li style="line-height:1.5em;">每學年都要匯入一次</li>
            <li style="line-height:1.5em;">可匯入多次，同一個學年的話會以後面匯入的資料蓋掉前面的資料</li>
            <li style="line-height:1.5em;">若有罕見字（如：𧛟）導致匯入錯誤，可<a href="https://www.online-toolz.com/tools/unicode-html-entities-convertor.php" target="_blank" rel="noopener noreferrer">透過此工具將罕見字轉為特殊碼（另開新視窗）</a>，並修改Excel檔內容（如：<img src="../images/html_unicode.png" alt="罕見字轉碼範例">）再匯入。</li>
        </ol>
        <br>

        <form action="import_es.php" method="post" enctype="multipart/form-data">
            <div class="row mb-3 custom-gutter">
                <label for="school_year" class="col-md-2 col-form-label">
                    學年度
                </label>
                <div class="col-md-4">
                    <input type="text" name="school_year" id="school_year" class="form-control validate[required]" value="<{$school_year|default:''}>" placeholder="請設定學年度">
                </div>
                <span class="col-md-2 col-form-label">
                    學期
                </span>
                <div class="col-md-4">
                    <div class="form-check form-check-inline">
                        <label class="form-check-label">
                            <input class="form-check-input" type="radio" name="semester" value="1" <{if $semester|default:''!='2'}>checked<{/if}>>
                            1
                        </label>
                    </div>
                    <div class="form-check form-check-inline">
                        <label class="form-check-label">
                            <input class="form-check-input" type="radio" name="semester" value="2" <{if $semester|default:''=='2'}>checked<{/if}>>
                            2
                        </label>
                    </div>
                </div>
            </div>

            <div class="row mb-3 custom-gutter">
                <span class="col-md-2 col-form-label">
                    匯入模式
                </span>
                <div class="col-md-10">
                    <div class="form-check">
                        <label class="form-check-label">
                            <input type="radio" class="form-check-input" name="mode" id="scs_import_excel_es" value="scs_import_excel">
                            預覽後再匯入（適合量小，約1000人以下）
                        </label>
                    </div>
                    <div class="form-check">
                        <label class="form-check-label">
                            <input type="radio" class="form-check-input" name="mode" id="scs_import_to_db_es" value="scs_import_to_db_es" checked>
                            直接匯入（適合量大，約1000人以上）
                        </label>
                    </div>
                </div>
            </div>


            <!--請選擇 xlsx 檔-->
            <div class="row mb-3 custom-gutter">
                <label for="userfile" class="col-md-2 col-form-label">
                    請選擇 xlsx 檔
                </label>
                <div class="col-md-10">
                    <input type="file" name="userfile" id="userfile" class="form-control validate[required]" placeholder="請選擇 xlsx 檔" accept=".xlsx">
                </div>
            </div>
            <{$token_form|default:''}>
            <input type="hidden" name="op" value="scs_import_excel_es">
            <button type="submit" class="btn btn-primary">匯入</button>
        </form>
    </div>
    <div class="col-md-6">
        <img src="../images/export_es.png" alt="從臺南市國小學籍子系統匯出學生資料" class="img-fluid">
    </div>
</div>