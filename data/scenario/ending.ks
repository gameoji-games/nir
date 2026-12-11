; NIR 共通エンディングシステム・可変レイアウト対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="ending_data.ks"]

[html left="0" top="0"]

<style>

.nir-ending-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--nir-height,1280px);
    overflow:hidden;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
}

.nir-ending-background {
    position:absolute;
    inset:0;
    background-position:center;
    background-size:cover;
    background-repeat:no-repeat;
}

.nir-ending-shade {
    position:absolute;
    inset:0;
    background:linear-gradient(180deg,rgba(20,28,41,0.3),rgba(20,28,41,0.95));
}

.nir-ending-logo {
    position:absolute;
    top:80px;
    left:0;
    width:720px;
    text-align:center;
    font-size:42px;
    font-weight:bold;
    color:#8D9BAE;
}

.nir-ending-symbol {
    position:absolute;
    top:210px;
    left:0;
    width:720px;
    text-align:center;
    font-size:100px;
}

.nir-ending-label {
    position:absolute;
    top:365px;
    left:0;
    width:720px;
    text-align:center;
    font-size:58px;
    font-weight:bold;
    letter-spacing:4px;
}

.nir-ending-title {
    position:absolute;
    top:460px;
    left:30px;
    width:660px;
    text-align:center;
    font-size:36px;
    font-weight:bold;
}

.nir-ending-route {
    position:absolute;
    top:530px;
    left:0;
    width:720px;
    text-align:center;
    font-size:24px;
    color:#8D9BAE;
}

.nir-ending-line {
    position:absolute;
    top:600px;
    left:100px;
    width:520px;
    height:2px;
    background:#526681;
}

.nir-ending-text {
    position:absolute;
    top:650px;
    left:55px;
    width:610px;
    height:calc(300px + var(--nir-extra-height,0px));
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
    overflow-wrap:anywhere;
    text-align:center;
    font-size:28px;
    line-height:1.9;
}

.nir-ending-paragraph {
    margin-bottom:30px;
}

.nir-ending-return {
    position:absolute;
    left:60px;
    top:calc(1010px + var(--nir-extra-height,0px));
    width:600px;
    height:90px;
    border:2px solid #526681;
    border-radius:20px;
    background:#344D75;
    color:#EEEEEE;
    font-size:28px;
    font-weight:bold;
    cursor:pointer;
}

.nir-ending-record-status {
    position:absolute;
    top:calc(1125px + var(--nir-extra-height,0px));
    left:35px;
    width:650px;
    text-align:center;
    font-size:22px;
    color:#78A9FF;
}

