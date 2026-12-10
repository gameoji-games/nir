; NIR DM一覧画面

[if exp="f.kozin_user"]
[jump storage="kozin.ks"]
[endif]
[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'chat'"]

[call storage="characters.ks"]

[html left="0" top="0"]

<style>

.nir-chat-page {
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

.nir-chat-scroll {
    position:absolute;
    top:175px;
    bottom:140px;
    left:0;
    width:720px;
    height:auto !important;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.nir-chat-card {
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
    display:flex;
    align-items:center;
    gap:20px;
    cursor:pointer;
}

.nir-chat-avatar {
    width:95px;
    height:95px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
    cursor:pointer;
}

.nir-chat-preview {
    margin-top:12px;
    font-size:24px;
    color:#8D9BAE;
    overflow:hidden;
    text-overflow:ellipsis;
    white-space:nowrap;
}

.nir-chat-explore {
    width:420px;
    height:72px;
    margin-top:35px;
    padding:0;
    border:none;
    border-radius:16px;
    background:#2C3B50;
    color:#78A9FF;
    font-family:sans-serif;
    font-size:26px;
    font-weight:bold;
    cursor:pointer;
}

.nir-chat-empty {
    display:none;
    margin-top:calc(180px + var(--nir-extra-height,0px) / 2);
    text-align:center;
}

</style>

<div class="nir-chat-page">

    <div style="position:absolute;top:40px;left:30px;font-size:43px;font-weight:bold;">
        DM
    </div>

    <div style="position:absolute;top:45px;right:35px;color:#78A9FF;">

        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

            <path d="M3 3h18v14H9l-6 4z"/>

            <path d="M7 8h10M7 12h7"/>

        </svg>

    </div>

    <div style="position:absolute;top:110px;left:30px;font-size:25px;color:#8D9BAE;">
        メッセージ
    </div>

    <div class="nir-chat-scroll">

        <div class="nir-chat-list"></div>

        <div class="nir-chat-empty">

            <svg width="110" height="110" viewBox="0 0 24 24" fill="none" stroke="#526681" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round">

                <path d="M3 3h18v14H9l-6 4z"/>

                <path d="M7 8h10M7 12h7"/>

            </svg>

            <div style="margin-top:30px;font-size:30px;font-weight:bold;">
                まだメッセージがありません
            </div>

            <div style="margin-top:20px;font-size:24px;color:#8D9BAE;line-height:1.7;">
                気になる人に話しかけてみましょう。
            </div>

            <button class="nir-chat-explore">
                ホームへ移動
            </button>

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var state = TYRANO.kag.stat.f;

    var users = state.characters.filter(function(user) {

        return user.romance &&
            state.conversations[user.id];

    });

    if (users.length === 0) {

        $(".nir-chat-empty").show();

    }

    users.forEach(function(user) {

        var conversation =
            state.conversations[user.id];

        var history = conversation.history || [];

        var lastMessage = history.length > 0
            ? history[history.length - 1]
            : null;

        var preview = lastMessage
            ? lastMessage.text
            : "会話を開始しました";

        if (lastMessage &&
            lastMessage.sender === "player") {

            preview = "自分：" + preview;

        }

        var item = $(`
            <div class="nir-chat-card">

                <div class="nir-chat-avatar">

                    <svg width="65%" height="65%" viewBox="0 0 24 24" fill="none" stroke="#BBBBBB" stroke-width="1.5" stroke-linecap="round">

                        <circle cx="12" cy="8" r="4"/>

                        <path d="M4 21V19C4 12 20 12 20 19V21"/>

                    </svg>

                </div>

                <div style="flex:1;min-width:0;">

                    <div style="display:flex;align-items:center;justify-content:space-between;gap:15px;">

                        <div class="nir-chat-name" style="font-size:29px;font-weight:bold;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;"></div>

                        <div style="font-size:20px;color:#8D9BAE;flex-shrink:0;">
                            今日
                        </div>

                    </div>

                    <div class="nir-chat-preview"></div>

                </div>

                <div style="font-size:36px;color:#8D9BAE;">›</div>

            </div>
        `);

        item.find(".nir-chat-name").text(user.name);

        item.find(".nir-chat-preview").text(preview);

        item.attr("data-dm-user",user.id);

        var avatar = item.find(".nir-chat-avatar");

        avatar.css("background",user.color);

        if (user.icon) {

            avatar.empty().append(

                $("<img>").attr("src",user.icon).css({
                    width:"100%",
                    height:"100%",
                    objectFit:"cover"
                })

            );

        }

        // アイコンからプロフィールを開く

        avatar.on("click",function(e) {

            e.stopPropagation();

            state.selected_user = user.id;

            state.current_page = "chat";

            TYRANO.kag.ftag.startTag("jump",{
                storage:"profile.ks"
            });

        });

        // カードからDMを開く

        item.on("click",function(e) {

            e.stopPropagation();

            state.selected_user = user.id;

            TYRANO.kag.ftag.startTag("jump",{
                storage:"talk.ks"
            });

        });

        $(".nir-chat-list").append(item);

    });

    $(".nir-chat-explore").on("click",function(e) {

        e.stopPropagation();

        TYRANO.kag.ftag.startTag("jump",{
            storage:"home.ks"
        });

    });

})();

[endscript]

[call storage="navigation.ks"]

[s]