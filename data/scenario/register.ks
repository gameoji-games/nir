; NIR プロフィール登録画面・オートセーブ対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[html left="0" top="0"]

<style>

.nir-register-page {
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

.nir-register-header {
    position:absolute;
    top:25px;
    left:30px;
    width:660px;
    height:80px;
    display:flex;
    align-items:center;
    justify-content:center;
}

.nir-register-back {
    position:absolute;
    left:0;
    top:5px;
    width:65px;
    height:65px;
    padding:0;
    border:none;
    border-radius:16px;
    background:#202D40;
    color:#EEEEEE;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
}

.nir-register-card {
    position:absolute;
    top:calc(300px + var(--nir-extra-height,0px) / 2);
    left:30px;
    width:660px;
    padding:35px;
    box-sizing:border-box;
    background:#202D40;
    border-radius:26px;
}

.nir-register-avatar {
    width:160px;
    height:160px;
    margin:10px auto 25px;
    border-radius:50%;
    background:#344D75;
    display:flex;
    align-items:center;
    justify-content:center;
}

.nir-nickname {
    width:100%;
    height:82px;
    margin-top:18px;
    padding:0 22px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:16px;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    font-size:28px;
    text-align:left;
    outline:none;
}

.nir-nickname:focus {
    border-color:#78A9FF;
}

.nir-nickname::placeholder {
    color:#8D9BAE;
}

.nir-register-submit {
    position:absolute;
    left:60px;
    top:calc(1080px + var(--nir-extra-height,0px));
    width:600px;
    height:82px;
    padding:0;
    box-sizing:border-box;
    border:none;
    border-radius:20px;
    background:#78A9FF;
    color:#141C29;
    font-family:sans-serif;
    font-size:29px;
    font-weight:bold;
    display:flex;
    align-items:center;
    justify-content:center;
    text-align:center;
    cursor:pointer;
}

.nir-register-footer {
    position:absolute;
    top:calc(1205px + var(--nir-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    font-size:19px;
    color:#8D9BAE;
}

.nir-register-confirm-overlay {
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

.nir-register-confirm-panel {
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

.nir-register-confirm-buttons {
    display:flex;
    align-items:center;
    justify-content:space-between;
    margin-top:35px;
    width:570px;
}

.nir-register-confirm-cancel {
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

.nir-register-confirm-start {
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

</style>

<div class="nir-register-page">

    <!-- ヘッダー -->

    <div class="nir-register-header">

        <button class="nir-register-back">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                <path d="M15 5L8 12L15 19"/>

            </svg>

        </button>

        <div style="color:#78A9FF;font-size:42px;font-weight:800;letter-spacing:2px;">

            NIR

        </div>

    </div>

    <!-- 見出し -->

    <div style="position:absolute;top:150px;left:40px;width:640px;font-size:40px;font-weight:bold;">

        プロフィール作成

    </div>

    <div style="position:absolute;top:220px;left:40px;width:640px;font-size:25px;color:#8D9BAE;line-height:1.7;">

        ニックネームと一人称を設定しましょう。

    </div>

    <!-- 登録カード -->

    <div class="nir-register-card">

        <div class="nir-register-avatar">

            <svg width="105" height="105" viewBox="0 0 24 24" fill="none" stroke="#A8C5F5" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">

                <circle cx="12" cy="8" r="4"/>

                <path d="M4 21V19C4 12 20 12 20 19V21"/>

            </svg>

        </div>

        <div style="font-size:27px;font-weight:bold;">

            ニックネーム

        </div>

        <input class="nir-nickname nir-name-input" type="text" placeholder="名前を入力" maxlength="20" autocomplete="off">

        <div style="display:flex;justify-content:space-between;align-items:center;margin-top:15px;color:#8D9BAE;font-size:22px;">

            <div>20文字以内</div>

            <div class="nir-name-count">0 / 20</div>

        </div>

        <div style="font-size:27px;font-weight:bold;margin-top:22px;">一人称</div>
        <input class="nir-nickname nir-pronoun" type="text" placeholder="私、僕、俺など" maxlength="10" autocomplete="off">
        <div style="margin-top:12px;color:#8D9BAE;font-size:21px;line-height:1.5;">10文字以内・未入力の場合は「私」<br>後から変更できます。</div>

        <div class="nir-register-error" style="min-height:32px;margin-top:18px;color:#FF8888;font-size:23px;"></div>

    </div>

    <!-- 登録ボタン -->

    <button class="nir-register-submit">

        登録する

    </button>

    <!-- フッター -->

    <div class="nir-register-footer">

        NIR — Fictional Social Network

    </div>

    <!-- オートセーブ上書き確認 -->

    <div class="nir-register-confirm-overlay">

        <div class="nir-register-confirm-panel">

            <div style="font-size:34px;font-weight:bold;">

                新しくゲームを始める

            </div>

            <div style="margin-top:25px;font-size:26px;line-height:1.7;color:#AAB6C9;">

                以前のオートセーブデータが存在します。

                <br><br>

                新しくゲームを始めると、オートセーブデータは上書きされます。

            </div>

            <div style="margin-top:20px;font-size:23px;line-height:1.7;color:#78A9FF;">

                手動セーブデータとエンディング記録は削除されません。

            </div>

            <div class="nir-register-confirm-buttons">

                <div class="nir-register-confirm-cancel">キャンセル</div>

                <div class="nir-register-confirm-start">はじめる</div>

            </div>

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var active = true;

    var confirming = false;

    var pendingNickname = "";
    var pendingPronoun = "私";

    var page = $(".nir-register-page");

    var overlay =
        page.find(".nir-register-confirm-overlay");

    // エラー表示

    function showError(message) {

        page.find(".nir-register-error").text(message);

    }

    // 文字数の表示

    page.find(".nir-name-input").on("input",function() {

        var length = $(this).val().length;

        page.find(".nir-name-count").text(
            length + " / 20"
        );

        showError("");

    });

    // タイトル画面へ戻る

    page.find(".nir-register-back").on("click",function(e) {

        e.stopPropagation();

        if (!active || confirming) return;
        NIRAudio.select();

        active = false;

        page.find(".nir-nickname").blur();

        kag.ftag.startTag("jump",{

            storage:"register.ks",

            target:"*back"

        });

    });

    // ニューゲーム開始処理

    function startNewGame(nickname,pronoun) {

        if (!active) return;

        active = false;

        confirming = false;

        pendingNickname = "";
        pendingPronoun = "私";

        overlay.hide();

        page.find(".nir-register-submit").prop(
            "disabled",true
        );

        try {

            var result = kag.nirSave.newGame(
                nickname,pronoun
            );

            if (!result) {

                throw new Error(
                    "ニューゲーム初期化失敗"
                );

            }

        } catch(error) {

            console.warn(
                "NIR New Game:",error
            );

            showError(
                "ゲームの初期化に失敗しました"
            );

            active = true;

            page.find(".nir-register-submit").prop(
                "disabled",false
            );

            return;

        }

        page.find(".nir-nickname").blur();

        kag.ftag.startTag("jump",{

            storage:"register.ks",

            target:"*complete"

        });

    }

    // プロフィール登録

    page.find(".nir-register-submit").on("click",function(e) {

        e.stopPropagation();

        if (!active || confirming) return;
        NIRAudio.short('next');

        var nickname =
            page.find(".nir-name-input").val().trim();

        var pronoun = page.find(".nir-pronoun").val().trim() || "私";
        if (pronoun.length > 10) {
            showError("一人称は10文字以内で入力してください");
            return;
        }

        // 入力チェック

        if (nickname === "") {

            showError(
                "ニックネームを入力してください"
            );

            return;

        }

        if (nickname.length > 20) {

            showError(
                "20文字以内で入力してください"
            );

            return;

        }

        // セーブ管理システムの確認

        if (
            !kag.nirSave ||
            typeof kag.nirSave.newGame !== "function" ||
            typeof kag.nirSave.hasAutosave !== "function"
        ) {

            showError(
                "初期化システムを読み込めませんでした"
            );

            return;

        }

        // オートセーブの存在確認

        var hasAutosave =
            kag.nirSave.hasAutosave();

        if (kag.nirSave.getLastError()) {

            showError(
                "保存データを確認できませんでした"
            );

            return;

        }

        // 既存データがある場合は確認画面を表示

        if (hasAutosave) {

            confirming = true;

            pendingNickname = nickname;
            pendingPronoun = pronoun;

            page.find(".nir-nickname").blur();

            overlay.show();

            return;

        }

        // 既存データがなければそのまま開始

        NIRAudio.start();
        startNewGame(nickname,pronoun);

    });

    // 確認画面からのクリック伝播を防止

    overlay.on("click",function(e) {

        e.stopPropagation();

    });

    // 上書きキャンセル

    page.find(".nir-register-confirm-cancel").on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        if (!active || !confirming) return;

        confirming = false;

        pendingNickname = "";
        pendingPronoun = "私";

        overlay.hide();

    });

    // 上書き承認

    page.find(".nir-register-confirm-start").on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        if (!active || !confirming) return;

        var nickname = pendingNickname;
        var pronoun = pendingPronoun;

        NIRAudio.start();
        startNewGame(nickname,pronoun);

    });

})();

[endscript]

[s]

*complete

[clearfix]
[cm]

[jump storage="home.ks"]

*back

[clearfix]
[cm]

[jump storage="title.ks"]