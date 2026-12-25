; NIR セーブ・ロード画面・可変レイアウト対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[html left="0" top="0"]

<style>

.nir-save-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--nir-height,1280px);
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
}

.nir-save-header {
    position:absolute;
    top:25px;
    left:30px;
    width:660px;
    height:85px;
    display:flex;
    align-items:center;
    justify-content:center;
    font-size:36px;
    font-weight:bold;
}

.nir-save-back {
    position:absolute;
    left:0;
    width:65px;
    height:65px;
    border:none;
    border-radius:16px;
    background:#202D40;
    color:#EEEEEE;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
}

.nir-save-tabs {
    position:absolute;
    top:135px;
    left:30px;
    width:660px;
    display:flex;
    gap:15px;
}

.nir-save-tab {
    flex:1;
    height:72px;
    border:none;
    border-radius:16px;
    background:#202D40;
    color:#8D9BAE;
    font-size:28px;
    font-weight:bold;
    cursor:pointer;
}

.nir-save-tab-active {
    background:#344D75;
    color:#78A9FF;
}

.nir-save-scroll {
    position:absolute;
    top:235px;
    bottom:110px;
    left:0;
    width:720px;
    overflow-y:hidden;
    overflow-x:hidden;
    touch-action:manipulation;
    overscroll-behavior:contain;
}

.nir-save-card {
    margin:0;
    padding:14px 20px;
    min-height:0;
    box-sizing:border-box;
    display:flex;flex-direction:column;justify-content:center;
    border-radius:24px;
    background:#202D40;
}

.nir-save-slot-name {
    font-size:24px;
    font-weight:bold;
    color:#78A9FF;
    letter-spacing:2px;
}

.nir-save-player {
    margin-top:4px;
    font-size:28px;
    white-space:nowrap;overflow:hidden;text-overflow:ellipsis;
    font-weight:bold;
    overflow-wrap:anywhere;
}

.nir-save-game-time {
    margin-top:3px;
    font-size:23px;
    color:#AAB6C9;
}

.nir-save-date {
    margin-top:3px;
    font-size:20px;
    color:#8D9BAE;
}

.nir-save-empty {
    margin-top:20px;
    font-size:25px;
    color:#8D9BAE;
}

.nir-save-actions {
    display:flex;
    gap:15px;
    margin-top:8px;
}

.nir-save-action {
    flex:1;
    min-height:48px;
    padding:10px;
    border:none;
    border-radius:15px;
    background:#344D75;
    color:#78A9FF;
    font-size:25px;
    font-weight:bold;
    cursor:pointer;
}

.nir-save-action:disabled {
    opacity:0.4;
    cursor:default;
}

.nir-save-delete {
    width:75px;
    border:2px solid #526681;
    border-radius:15px;
    background:transparent;
    color:#8D9BAE;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
}

.nir-save-footer {
    position:absolute;
    bottom:25px;
    left:35px;
    width:650px;
    text-align:center;
    font-size:20px;
    line-height:1.5;
    color:#8D9BAE;
}

.nir-save-notice {
    display:none;
    position:absolute;
    top:50%;
    left:50%;
    width:468px;
    max-width:90%;
    transform:translate(-50%,-50%);
    padding:30px 24px;
    box-sizing:border-box;
    border-radius:26px;
    background:#293C54;
    border:2px solid #466382;
    color:#EEEEEE;
    text-align:center;
    font-size:35px;
    font-weight:600;
    z-index:1000;
    pointer-events:none;
    transition:transform 220ms ease, opacity 220ms ease;
    min-height:180px;
    flex-direction:column;
    gap:14px;
    align-items:center;
    justify-content:center;
}
.nir-save-notice-icon {
    width:60px;
    height:60px;
    color:#91D5AC;
}



.nir-save-overlay {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background:rgba(0,0,0,0.7);
    z-index:1000;
    pointer-events:auto;
}

.nir-save-confirm-panel {
    position:absolute;
    top:50%;
    left:40px;
    width:640px;
    transform:translateY(-50%);
    padding:35px;
    box-sizing:border-box;
    border-radius:26px;
    background:#202D40;
    pointer-events:auto;
}

.nir-save-confirm-title {
    font-size:34px;
    font-weight:bold;
}

.nir-save-confirm-text {
    margin-top:25px;
    font-size:26px;
    line-height:1.7;
    color:#AAB6C9;
    white-space:pre-wrap;
}

.nir-save-confirm-buttons {
    display:flex;
    align-items:center;
    justify-content:space-between;
    margin-top:35px;
    width:570px;
}

.nir-save-dialog-cancel {
    width:275px;
    height:76px;
    box-sizing:border-box;
    border-radius:16px;
    background:#2C3B50;
    color:#EEEEEE;
    font-size:25px;
    font-weight:bold;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
    pointer-events:auto;
}