.nir-ending-footer {
    position:absolute;
    top:calc(1190px + var(--nir-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    color:#8D9BAE;
    font-size:22px;
}

</style>

<div class="nir-ending-page" data-nir-responsive="ending">

    <div class="nir-ending-background"></div>

    <div class="nir-ending-shade"></div>

    <div class="nir-ending-logo">NIR</div>

    <div class="nir-ending-symbol"></div>

    <div class="nir-ending-label"></div>

    <div class="nir-ending-title"></div>

    <div class="nir-ending-route"></div>

    <div class="nir-ending-line"></div>

    <div class="nir-ending-text"></div>

    <button class="nir-ending-return" style="width:290px;">タイトルへ戻る</button>
    <button class="nir-ending-return nir-ending-load" style="left:370px;width:290px;">続きから</button>

    <div class="nir-ending-record-status"></div>

    <div class="nir-ending-footer">

        Thank you for playing.

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var state = kag.stat.f;

    var page = $(".nir-ending-page");

    var user = state.characters.find(function(c) {

        return c.id === state.selected_user;

    });

    var conversation =
        user ? state.conversations[user.id] : null;

    var data =
        user ? state.ending_data[user.id] : null;

    var active = true;

    var audio = null;

    function returnToTalk() {

        kag.ftag.startTag("jump",{
            storage:"talk.ks"
        });

    }

    if (!user || !conversation || !data) {

        returnToTalk();

        return;

    }

    if (!conversation.finished ||
        (conversation.pending &&
        conversation.pending.length > 0)) {

        returnToTalk();

        return;

    }

    // エンディング判定

    var affection = user.affection || 0;

    var matchedRule = data.rules.find(function(rule) {

        if (rule.event !== conversation.event) {

            return false;

        }

        if (
            typeof rule.minAffection === "number" &&
            affection < rule.minAffection
        ) {

            return false;

        }

        if (
            typeof rule.maxAffection === "number" &&
            affection > rule.maxAffection
        ) {

            return false;

        }

        return true;

    });

    if (!matchedRule) {

        returnToTalk();

        return;

    }

    var endingId = matchedRule.ending;

    var ending = data.endings[endingId];

    if (!ending) {

        returnToTalk();

        return;

    }

    // エンディング記録

    if (!state.ending_history) {

        state.ending_history = {};

    }

    if (!state.ending_history[user.id]) {

        state.ending_history[user.id] = {};

    }

    var alreadyUnlocked =
        state.ending_history[user.id][endingId] === true;

    state.ending_history[user.id][endingId] = true;

    // ストーリー進行状況の更新

    if (
        state.story &&
        state.story.routes &&
        state.story.routes[user.id]
    ) {

        state.story.routes[user.id].ending =
            endingId;

        state.story.routes[user.id].stage =
            Math.max(
                state.story.routes[user.id].stage,
                7
            );

    }

    // エンディング記録の永続保存

    function persistEnding() {

        try {

            if (
                kag.nirSave &&
                typeof kag.nirSave.saveEndingHistory === "function"
            ) {

                return kag.nirSave.saveEndingHistory();

            }

        } catch(error) {

            console.warn("NIR Ending Save:",error);

        }

        return false;

    }

    var recordSaved = persistEnding();
    // エンディング記録は別保存。直前のオートセーブは上書きしない。

    var status =
        page.find(".nir-ending-record-status");

    if (recordSaved) {

        status.text(

            alreadyUnlocked

                ? "エンディング記録済み"

                : "新しいエンディングを記録しました"

        );

    } else {

        status.css("color","#FF8888");

        status.text("エンディング記録の保存に失敗しました");

    }

    // 画面表示

    page.find(".nir-ending-symbol")
        .text(ending.symbol || "")
        .css("color",ending.color);

    page.find(".nir-ending-label")
        .text(String(ending.label).toUpperCase().replace(/\s+END$/, "") + " END").css("white-space","nowrap")
        .css("color",ending.color);

    page.find(".nir-ending-title")
        .text(user.name);

    page.find(".nir-ending-route")
        .hide();

    page.find(".nir-ending-text").empty();

    (ending.paragraphs || []).forEach(function(text) {

        page.find(".nir-ending-text").append(

            $("<div>")
                .addClass("nir-ending-paragraph")
                .text(text)

        );

    });

    // 背景画像

    if (ending.background) {

        page.find(".nir-ending-background").css(
            "background-image",
            "url('./data/nir_light/bgimage/" +
            ending.background.replace(/\.[^.]+$/, "") + ".webp?v=13')"
        );

    }

    // BGM

    if (ending.bgm) {

        try {

            audio = new Audio(
                "./data/bgm/" + ending.bgm
            );

            audio.loop = true;

            NIRAudio.track(audio,0.5,false);

            var result = audio.play();

            if (result && result.catch) {

                result.catch(function(){});

            }

        } catch(error) {}

    }

    // フェードイン

    page.hide().fadeIn(1000);

    // タイトルへ戻る

    page.find(".nir-ending-return").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        // 保存失敗時はもう一度保存を試みる

        if (!recordSaved) {

            recordSaved = persistEnding();

            if (!recordSaved) {

                var leave = window.confirm(
                    "エンディング記録を保存できませんでした。タイトルへ戻りますか？"
                );

                if (!leave) return;

            }

        }

        active = false;

        if (audio) {

            audio.pause();

            audio.currentTime = 0;

            audio = null;

        }

        kag.ftag.startTag("jump",{

            storage:$(e.currentTarget).hasClass("nir-ending-load") ? (kag.nirSaveOrigin="ending","save.ks") : "title.ks"

        });

    });

})();

[endscript]

[s]