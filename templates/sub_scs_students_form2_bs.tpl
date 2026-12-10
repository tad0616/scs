
<h3 id="bs_zone">兄弟姊妹</h3>
<div id="new_form">
    <{foreach from=$brother_sister key=i item=bs}>
        <div class="alert alert-success alert-dismissible fade show">
            <button type="button" class="btn-close remove_me" data-bs-dismiss="alert" id="<{$i|default:''}>" aria-label="移除"></button>

            <div class="row mb-3 custom-gutter">
                <!--稱謂-->
                <label for="bs_relationship<{$i|default:''}>" class="col-md-1 col-form-label text-md-end control-label">
                    稱謂
                </label>
                <div class="col-md-2">
                    <select name="scs_brother_sister[bs_relationship][<{$i|default:''}>]" id="bs_relationship<{$i|default:''}>" class="form-control " size=1>
                        <{foreach from=$bs_relationship_arr key=k item=title}>
                            <option value="<{$title|default:''}>" <{if $bs.bs_relationship|default:'' == $title|default:''}>selected="selected"<{/if}>><{$title|default:''}></option>
                        <{/foreach}>
                    </select>
                </div>

                <!--姓名-->
                <label for="bs_name<{$i|default:''}>" class="col-md-1 col-form-label text-md-end control-label">
                    姓名
                </label>
                <div class="col-md-2">
                    <input type="text" name="scs_brother_sister[bs_name][<{$i|default:''}>]" id="bs_name<{$i|default:''}>" class="form-control" value="<{$bs.bs_name|default:''}>" placeholder="姓名">
                </div>

                <!--畢業（肄）學校-->
                <label for="bs_school<{$i|default:''}>" class="col-md-1 col-form-label text-md-end control-label">
                    畢業校
                </label>
                <div class="col-md-2">
                    <input type="text" name="scs_brother_sister[bs_school][<{$i|default:''}>]" id="bs_school<{$i|default:''}>" class="form-control" value="<{$bs.bs_school|default:''}>" placeholder="畢（肄）業學校">
                </div>

                <!--出生年次-->
                <label for="bs_year<{$i|default:''}>" class="col-md-1 col-form-label text-md-end control-label">
                    出生年
                </label>
                <div class="col-md-2">
                    <input type="text" name="scs_brother_sister[bs_year][<{$i|default:''}>]" id="bs_year<{$i|default:''}>" class="form-control " value="<{$bs.bs_year|default:''}>" placeholder="出生年">
                </div>
            </div>

            <!--備註-->
            <div class="row mb-3 custom-gutter">
                <label for="bs_note<{$i|default:''}>" class="col-md-1 col-form-label text-md-end control-label">
                    <{$smarty.const._MD_SCS_BS_NOTE}>
                </label>
                <div class="col-md-11">
                    <input type="text" name="scs_brother_sister[bs_note][<{$i|default:''}>]" id="bs_note<{$i|default:''}>" class="form-control " value="<{$bs.bs_note|default:''}>" placeholder="<{$smarty.const._MD_SCS_BS_NOTE}>">
                </div>
            </div>
        </div>
    <{/foreach}>
</div>

<!--表單樣板-->

<div style="display:none;">
    <div class="alert alert-success alert-dismissible fade show" id="form_data">
        <button type="button" class="btn-close" data-bs-dismiss="alert" id="remove_me" aria-label="移除"></button>
        <div class="row mb-3 custom-gutter">
            <!--稱謂-->
            <label for="bs_relationship" class="col-md-1 col-form-label text-md-end control-label">
                稱謂
            </label>
            <div class="col-md-2">
                <select data-name="scs_brother_sister[bs_relationship]" id="bs_relationship" class="form-control " size=1>
                    <{foreach from=$bs_relationship_arr key=k item=title}>
                        <option value="<{$title|default:''}>"><{$title|default:''}></option>
                    <{/foreach}>
                </select>
            </div>

            <!--姓名-->
            <label for="bs_name" class="col-md-1 col-form-label text-md-end control-label">
                姓名
            </label>
            <div class="col-md-2">
                <input type="text" data-name="scs_brother_sister[bs_name]" id="bs_name" class="form-control" value="" placeholder="姓名">
            </div>

            <!--畢業（肄）學校-->
            <label for="bs_school" class="col-md-1 col-form-label text-md-end control-label">
                畢業校
            </label>
            <div class="col-md-2">
                <input type="text" data-name="scs_brother_sister[bs_school]" id="bs_school" class="form-control" value="" placeholder="畢（肄）業學校">
            </div>

            <!--出生年次-->
            <label for="bs_year" class="col-md-1 col-form-label text-md-end control-label">
                出生年
            </label>
            <div class="col-md-2">
                <input type="text" data-name="scs_brother_sister[bs_year]" id="bs_year" class="form-control " value="" placeholder="出生年">
            </div>
        </div>

        <!--備註-->
        <div class="row mb-3 custom-gutter">
            <label for="bs_note" class="col-md-1 col-form-label text-md-end control-label">
                <{$smarty.const._MD_SCS_BS_NOTE}>
            </label>
            <div class="col-md-11">
                <input type="text" data-name="scs_brother_sister[bs_note]" id="bs_note" class="form-control " value="" placeholder="<{$smarty.const._MD_SCS_BS_NOTE}>">
            </div>
        </div>
    </div>
    <button type="button" class="btn btn-sm btn-danger" ><{$smarty.const._TAD_DEL}></button>
</div>

<div class="text-end">
    <a href="#bs_zone" id="add_form" class="btn btn-success">新增兄弟姊妹</a>
</div>

<script type="text/javascript">

    $(document).ready(function(){
        <{if $bs|default:false}>
            var form_index=<{$bs_max_index|default:0}>;
        <{else}>
            var form_index=0;
            form_index = clone_form(form_index);
        <{/if}>

        $("#add_form").click(function(){
            form_index = clone_form(form_index);
        });

        $(".remove_me").click(function(){
            $(this).closest("#form_data" + $(this).prop("id")).remove();
        });
    });



    function clone_form(form_index){

        form_index++;
        //複製表單
        $("#new_form").append($("#form_data").clone().prop("id","form_data" + form_index));

        $("#form_data" + form_index + "  input").each(function(){
            $(this).prop("name",$(this).data("name") + "[" + form_index+"]");
            $(this).prop("id",$(this).prop("id") + form_index);
            $(this).data("id", form_index);
        });

        $("#form_data" + form_index + "  select").each(function(){
            $(this).prop("name",$(this).data("name") + "[" + form_index+"]");
            $(this).prop("id",$(this).prop("id") + form_index);
            $(this).data("id", form_index);
        });

        // 複製後同步更新 label 的 for，對應改名後的欄位 id
        $("#form_data" + form_index + " label[for]").each(function(){
            $(this).attr("for", $(this).attr("for") + form_index);
        });

        // 只改有 id 的元素，避免無 id 的 div 被設成重複的數字 id；移除鈕也一併改名
        $("#form_data" + form_index + " div[id], #form_data" + form_index + " button[id]").each(function(){
            $(this).prop("id",$(this).prop("id") + form_index);
        });

        $("#remove_me" + form_index).click(function(){
            $(this).closest("#form_data" + form_index).remove();
        });

        return form_index;
    }

</script>