.nir-save-dialog-confirm {
    width:275px;
    height:76px;
    box-sizing:border-box;
    border-radius:16px;
    background:#78A9FF;
    color:#141C29;
    font-size:25px;
    font-weight:bold;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
    pointer-events:auto;
}

.nir-save-list{position:absolute;inset:0 30px 70px;display:grid;grid-template-rows:repeat(3,minmax(0,1fr));gap:12px;}
.nir-save-pagination{position:absolute;bottom:5px;left:30px;width:660px;height:56px;display:flex;justify-content:center;gap:14px;}
.nir-save-pagination button{width:66px;border:1px solid #526681;border-radius:12px;background:#202D40;color:#eee;font-size:28px;}
.nir-save-pagination button.active{background:#344D75;color:#78A9FF;}
.nir-save-pagination button:disabled{opacity:.35;}
</style>

<div class="nir-save-page" data-nir-responsive="save">

    <div class="nir-save-header">

        <button class="nir-save-back">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                <path d="M15 5L8 12L15 19"/>

            </svg>

        </button>

        ゲームデータ

    </div>

    <div class="nir-save-tabs">

        <button class="nir-save-tab" data-mode="save">セーブ</button>

        <button class="nir-save-tab" data-mode="load">ロード</button>

    </div>

    <div class="nir-save-scroll">

        <div class="nir-save-list"></div><div class="nir-save-pagination"></div>

    </div>

    <div class="nir-save-footer">

        <div class="nir-save-exit-actions" style="display:none;gap:12px;margin-bottom:12px;"><button class="nir-save-exit-title nir-save-action">タイトルへ</button></div>
        セーブデータはこの端末のブラウザに保存されます。

    </div>

    <div class="nir-save-notice"><svg class="nir-save-notice-icon" viewBox="0 0 48 48" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round"><circle cx="24" cy="24" r="20"/><path d="M14 24 L21 31 L34 17"/></svg><span class="nir-save-notice-text"></span></div>

    <div class="nir-save-overlay">

        <div class="nir-save-confirm-panel">

            <div class="nir-save-confirm-title"></div>

            <div class="nir-save-confirm-text"></div>

            <button class="nir-save-confirm-exit-save nir-save-action" style="display:none;margin-top:20px;width:100%;">セーブして戻る</button>
            <div class="nir-save-confirm-buttons">

                <div class="nir-save-dialog-cancel">キャンセル</div>

                <div class="nir-save-dialog-confirm">確定</div>

            </div>

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var manager = kag.nirSave;

    var fromTitle =
        ["mypage","kozin","realworld","home","talk"].indexOf(kag.nirSaveOrigin) === -1;

    var mode = fromTitle ? "load" : "save";
    var exitAfterSave=false;
    var slotPage=0;

    var active = true;

    var noticeTimer = null;

    var confirmAction = null;

    var page = $(".nir-save-page");

    var overlay = page.find(".nir-save-overlay");

    var cancelButton =
        page.find(".nir-save-dialog-cancel");

    var confirmButton =
        page.find(".nir-save-dialog-confirm");

    // 画面移動

    function jump(storage) {

        if (!active) return;

        active = false;

        clearTimeout(noticeTimer);

        confirmAction = null;
        page.find(".nir-save-confirm-exit-save").hide();

        overlay.hide();

        kag.ftag.startTag("jump",{
            storage:storage
        });

    }

    // 通知表示

    function hideNotice() {
        clearTimeout(noticeTimer);
        var notice = page.find(".nir-save-notice");
        notice.css({transform:"translate(-50%,-50%) scale(0.96)",opacity:0});
        noticeTimer = setTimeout(function() { notice.hide(); },220);
    }


    function showNotice(message) {
        clearTimeout(noticeTimer);
        var notice = page.find(".nir-save-notice");
        notice.find(".nir-save-notice-text").text(message);
        notice.find(".nir-save-notice-icon").toggle(message === "セーブしました");
        notice.css({display:"flex",transform:"translate(-50%,-50%) scale(0.96)",opacity:0});
        if (notice[0]) void notice[0].offsetHeight;
        notice.css({transform:"translate(-50%,-50%) scale(1)",opacity:1});
        noticeTimer = setTimeout(function() {
            if (!active || !page.closest("body").length) return;
            hideNotice();
        }, message.indexOf("失敗") >= 0 || message.indexOf("読み込めません") >= 0 ? 3000 : 1200);
    }

    // 確認ダイアログ

    function ask(title,message,button,action) {

        if (!active) return;

        confirmAction = action;
        page.find(".nir-save-confirm-exit-save").hide();

        page.find(".nir-save-confirm-title")
            .text(title);

        page.find(".nir-save-confirm-text")
            .text(message);

        confirmButton.text(button);

        overlay.show();

    }

    function closeConfirm() {

        confirmAction = null;
        page.find(".nir-save-confirm-exit-save").hide();

        overlay.hide();

    }

    // ダイアログのクリック処理

    overlay.on("click",function(e) {

        e.stopPropagation();

    });

    cancelButton.on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        NIRAudio.select();
        closeConfirm();

    });

    confirmButton.on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        if (!active || !confirmAction) return;

        var action = confirmAction;

        closeConfirm();

        action();

    });

    // ゲーム内日時

    function formatGameTime(time) {

        if (!time) return "日時不明";

        var weekdays = [
            "水曜日",
            "木曜日",
            "金曜日",
            "土曜日",
            "日曜日",
            "月曜日",
            "火曜日"
        ];

        var weekday =
            weekdays[(time.day - 1) % 7] || "";

        return String(time.hour).padStart(2,"0") +
            ":" +
            String(time.minute).padStart(2,"0");

    }

    // 現実の保存日時

    function formatSavedAt(timestamp) {

        var date = new Date(timestamp);

        if (isNaN(date.getTime())) {

            return "日時不明";

        }

        return date.getFullYear() + "/" +

            String(date.getMonth() + 1)
                .padStart(2,"0") + "/" +

            String(date.getDate())
                .padStart(2,"0") + " " +

            String(date.getHours())
                .padStart(2,"0") + ":" +

            String(date.getMinutes())
                .padStart(2,"0");

    }

    // セーブ実行

    function executeSave(slot) {

        if (!active || fromTitle) return;

        if (manager.save(slot)) {
            NIRAudio.short('next');

            if(exitAfterSave){jump("title.ks");return;}
            renderSlots();

            showNotice("セーブしました");

        } else {

            showNotice("セーブに失敗しました");

        }

    }

    // ロード実行

    function executeLoad(slot) {

        if (!active) return;

        if (manager.load(slot)) {
            NIRAudio.start();NIRAudio.stopTitle();

            jump(kag.nirLoadedPage || "home.ks");

        } else {

            showNotice("ロードに失敗しました");

        }

    }

    // 削除実行

    function executeDelete(slot) {

        if (!active) return;

        if (manager.removeSlot(slot)) {

            renderSlots();

            showNotice("データを削除しました");

        } else {

            showNotice("削除に失敗しました");

        }

    }

    // スロット表示

    function renderSlots() {

        var list = page.find(".nir-save-list");

        list.empty();

        var slots = ["auto"];

        for (
            var i = 1;
            i <= manager.manualSlots;
            i++
        ) {

            slots.push(i);

        }

        var pages=Math.ceil(slots.length/3);
        var nav=page.find(".nir-save-pagination").empty();
        function navButton(label,target,disabled,selected){
            $("<button type='button'>").text(label).prop("disabled",disabled).toggleClass("active",selected).on("click",function(e){e.stopPropagation();if(target===slotPage)return;NIRAudio.short('tap');slotPage=target;renderSlots();}).appendTo(nav);
        }
        navButton("‹",slotPage-1,slotPage===0,false);
        for(var n=0;n<pages;n++)navButton(n+1,n,false,n===slotPage);
        navButton("›",slotPage+1,slotPage===pages-1,false);
        slots.slice(slotPage*3,slotPage*3+3).forEach(function(slot) {

            var data = manager.getSlot(slot);

            var readError = manager.getLastError();

            var isAuto = slot === "auto";

            var label = isAuto
                ? "オートセーブ"
                : "SLOT " +
                    String(slot).padStart(2,"0");

            var card = $("<div>")
                .addClass("nir-save-card");

            card.append(

                $("<div>")
                    .addClass("nir-save-slot-name")
                    .text(label)

            );

            if (data) {

                card.append(

                    $("<div>")
                        .addClass("nir-save-player")
                        .text(data.playerName)

                );

                card.append(

                    $("<div>")
                        .addClass("nir-save-game-time")
                        .text(
                            formatGameTime(
                                data.gameTime
                            )
                        )

                );

                card.append(

                    $("<div>")
                        .addClass("nir-save-date")
                        .text(
                            "保存日時：" +
                            formatSavedAt(data.savedAt)
                        )

                );

            } else {

                card.append(

                    $("<div>")
                        .addClass("nir-save-empty")
                        .text(
                            readError
                                ? "データを読み込めません"
                                : "データがありません"
                        )

                );

            }

            var actions = $("<div>")
                .addClass("nir-save-actions");

            // セーブモード

            if (mode === "save" && !isAuto) {

                var saveButton = $("<button>")
                    .addClass("nir-save-action")
                    .text(
                        data || readError
                            ? "上書き保存"
                            : "保存する"
                    );

                saveButton.on("click",function(e) {

                    e.stopPropagation();

                    if (data || readError) {

                        ask(

                            "上書き保存",

                            label +
                            "のデータを上書きしますか？",

                            "保存する",

                            function() {

                                executeSave(slot);

                            }

                        );

                    } else {

                        ask(
                            "セーブの確認",
                            label + "に保存しますか？",
                            "保存する",
                            function() {
                                executeSave(slot);
                            }
                        );

                    }

                });

                actions.append(saveButton);

            }

            // ロードモード

            if (mode === "load") {

                var loadButton = $("<button>")
                    .addClass("nir-save-action")
                    .text("ロードする")
                    .prop("disabled",!data);

                loadButton.on("click",function(e) {

                    e.stopPropagation();

                    if (!data) return;

                    ask(

                        "ロード",

                        fromTitle
                            ? label +
                              "からゲームを再開しますか？"
                            : "保存されていない現在の進行状況は失われます。ロードしますか？",

                        "ロードする",

                        function() {

                            executeLoad(slot);

                        }

                    );

                });

                actions.append(loadButton);

            }

            // オートセーブ枠

            if (mode === "save" && isAuto) {

                actions.append(

                    $("<div>").css({

                        color:"#8D9BAE",

                        fontSize:"21px"

                    }).text("自動保存専用スロット")

                );

            }

            // 削除ボタン

            if (data || readError) {

                var deleteButton = $(`

                    <button class="nir-save-delete">

                        <svg width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                            <path d="M3 6h18"/>

                            <path d="M8 6V3h8v3"/>

                            <path d="M5 6l1 15h12l1-15"/>

                            <path d="M10 10v7M14 10v7"/>

                        </svg>

                    </button>

                `);

                deleteButton.on("click",function(e) {

                    e.stopPropagation();

                    ask(

                        "データ削除",

                        label +
                        "のデータを削除しますか？\n削除したデータは復元できません。",

                        "削除する",

                        function() {

                            executeDelete(slot);

                        }

                    );

                });

                actions.append(deleteButton);

            }

            card.append(actions);

            list.append(card);

        });

    }

    // モード切り替え

    function showMode(nextMode) {

        if (fromTitle && nextMode === "save") {

            return;

        }

        mode = nextMode;

        page.find(".nir-save-tab")
            .removeClass("nir-save-tab-active");

        page.find(".nir-save-tab").filter(function() {

            return $(this).attr("data-mode") === mode;

        }).addClass("nir-save-tab-active");

        renderSlots();

    }

    page.find(".nir-save-tab").on("click",function(e) {

        e.stopPropagation();

        NIRAudio.short('tap');showMode($(this).attr("data-mode"));

    });

    // 戻る

    page.find(".nir-save-back").on("click",function(e) {
        NIRAudio.select();

        e.stopPropagation();

        jump(

            fromTitle
                ? (kag.nirSaveOrigin==="ending"?"ending.ks":"title.ks")
                : (kag.nirSaveOrigin === "realworld" ? "realworld.ks" : kag.nirSaveOrigin === "kozin" ? "kozin.ks" : kag.nirSaveOrigin === "talk" ? "talk.ks" : kag.nirSaveOrigin === "home" ? "home.ks" : "mypage.ks")

        );

    });

    // システム確認

    if (!manager) {

        showNotice(
            "セーブ管理システムを読み込めません"
        );

        page.find(".nir-save-tabs").hide();

        return;

    }

    // タイトルからはロード専用

    if (fromTitle) {

        page.find(".nir-save-tab").filter(function() {

            return $(this).attr("data-mode") === "save";

        }).hide();

    }

    if(!fromTitle){
        page.find(".nir-save-exit-actions").css("display","flex");
        page.find(".nir-save-scroll").css("bottom","190px");
        page.find(".nir-save-confirm-exit-save").on("click",function(e){e.stopPropagation();closeConfirm();exitAfterSave=true;showMode("save");showNotice("保存先を選ぶとタイトルへ戻ります");});
        page.find(".nir-save-exit-title").on("click",function(){NIRAudio.select();if(manager.isSaved()){jump("title.ks");return;}ask("タイトルへ戻る","セーブしてからタイトルへ戻りますか？","保存せず戻る",function(){jump("title.ks");});page.find(".nir-save-confirm-exit-save").show();});
        page.find(".nir-save-tab").on("click",function(){exitAfterSave=false;});
    }
    // 初期表示

    showMode(mode);

})();

[endscript]

[s]