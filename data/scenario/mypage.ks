; NIR マイページ

[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'mypage'"]

[call storage="characters.ks"]
[call storage="time.ks"]

[html left="0" top="0"]

<style>

.nir-mypage {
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

.nir-mypage-scroll {
    position:absolute;
    top:110px;
    bottom:140px;
    left:0;
    width:720px;
    height:auto !important;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.nir-my-card {
    margin:0 25px 25px;
    background:#202D40;
    border-radius:26px;
    overflow:hidden;
}

.nir-my-cover {
    position:relative;
    height:190px;
    overflow:hidden;
    background:linear-gradient(135deg,#344D75,#202D40);
}

.nir-my-avatar {
    width:135px;
    height:135px;
    border-radius:50%;
    background:#344D75;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.nir-my-stat {
    flex:1;
    text-align:center;
}

.nir-my-edit-button {
    width:100%;
    height:65px;
    margin-top:25px;
    padding:0;
    border:none;
    border-radius:16px;
    background:#2C3B50;
    color:#78A9FF;
    font-size:25px;
    font-weight:bold;
    cursor:pointer;
}

.nir-my-post-heading {
    margin:0 25px 25px;
    font-size:28px;
    font-weight:bold;
}

.nir-my-edit-overlay {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:calc(1140px + var(--nir-extra-height,0px));
    background:rgba(0,0,0,0.65);
    z-index:90;
}

.nir-my-edit-panel {
    position:absolute;
    top:calc(140px + var(--nir-extra-height,0px) / 2);
    max-height:calc(100% - 160px);
    overflow-y:auto;
    -webkit-overflow-scrolling:touch;
    left:30px;
    width:660px;
    padding:35px;
    box-sizing:border-box;
    border-radius:26px;
    background:#202D40;
}

.nir-my-edit-input,
.nir-my-edit-bio {
    width:100%;
    padding:18px;
    box-sizing:border-box;
    background:#141C29;
    color:#EEEEEE;
    border:2px solid #526681;
    border-radius:14px;
    font-family:sans-serif;
    font-size:26px;
    outline:none;
}

.nir-my-edit-input {
    height:75px;
}

.nir-my-edit-bio {
    height:180px;
    resize:none;
}

.nir-my-edit-action {
    flex:1;
    height:70px;
    border:none;
    border-radius:16px;
    font-size:25px;
    font-weight:bold;
    cursor:pointer;
}

.nir-my-game-card {
    margin:0 25px 25px;
    padding:25px;
    border-radius:26px;
    background:#202D40;
}

.nir-my-game-heading {
    margin-bottom:15px;
    font-size:23px;
    color:#8D9BAE;
    font-weight:bold;
}

.nir-my-game-menu {
    width:100%;
    min-height:85px;
    padding:15px 0;
    box-sizing:border-box;
    display:flex;
    align-items:center;
    gap:20px;
    border:none;
    border-bottom:2px solid #2C3B50;
    background:transparent;
    color:#EEEEEE;
    font-family:sans-serif;
    font-size:26px;
    text-align:left;
    cursor:pointer;
}

.nir-my-game-menu:last-child {
    border-bottom:none;
}

.nir-my-game-icon {
    width:48px;
    height:48px;
    display:flex;
    align-items:center;
    justify-content:center;
    color:#78A9FF;
    flex-shrink:0;
}

.nir-my-game-arrow {
    margin-left:auto;
    color:#8D9BAE;
    font-size:36px;
}

.nir-my-notice {
    display:none;
    position:absolute;
    top:110px;
    left:60px;
    width:600px;
    padding:20px;
    box-sizing:border-box;
    border-radius:18px;
    background:#344D75;
    color:#EEEEEE;
    text-align:center;
    font-size:25px;
    z-index:95;
}

.nir-my-title-overlay {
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

.nir-my-title-panel {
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

.nir-my-title-buttons {
    display:flex;
    align-items:center;
    justify-content:space-between;
    margin-top:35px;
    width:570px;
}

.nir-my-title-cancel {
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

.nir-my-title-confirm {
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

<div class="nir-mypage">

    <div style="position:absolute;top:40px;left:30px;font-size:43px;font-weight:bold;">
        マイページ
    </div>

    <div style="position:absolute;top:45px;right:35px;color:#78A9FF;">

        <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round">
            <circle cx="12" cy="8" r="4"/>
            <path d="M4 21V19C4 12 20 12 20 19V21"/>
        </svg>

    </div>

    <div class="nir-mypage-scroll">

        <!-- プロフィールカード -->

        <div class="nir-my-card">

            <div class="nir-my-cover">

                <div style="position:absolute;right:-40px;top:-100px;width:300px;height:300px;border-radius:50%;background:rgba(120,169,255,0.08);"></div>

                <div style="position:absolute;right:100px;bottom:-130px;width:270px;height:270px;border-radius:50%;background:rgba(120,169,255,0.06);"></div>

            </div>

            <div style="padding:25px;">

                <div style="display:flex;align-items:center;gap:25px;">

                    <div class="nir-my-avatar">

                        <svg width="85" height="85" viewBox="0 0 24 24" fill="none" stroke="#A8C5F5" stroke-width="1.5" stroke-linecap="round">
                            <circle cx="12" cy="8" r="4"/>
                            <path d="M4 21V19C4 12 20 12 20 19V21"/>
                        </svg>

                    </div>

                    <div style="flex:1;min-width:0;">

                        <div class="nir-player-name" style="font-size:35px;font-weight:bold;overflow-wrap:anywhere;"></div>

                        <div style="margin-top:8px;font-size:23px;color:#8D9BAE;">
                            &#64;player
                        </div>

                    </div>

                </div>

                <div class="nir-my-bio" style="margin-top:30px;font-size:25px;line-height:1.6;color:#AAB6C9;white-space:pre-wrap;overflow-wrap:anywhere;"></div>

                <div style="display:flex;margin-top:30px;padding:25px 0;border-top:2px solid #2C3B50;border-bottom:2px solid #2C3B50;">

                    <div class="nir-my-stat">
                        <div class="nir-my-following-count" style="font-size:34px;font-weight:bold;">0</div>
                        <div style="margin-top:8px;font-size:21px;color:#8D9BAE;">フォロー</div>
                    </div>

                    <div class="nir-my-stat">
                        <div class="nir-my-follower-count" style="font-size:34px;font-weight:bold;">0</div>
                        <div style="margin-top:8px;font-size:21px;color:#8D9BAE;">フォロワー</div>
                    </div>

                    <div class="nir-my-stat">
                        <div class="nir-my-post-count" style="font-size:34px;font-weight:bold;">0</div>
                        <div style="margin-top:8px;font-size:21px;color:#8D9BAE;">投稿</div>
                    </div>

                </div>

                <button class="nir-my-edit-button">プロフィール編集</button>

            </div>

        </div>

        <!-- ゲームデータ管理 -->

        <div class="nir-my-game-card">

            <div class="nir-my-game-heading">ゲームデータ</div>

            <button class="nir-my-game-menu nir-my-open-save">

                <div class="nir-my-game-icon">

                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 3h13l4 4v14H3V3z"/>
                        <path d="M7 3v7h10V3"/>
                        <path d="M7 21v-7h10v7"/>
                    </svg>

                </div>

                <span>セーブ・ロード</span>
                <span class="nir-my-game-arrow">›</span>

            </button>

            <button class="nir-my-game-menu nir-my-open-gallery">

                <div class="nir-my-game-icon">

                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M8 3h8v7a4 4 0 0 1-8 0z"/>
                        <path d="M8 5H4v3a4 4 0 0 0 4 4"/>
                        <path d="M16 5h4v3a4 4 0 0 1-4 4"/>
                        <path d="M12 14v6M8 21h8"/>
                    </svg>

                </div>

                <span>エンディング記録</span>
                <span class="nir-my-game-arrow">›</span>

            </button>

            <button class="nir-my-game-menu nir-my-sound-toggle" type="button" aria-pressed="true">
                <div class="nir-my-game-icon">
                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M18 8a6 6 0 0 0-12 0c0 7-3 7-3 9h18c0-2-3-2-3-9M10 21h4"/>
                    </svg>
                </div>
                <span>音声設定</span>
                <span class="nir-my-game-arrow nir-my-sound-value" style="font-size:24px;">ON</span>
            </button>

            <button class="nir-my-game-menu nir-my-open-title">

                <div class="nir-my-game-icon">

                    <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M10 4H4v16h6"/>
                        <path d="M9 12h12M16 7l5 5-5 5"/>
                    </svg>

                </div>

                <span>タイトルへ戻る</span>
                <span class="nir-my-game-arrow">›</span>

            </button>

        </div>

        <div class="nir-my-post-heading">投稿</div>
        <div class="nir-my-posts"></div>

        <div style="height:30px;"></div>

    </div>

    <!-- プロフィール編集画面 -->

    <div class="nir-my-edit-overlay">

        <div class="nir-my-edit-panel">

            <div style="font-size:34px;font-weight:bold;margin-bottom:30px;">
                プロフィール編集
            </div>

            <div style="font-size:25px;margin-bottom:15px;">
                ニックネーム
            </div>

            <input class="nir-my-edit-input nir-my-edit-name" type="text" maxlength="20" autocomplete="off">

            <div style="font-size:25px;margin-top:25px;margin-bottom:12px;">一人称</div>
            <input class="nir-my-edit-input nir-my-edit-pronoun" type="text" maxlength="10" placeholder="私、僕、俺など" autocomplete="off">
            <div style="font-size:20px;color:#8D9BAE;margin-top:8px;">10文字以内・未入力の場合は「私」</div>

            <div style="font-size:25px;margin-top:30px;margin-bottom:15px;">
                自己紹介
            </div>

            <textarea class="nir-my-edit-bio" maxlength="100" placeholder="100文字以内"></textarea>

            <div class="nir-my-edit-error" style="min-height:32px;margin-top:15px;font-size:23px;color:#FF8888;"></div>

            <div style="display:flex;gap:15px;margin-top:25px;">

                <button class="nir-my-edit-action nir-my-cancel" style="background:#2C3B50;color:#EEEEEE;">キャンセル</button>

                <button class="nir-my-edit-action nir-my-save" style="background:#78A9FF;color:#141C29;">保存</button>

            </div>

        </div>

    </div>

    <div class="nir-my-notice"></div>

    <!-- タイトルへ戻る確認画面 -->

    <div class="nir-my-title-overlay">

        <div class="nir-my-title-panel">

            <div style="font-size:34px;font-weight:bold;">
                タイトルへ戻る
            </div>

            <div style="margin-top:25px;font-size:26px;line-height:1.7;color:#AAB6C9;">
                保存していない進行状況は失われる可能性があります。タイトルへ戻りますか？
            </div>

            <div class="nir-my-title-buttons">
                <div class="nir-my-title-cancel">キャンセル</div>
                <div class="nir-my-title-confirm">戻る</div>
            </div>

        </div>

    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;
    var state = kag.stat.f;
    var active = true;
    var noticeTimer = null;
    var page = $(".nir-mypage");
    var titleOverlay = page.find(".nir-my-title-overlay");

    // 初期データ

    if (typeof state.player_bio !== "string") {
        state.player_bio = "";
    }

    state.player_followers = state.characters.filter(function(user) {
            return user.followback === true;
        }).length;

    if (!state.player_posts) {
        state.player_posts = [];
    }

    // 画面移動

    function jump(storage) {

        if (!active) return;

        active = false;

        clearTimeout(noticeTimer);

        titleOverlay.hide();

        kag.ftag.startTag("jump",{
            storage:storage
        });

    }

    // 通知表示

    function showNotice(message) {

        clearTimeout(noticeTimer);

        page.find(".nir-my-notice")
            .text(message)
            .show();

        noticeTimer = setTimeout(function() {

            if (active && page.closest("body").length > 0) {
                page.find(".nir-my-notice").hide();
            }

        },2500);

    }

    // プロフィール表示

    function renderMyProfile() {

        page.find(".nir-player-name").text(
            state.player_name || "ゲスト"
        );

        page.find(".nir-my-bio").text(
            state.player_bio || "自己紹介はまだありません。"
        );

        var following = state.characters.filter(function(user) {
            return user.followed;
        });

        page.find(".nir-my-following-count").text(
            following.length
        );

        page.find(".nir-my-follower-count").text(
            state.player_followers
        );

        page.find(".nir-my-post-count").text(
            state.player_posts.length
        );

    }

    // 投稿一覧

    function renderMyPosts() {

        var list = page.find(".nir-my-posts");

        list.empty();

        if (state.player_posts.length === 0) {

            list.append(

                $("<div>").css({
                    textAlign:"center",
                    marginTop:"65px",
                    color:"#8D9BAE",
                    fontSize:"26px"
                }).text("まだ投稿がありません")

            );

            return;

        }

        state.player_posts.slice().reverse().forEach(function(post) {

            var item = $("<div>").css({
                margin:"0 25px 20px",
                padding:"25px",
                background:"#202D40",
                borderRadius:"24px"
            });

            item.append(

                $("<div>").css({
                    fontSize:"28px",
                    fontWeight:"bold"
                }).text(state.player_name || "ゲスト")

            );

            item.append(

                $("<div>").css({
                    marginTop:"15px",
                    fontSize:"26px",
                    lineHeight:"1.6",
                    whiteSpace:"pre-wrap",
                    overflowWrap:"anywhere"
                }).text(post.body)

            );

            item.append(

                $("<div>").css({
                    marginTop:"15px",
                    fontSize:"21px",
                    color:"#8D9BAE"
                }).text(TYRANO.kag.nirTime.postLabel(post))

            );

            list.append(item);

        });

    }

    // プロフィール編集

    page.find(".nir-my-edit-button").on("click",function(e) {

        e.stopPropagation();

        page.find(".nir-my-edit-name").val(
            state.player_name || ""
        );

        page.find(".nir-my-edit-pronoun").val(state.player_pronoun || "私");

        page.find(".nir-my-edit-bio").val(
            state.player_bio
        );

        page.find(".nir-my-edit-error").text("");

        page.find(".nir-my-edit-overlay").show();

    });

    // 編集キャンセル

    page.find(".nir-my-cancel").on("click",function(e) {

        e.stopPropagation();

        page.find(".nir-my-edit-input,.nir-my-edit-bio").blur();

        page.find(".nir-my-edit-overlay").hide();

    });

    // 編集内容を保存

    page.find(".nir-my-save").on("click",function(e) {

        e.stopPropagation();

        var nickname = page.find(".nir-my-edit-name").val().trim();

        var bio = page.find(".nir-my-edit-bio").val().trim();

        if (nickname === "") {

            page.find(".nir-my-edit-error").text(
                "ニックネームを入力してください"
            );

            return;

        }

        var pronoun = page.find(".nir-my-edit-pronoun").val().trim() || "私";
        if (pronoun.length > 10) {
            page.find(".nir-my-edit-error").text("一人称は10文字以内で入力してください");
            return;
        }
        state.player_pronoun = pronoun;
        state.player_name = nickname;

        state.player_bio = bio;

        page.find(".nir-my-edit-input,.nir-my-edit-bio").blur();

        page.find(".nir-my-edit-overlay").hide();

        renderMyProfile();

        renderMyPosts();

    });

    // セーブ・ロード画面

    page.find(".nir-my-open-save").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        if (!kag.nirSave) {

            showNotice("セーブ管理システムを読み込めません");

            return;

        }

        kag.nirSaveOrigin = "mypage";

        jump("save.ks");

    });

    // エンディング記録画面

    page.find(".nir-my-open-gallery").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        kag.nirGalleryOrigin="mypage";
        jump("ending_gallery.ks");

    });

    // タイトル移動確認画面

    page.find(".nir-my-open-title").on("click",function(e) {

        e.stopPropagation();

        if (!active) return;

        titleOverlay.show();

    });

    // 背景へのクリック伝播を防止

    titleOverlay.on("click",function(e) {

        e.stopPropagation();

    });

    // タイトル移動キャンセル

    page.find(".nir-my-title-cancel").on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        titleOverlay.hide();

    });

    // タイトルへ移動

    page.find(".nir-my-title-confirm").on("click",function(e) {

        e.preventDefault();

        e.stopPropagation();

        if (!active) return;

        titleOverlay.hide();

        jump("title.ks");

    });

    function renderSoundSetting() {
        var enabled = NIRAudio.enabled();
        page.find(".nir-my-sound-toggle").attr("aria-pressed",String(enabled));
        page.find(".nir-my-sound-value").text(enabled ? "ON" : "OFF");
    }
    page.find(".nir-my-sound-toggle").on("click",function(e) {
        e.stopPropagation();
        if (!active) return;
        NIRAudio.open(function(){ renderSoundSetting(); });
        renderSoundSetting();
        
    });
    renderSoundSetting();

    // 初期表示

    renderMyProfile();

    renderMyPosts();



})();

[endscript]

[call storage="navigation.ks"]

[s]