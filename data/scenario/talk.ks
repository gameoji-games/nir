
; NIR 個別DM・通話・現実世界・エンディング・時間管理・プレイヤー名連携
; デモ版終了イベント対応

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="dialogues.ks"]
[call storage="realworld_dialogues.ks"]
[call storage="story.ks"]
[call storage="ending_data.ks"]
[call storage="dm_system.ks"]

[html left="0" top="0"]

<style>

.nir-talk-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--nir-height,1280px);
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
    --nir-talk-panel-height:450px;
}

.nir-talk-header {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:110px;
    padding:20px 25px;
    box-sizing:border-box;
    display:flex;
    align-items:center;
    gap:20px;
    background:#202D40;
    border-bottom:2px solid #2C3B50;
}

.nir-talk-back,
.nir-kozin-menu,
.nir-talk-call {
    width:65px;
    height:65px;
    padding:0;
    border:none;
    border-radius:16px;
    background:transparent;
    color:#78A9FF;
    display:flex;
    align-items:center;
    justify-content:center;
    cursor:pointer;
    flex-shrink:0;
}

.nir-talk-avatar {
    width:65px;
    height:65px;
    border-radius:50%;
    overflow:hidden;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.nir-talk-scroll {
    position:absolute;
    left:0;
    top:110px;
    bottom:var(--nir-talk-panel-height,450px);
    width:720px;
    padding:25px;
    box-sizing:border-box;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.nir-talk-date {
    display:flex;
    align-items:center;
    justify-content:center;
    margin:20px 0 35px;
}

.nir-talk-date span {
    padding:9px 22px;
    border-radius:30px;
    background:#202D40;
    color:#8D9BAE;
    font-size:21px;
}

.nir-talk-message {
    display:flex;
    align-items:flex-end;
    gap:12px;
    margin-bottom:22px;
}

.nir-talk-bubble {
    max-width:460px;
    min-width:0;
    padding:20px 24px;
    border-radius:22px;
    box-sizing:border-box;
    font-size:28px;
    line-height:1.55;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
}

.nir-talk-time {
    flex-shrink:0;
    color:#8D9BAE;
    font-size:18px;
    padding-bottom:3px;
    white-space:nowrap;
}

.nir-talk-incoming {
    justify-content:flex-start;
}

.nir-talk-incoming .nir-talk-bubble {
    background:#2C3B50;
    color:#EEEEEE;
    border-bottom-left-radius:5px;
}

.nir-talk-outgoing {
    justify-content:flex-end;
}

.nir-talk-outgoing .nir-talk-bubble {
    background:#4283ED;
    color:#FFFFFF;
    border-bottom-right-radius:5px;
}

.nir-talk-small-avatar {
    width:48px;
    height:48px;
    border-radius:50%;
    overflow:hidden;
    flex-shrink:0;
    display:flex;
    align-items:center;
    justify-content:center;
}

.nir-talk-call-record {
    display:flex;
    align-items:center;
    gap:20px;
    margin:20px 35px 30px;
    padding:22px;
    border:2px solid #2C3B50;
    border-radius:22px;
    background:#202D40;
}

.nir-talk-record-icon {
    width:65px;
    height:65px;
    border-radius:50%;
    background:#2C3B50;
    color:#78A9FF;
    display:flex;
    align-items:center;
    justify-content:center;
    flex-shrink:0;
}

.nir-talk-reply-panel {
    position:absolute;
    left:0;
    bottom:0;
    width:720px;
    height:var(--nir-talk-panel-height,450px);
    padding:25px 25px;
    box-sizing:border-box;
    background:#202D40;
    border-top:2px solid #2C3B50;
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
}

.nir-talk-choice {
    display:block;
    width:100%;
    min-height:85px;
    margin-bottom:18px;
    padding:14px 18px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:16px;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    font-size:28px;
    text-align:center;
    cursor:pointer;
}

.nir-talk-choice:active {
    background:#2C3B50;
    border-color:#78A9FF;
}

.nir-talk-meeting,
.nir-talk-ending,
.nir-talk-advance,
.nir-talk-demo-end {
    display:block;
    width:100%;
    min-height:90px;
    margin-top:25px;
    padding:20px;
    box-sizing:border-box;
    border:2px solid #78A9FF;
    border-radius:20px;
    background:#344D75;
    color:#EEEEEE;
    font-size:28px;
    font-weight:bold;
    cursor:pointer;
}

.nir-talk-notice {
    display:none;
    position:absolute;
    top:130px;
    left:60px;
    width:600px;
    padding:20px;
    box-sizing:border-box;
    border-radius:18px;
    background:#344D75;
    color:#EEEEEE;
    text-align:center;
    font-size:24px;
    z-index:20;
}

.nir-talk-transition {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background:#101010;
    color:#EEEEEE;
    font-size:36px;
    letter-spacing:5px;
    align-items:center;
    justify-content:center;
    z-index:200;
    pointer-events:auto;
}


.nir-kozin-talk {background:#111312;}
.nir-kozin-talk .nir-talk-header,.nir-kozin-talk .nir-talk-reply-panel {background:#202321;border-color:#363b38;}
.nir-kozin-talk .nir-talk-call,.nir-kozin-talk .nir-talk-back {color:#72d49b;}
.nir-kozin-talk .nir-talk-incoming .nir-talk-bubble,.nir-kozin-talk .nir-talk-record-icon {background:#303330;}
.nir-kozin-talk .nir-talk-outgoing .nir-talk-bubble {background:#39bd76;color:#101e15;}
.nir-kozin-talk .nir-talk-call-record,.nir-kozin-talk .nir-talk-date span {background:#252926;border-color:#363b38;color:#d5ddd7;}
.nir-kozin-talk .nir-talk-record-icon {color:#72d49b;}
.nir-kozin-talk .nir-talk-choice {background:#181b19;border-color:#58655d;}
.nir-kozin-talk .nir-talk-meeting,.nir-kozin-talk .nir-talk-ending,.nir-kozin-talk .nir-talk-advance,.nir-kozin-talk .nir-talk-demo-end {background:#39bd76;border-color:#39bd76;color:#101e15;}
.nir-kozin-talk .nir-talk-notice {background:#303e35;}
.nir-kozin-talk .nir-kozin-menu {font-size:38px;}
</style>

<div class="nir-talk-page" data-nir-responsive="talk">

    <div class="nir-talk-header">

        <button class="nir-talk-back">

            <svg width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">

                <path d="M15 5L8 12L15 19"/>

            </svg>

        </button>

        <div class="nir-talk-avatar"></div>

        <div style="flex:1;min-width:0;">

            <div class="nir-talk-name" style="font-size:30px;font-weight:bold;"></div>

            <div style="margin-top:5px;font-size:20px;color:#8D9BAE;">
                オンライン
            </div>

        </div>

        <button class="nir-talk-call">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.69 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.26a2 2 0 0 1 2.11-.45c.91.33 1.85.56 2.81.69A2 2 0 0 1 22 16.92z"/>

            </svg>

        </button>

    </div>

    <div class="nir-call-hint" style="display:none;text-align:center;padding:10px;color:#91c4ff;font-size:22px;">右上の通話マークを押すと電話できます</div>
    <div class="nir-talk-scroll">

        <div class="nir-talk-history"></div>

        <div class="nir-talk-typing" style="display:none;color:#8D9BAE;font-size:22px;padding:10px;">
            入力中…
        </div>

    </div>

    <div class="nir-talk-reply-panel">

        <div class="nir-talk-status" style="text-align:center;font-size:21px;color:#8D9BAE;margin-bottom:15px;"></div>

        <div class="nir-talk-choices"></div>

    </div>

    <div class="nir-talk-notice"></div>

    <div class="nir-talk-transition"></div>

</div>

[endhtml]

[iscript]

(function() {

    var state = TYRANO.kag.stat.f;
    var gameTime = TYRANO.kag.nirTime;

    // プレイヤー名の取得

    function getPlayerName() {

        if (
            typeof state.player_name === "string" &&
            state.player_name.trim() !== ""
        ) {

            return state.player_name;

        }

        return "ゲスト";

    }

    // シナリオ内のプレイヤー名を変換

    function resolveText(text) {

        if (text === null || typeof text === "undefined") {

            return "";

        }

        return String(text).replace(
            /\{player\}|\{pronoun\}|\{meetingDate\}/g,
            function(token) {
                if (token === "{meetingDate}") return gameTime.meetingLabel(conversation.meetingDay || gameTime.nextSaturday(gameTime.now().day));
                if (token === "{pronoun}") {
                    var value = state.player_pronoun;
                    return typeof value === "string" && value.trim() && value.trim().length <= 10
                        ? value.trim()
                        : "私";
                }

                return getPlayerName();

            }
        );

    }

    if(state.kozin_user) state.selected_user=state.kozin_user;
    var user = state.characters.find(function(c) {
        return c.id === state.selected_user;
    });

    if (!user ||
        !user.romance ||
        !state.dialogues[user.id]) {

        TYRANO.kag.ftag.startTag("jump",{
            storage:"chat.ks"
        });

        return;

    }

    var dialogue = state.dialogues[user.id];

    if (!state.conversations) {
        state.conversations = {};
    }

    if (!state.conversations[user.id]) {

        state.conversations[user.id] = {
            history:[],
            node:"start",
            introduced:false,
            finished:false,
            pending:[],
            event:null
        };

    }

    var conversation = state.conversations[user.id];
    var kozin=state.kozin_user===user.id;
    function routeSceneId(){return kozin && /^route_ready_route_\d+$/.test(conversation.event||"") ? conversation.event.substring(12) : null;}
    function routeScene(){var id=routeSceneId();return id && state.realworld_dialogues[user.id][id];}
    // 個別ルートの各話につき一度だけ日を進める。
    function applyRouteDay(id){
        if(!kozin || !id || conversation.routeDayApplied===id) return;
        var scene=state.realworld_dialogues[user.id][id];
        if(!scene || !scene.gapDays) return;
        var progress=(state.realworld_progress||{})[user.id+"_"+id];
        if(!progress || !progress.started){
            var now=gameTime.now();
            var chatMinute = user.id === "yusuke" && Number.isInteger(scene.chatMinute) && scene.chatMinute >= 0 && scene.chatMinute < 60 ? scene.chatMinute : 0;
            gameTime.moveTo(now.day+scene.gapDays,scene.chatHour || 9,chatMinute);
        }
        conversation.routeDayApplied=id;
    }
    if(user.id==="zex" && !kozin && conversation.finished && conversation.node===null && !conversation.event){conversation.node="invite";conversation.finished=false;conversation.introduced=false;}
    if(state.kozin_user && !kozin){TYRANO.kag.ftag.startTag("jump",{storage:"kozin.ks"});return;}
    function auto(){if(TYRANO.kag.nirSave)TYRANO.kag.nirSave.autosave("dm");}
    function otherReservation(){return state.characters.find(function(c){var v=state.conversations[c.id],p=(state.realworld_progress||{})[c.id+"_first_meeting"];return c.id!==user.id && v && v.meetingDay && !(p&&p.completed) && v.event!=="meeting_declined" && v.event!=="meeting_postponed";});}
    if(conversation.event==="call_completed" && !kozin){conversation.node="after_call";conversation.finished=false;conversation.introduced=false;conversation.event=null;}
    if(kozin && conversation.event==="kozin_call_completed"){conversation.node=user.id==="yusuke"?"route_06_after_call":"kozin_after_call";conversation.finished=false;conversation.introduced=false;conversation.event=null;}
    if(kozin && conversation.event==="kozin_meeting_completed"){conversation.node="kozin_after_meeting";conversation.finished=false;conversation.introduced=false;conversation.event=null;}

    var dm = TYRANO.kag.nirDM;
    var scheduleNodes = ["meeting_schedule","meeting_place","meeting_wait_confirmation","meeting_confirmation","meeting_wait_day","meeting_day"];
    // 未確定の相談段階では予定を作らない。旧セーブのみ引き継ぐ。
    if (!conversation.meetingDay && (scheduleNodes.indexOf(conversation.node) > 0 || conversation.event === "meeting_accepted")) {
        conversation.meetingDay = gameTime.nextSaturday(gameTime.now().day);
    }
    function overdueMeeting(){return false;}
    function targetTime(node) {
        if (!node || !node.time) return null;
        var t = node.time, now = gameTime.now();
        var day = t.day;
        if (day === 2 && t.meetingOffset === undefined) day = now.day + 1;
        if (t.relativeNext) day = now.day + 1;
        if (t.meetingOffset !== undefined) day = (conversation.meetingDay || gameTime.nextSaturday(now.day)) + t.meetingOffset;
        if (day < now.day || (day === now.day && t.hour * 60 + t.minute < now.hour * 60 + now.minute)) return now;
        return {day:day,hour:t.hour,minute:t.minute};
    }
    var scheduleModal = null;
    function askSchedule(message, options) {
        if(scheduleModal) return;
        var overlay=$("<div>").addClass("nir-talk-modal").css({position:"absolute",inset:0,zIndex:9999,background:"rgba(0,0,0,.75)",display:"flex",alignItems:"center",justifyContent:"center"});
        var panel=$("<div>").css({width:"84%",background:kozin?"#252926":"#233044",borderRadius:"24px",padding:"28px",color:"#fff",fontSize:"27px"});
        panel.append($("<div>").css({fontWeight:"bold",marginBottom:"20px"}).text("予定の確認"));
        panel.append($("<div>").css({marginBottom:"24px",whiteSpace:"pre-wrap"}).text(message));
        options.forEach(function(o){
            var button=$("<button type='button'>").css({display:"block",width:"100%",padding:"18px",marginTop:"14px",background:kozin?"#287b50":"#35679C",color:"white",border:0,borderRadius:"12px",fontSize:"26px"}).text(o.label).prop("disabled",true);
            button.on("click",function(e){e.stopPropagation();e.preventDefault();if(!isActive() || scheduleModal!==overlay)return;overlay.remove();scheduleModal=null;if(/^(戻る|閉じる|キャンセル|保留する)$/.test(o.label))NIRAudio.select();else if(o.label!=="音声設定")NIRAudio.short(o.label==="交換する"?"next":"choice");o.run();});
            panel.append(button);
        });
        overlay.on("click",function(e){e.stopPropagation();});
        overlay.append(panel);page.append(overlay);scheduleModal=overlay;
        setTimeout(function(){if(scheduleModal===overlay)panel.find("button").prop("disabled",false);},400);
    }
    function reserveMeeting(done){var other=otherReservation();if(other){askSchedule(other.name+"との予定があります。先にその予定を終えてください。",[{label:"保留する",run:function(){}}]);return;}conversation.meetingDay=gameTime.now().day+1;done();}
    function checkOtherMeeting(){return true;}
    function refreshOverdueMeeting(){}
    if (!Array.isArray(conversation.pending)) conversation.pending = [];
    if (!Array.isArray(conversation.history)) conversation.history = [];

    var route = state.story.routes[user.id];

    if (route) {
        route.stage = Math.max(route.stage,1);
    }

    var active = true;
    var busy = false;
    var transitioning = false;
    var timer = null;
    var incomingTimer = null;
    var noticeTimer = null;
    var page = $(".nir-talk-page").last();
    var lastRenderedDay = null;

    function isActive() {

        return active &&
            page.closest("body").length > 0;

    }

    // アバター

    function setAvatar(element) {

        element.empty();

        element.css("background",user.color);

        if (user.icon) {

            element.append(

                $("<img>").attr("src",user.icon).css({
                    width:"100%",
                    height:"100%",
                    objectFit:"cover"
                })

            );

        } else {

            element.append(`

                <svg width="65%" height="65%" viewBox="0 0 24 24" fill="none" stroke="#BBBBBB" stroke-width="1.5" stroke-linecap="round">

                    <circle cx="12" cy="8" r="4"/>

                    <path d="M4 21V19C4 12 20 12 20 19V21"/>

                </svg>

            `);

        }

    }

    page.find(".nir-talk-name").text(user.name);
    if(kozin){
        page.addClass("nir-kozin-talk");
        page.find(".nir-talk-back").hide();
        var menu=$("<button type='button'>").addClass("nir-kozin-menu").attr("aria-label","メニュー").text("☰");
        page.find(".nir-talk-header").append(menu);
        menu.on("click",function(e){e.stopImmediatePropagation();if(!isActive()||transitioning)return;askSchedule("KOZIN メニュー",[{label:"音声設定",run:function(){NIRAudio.open();}},{label:"セーブ・ロード",run:function(){leavePage();TYRANO.kag.nirSaveOrigin="kozin";TYRANO.kag.ftag.startTag("jump",{storage:"save.ks"});}},{label:"エンディング記録",run:function(){leavePage();TYRANO.kag.nirGalleryOrigin="kozin";TYRANO.kag.ftag.startTag("jump",{storage:"ending_gallery.ks"});}},{label:"タイトルに戻る",run:function(){askSchedule("タイトルに戻りますか？",[{label:"戻る",run:function(){leavePage();TYRANO.kag.ftag.startTag("jump",{storage:"title.ks"});}},{label:"キャンセル",run:function(){}}]);}},{label:"閉じる",run:function(){}}]);});
    }else{
        var saveMenu=$("<button type='button'>").addClass("nir-kozin-menu").attr("aria-label","セーブ・ロード").css("font-size","38px").text("☰");
        page.find(".nir-talk-header").append(saveMenu);
        saveMenu.on("click",function(e){e.stopPropagation();if(!isActive()||transitioning)return;if(busy){showNotice("返信を待っています");return;}NIRAudio.short("tap");leavePage();TYRANO.kag.nirSaveOrigin="talk";TYRANO.kag.ftag.startTag("jump",{storage:"save.ks"});});
    }

    setAvatar(page.find(".nir-talk-avatar"));

    // スクロール

    function scrollBottom() {

        var scroll = page.find(".nir-talk-scroll");

        if (scroll.length) {

            scroll.scrollTop(
                scroll[0].scrollHeight
            );

        }

    }

    // ステータス・通知

    function setStatus(text) {

        page.find(".nir-talk-status").text(text);

    }

    function showNotice(text) {

        clearTimeout(noticeTimer);

        page.find(".nir-talk-notice").text(text).show();

        noticeTimer = setTimeout(function() {

            if (isActive()) {
                page.find(".nir-talk-notice").hide();
            }

        },2200);

    }

    // シナリオ日時の適用

    function applyNodeTime(node) {

        if (!node || !node.time) {
            return true;
        }

        var time = targetTime(node);

        var result = gameTime.moveTo(
            time.day,
            time.hour,
            time.minute
        );

        if (result === false) {

            console.warn(
                "NIR 指定日時に移動できません",
                time
            );

            return false;

        }

        return true;

    }

    // 日付区切り

    function renderDate(message) {
        var day=message.time && message.time.day;
        if(!Number.isInteger(day)) return;
        var previous=lastRenderedDay;
        lastRenderedDay=day;
        if(previous===null || day<=previous) return;
        var diff=day-previous;
        page.find(".nir-talk-history").append($("<div>").addClass("nir-talk-date").append($("<span>").text(diff===1?"翌日":diff+"日後")));
    }

    // 時刻表示

    function createTimeLabel(message) {

        return $("<span>")
            .addClass("nir-talk-time")
            .text(
                message.time
                    ? gameTime.formatTime(message.time)
                    : "--:--"
            );

    }

    // 通話履歴

    function renderCallRecord(message) {

        var item = $(`
            <div class="nir-talk-call-record">

                <div class="nir-talk-record-icon">

                    <svg width="35" height="35" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round">

                        <path d="M22 16.92v3a2 2 0 0 1-2.18 2 19.79 19.79 0 0 1-8.63-3.07 19.5 19.5 0 0 1-6-6 19.79 19.79 0 0 1-3.07-8.67A2 2 0 0 1 4.11 2h3a2 2 0 0 1 2 1.72c.13.96.36 1.9.69 2.81a2 2 0 0 1-.45 2.11L8.09 9.91a16 16 0 0 0 6 6l1.27-1.26a2 2 0 0 1 2.11-.45c.91.33 1.85.56 2.81.69A2 2 0 0 1 22 16.92z"/>

                    </svg>

                </div>

                <div style="flex:1;min-width:0;">

                    <div class="nir-talk-record-title" style="font-size:27px;font-weight:bold;"></div>

                    <div class="nir-talk-record-detail" style="margin-top:8px;color:#8D9BAE;font-size:23px;"></div>

                </div>

            </div>
        `);

        var text = message.text || "";

        if (text.indexOf("音声通話 ") === 0) {

            item.find(".nir-talk-record-title")
                .text("音声通話");

            item.find(".nir-talk-record-detail")
                .text(text.replace("音声通話 ",""));

        } else {

            item.find(".nir-talk-record-title")
                .text(text);

            item.find(".nir-talk-record-detail")
                .text("音声通話");

            item.find(".nir-talk-record-icon")
                .css("color","#EF6680");

        }

        item.append(createTimeLabel(message));

        page.find(".nir-talk-history").append(item);

        scrollBottom();

    }

    // メッセージ表示

    function renderMessage(message) {

        renderDate(message);

        if (message.type === "call") {

            renderCallRecord(message);

            return;

        }

        var outgoing = message.sender === "player";

        var row = $("<div>").addClass(
            "nir-talk-message " +
            (outgoing
                ? "nir-talk-outgoing"
                : "nir-talk-incoming")
        );

        var bubble = $("<div>")
            .addClass("nir-talk-bubble")
            .text(message.text);

        var timeLabel = createTimeLabel(message);

        if (outgoing) {

            row.append(timeLabel);
            row.append(bubble);

        } else {

            var avatar = $("<div>")
                .addClass("nir-talk-small-avatar");

            setAvatar(avatar);

            row.append(avatar);
            row.append(bubble);
            row.append(timeLabel);

        }

        page.find(".nir-talk-history").append(row);

        scrollBottom();

    }

    // メッセージ保存
    // プレイヤー名を変換してから履歴に保存する

    function addMessage(sender,text) {

        if (sender === "player") {
            NIRAudio.short("send");
            gameTime.advance(1);
        }

        var message = {
            sender:sender,
            text:resolveText(text),
            time:gameTime.now()
        };

        conversation.history.push(message);

        renderMessage(message);

    }

    conversation.history.forEach(renderMessage);

    // 画面移動

    function leavePage() {

        auto();
        active = false;
        dm.detach(conversation);

        clearTimeout(timer);
        clearTimeout(incomingTimer);
        clearTimeout(noticeTimer);

    }

    function transitionTo(storage,text,duration) {

        if (!isActive() || transitioning) {
            return;
        }

        transitioning = true;
        busy = true;

        clearTimeout(incomingTimer);

        updateCallButton();

        page.find(".nir-talk-choices")
            .find("button")
            .prop("disabled",true);

        page.find(".nir-talk-transition")
            .text(text)
            .css("display","flex")
            .hide()
            .fadeIn(500);

        timer = setTimeout(function() {

            if (!isActive()) return;

            leavePage();

            TYRANO.kag.ftag.startTag("jump",{
                storage:storage
            });

        },duration);

    }

    // 時間経過ボタン

    function advanceStory(choice) {

        if (!isActive() ||
            busy ||
            transitioning) {

            return;

        }

        var nextNode = dialogue[choice.next];

        if (!nextNode) {

            showNotice(
                "次のシナリオが見つかりません"
            );

            return;

        }

        if (overdueMeeting() && scheduleNodes.indexOf(conversation.node) >= 0) { refreshOverdueMeeting(); return; }
        var target = targetTime(nextNode);
        if (!checkOtherMeeting(target)) return;
        busy = true;
        transitioning = true;

        updateCallButton();

        page.find(".nir-talk-choices")
            .find("button")
            .prop("disabled",true);

        var transitionText = "";

        if (nextNode.time) {

            transitionText =
                gameTime.formatDateTime(
                    target
                );

        }

        page.find(".nir-talk-transition")
            .text(transitionText)
            .css("display","flex")
            .hide()
            .fadeIn(400);

        timer = setTimeout(function() {

            if (!isActive()) return;

            conversation.node = choice.next;
            conversation.introduced = false;
            conversation.finished = false;
            conversation.pending = [];

            page.find(".nir-talk-transition").fadeOut(
                400,
                function() {

                    if (!isActive()) return;

                    transitioning = false;

                    startNode();

                }
            );

        },1200);

    }

    // 通話

    function openCall(mode) {

        if (!isActive() || transitioning) {
            return;
        }

        state.selected_user = user.id;
        state.call_mode = mode;
        state.call_id = kozin ? "kozin_call" : "first_call";

        leavePage();

        TYRANO.kag.ftag.startTag("jump",{
            storage:"call.ks"
        });

    }

    function canCall() {
        if(kozin && !(route && route.ending))return conversation.event==="kozin_call_ready" || conversation.event==="call_interrupted" || conversation.event==="call_missed";

        if (user.call_completed && !kozin) {
            return false;
        }

        if (route && route.ending) {
            return false;
        }

        var event = conversation.event;

        return event === "call_postponed" ||
            event === "call_declined" ||
            event === "call_missed" ||
            event === "call_interrupted";

    }

    function updateCallButton() {

        var enabled =
            canCall() &&
            !busy &&
            !transitioning;

        page.find(".nir-call-hint").toggle(enabled && ((user.id === "felt" && !kozin) || (user.id === "yusuke" && kozin)));
        page.find(".nir-talk-call").attr("title",enabled ? "通話できます。通話マークを押してください" : "通話").css(
            "color",
            enabled
                ? "#78A9FF"
                : "#526681"
        );

    }

    // 自動着信

    function scheduleIncomingCall() {

        if (user.call_completed ||
            transitioning ||
            (route && route.ending)) {

            return;

        }

        if (conversation.event !== "call_accepted") {
            return;
        }

        if (conversation.incoming_triggered) {
            return;
        }

        setStatus("相手からの返信を待っています");

        clearTimeout(incomingTimer);

        incomingTimer = setTimeout(function() {

            if (!isActive() || transitioning) {
                return;
            }

            if (conversation.event !== "call_accepted") {
                return;
            }

            conversation.incoming_triggered = true;

            openCall("incoming");

        },2200);

    }

    // ストーリー進行度

    function updateStoryStage() {

        if (!route) return;

        if (
            conversation.node === "relationship" ||
            conversation.node === "meeting"
        ) {

            route.stage = Math.max(
                route.stage,4
            );

        }

        if (
            conversation.finished &&
            conversation.event === "meeting_accepted"
        ) {

            route.stage = Math.max(
                route.stage,5
            );

        }

        if (
            conversation.event === "meeting_completed"
        ) {

            route.stage = Math.max(
                route.stage,6
            );

        }

    }

    // 現実世界イベントの確認

    function canMeet() {

        if (!conversation.finished) {
            return false;
        }

        if (route && route.ending) {
            return false;
        }

        if (
            !routeScene() && conversation.event !== (kozin ? "kozin_meeting_ready" : "meeting_accepted")
        ) {
            return false;
        }

        if (
            conversation.pending &&
            conversation.pending.length > 0
        ) {
            return false;
        }

        var key = user.id + "_" + (routeSceneId() || (kozin ? "kozin_meeting" : "first_meeting"));

        var progress =
            state.realworld_progress
                ? state.realworld_progress[key]
                : null;

        return !progress ||
            !progress.completed;

    }

    // 現実世界への移行

    var meetingPriority=false;
    function openMeeting() {

        if (!isActive() || busy || transitioning) {

            return;

        }

        if (overdueMeeting()) {
            refreshOverdueMeeting();
            return;
        }
        if (!canMeet()) return;
        if(routeScene()){
            var id=routeSceneId(), scene=routeScene();
            applyRouteDay(id);
            var now=gameTime.now();
            gameTime.moveTo(now.day,scene.startHour||13,0);
            state.selected_user=user.id;state.realworld_id=id;auto();
            transitionTo("realworld.ks",scene.trigger==="auto"?((scene.gapDays||0)+"日後　外出"):"待ち合わせ",1000);return;
        }
        if(!kozin && otherReservation() && !conversation.meetingDay){showNotice("別の予定を先に終えてください");return;}
        var now=gameTime.now();var day=conversation.meetingDay || now.day+1;
        if(day<now.day || (day===now.day && now.hour>=17)) day=now.day+1;
        conversation.meetingDay=day;
        if(day>now.day || now.hour<13) gameTime.moveTo(day,13,0);
        var elapsed=day-now.day;
        state.selected_user=user.id;state.realworld_id=kozin?"kozin_meeting":"first_meeting";auto();
        transitionTo(
            "realworld.ks",
            (elapsed===1?"翌日":elapsed>1?elapsed+"日後":"約束の日")+"　待ち合わせ",
            1600
        );

    }

    function showMeetingButton() {

        var button = $("<button>")
            .addClass("nir-talk-meeting")
            .text(routeScene() && routeScene().trigger==="auto" ? "次の場面へ進む" : overdueMeeting() ? "予定を組み直す" : "待ち合わせ場所へ向かう");

        button.on("click",function(e) {

            e.stopPropagation();

            if(isActive()&&!busy&&!transitioning)NIRAudio.short("next");
            openMeeting();

        });

        page.find(".nir-talk-choices").append(button);

    }

    // デモ版終了判定

    function canFinishDemo() {

        if (!conversation.finished) {
            return false;
        }

        if (
            conversation.pending &&
            conversation.pending.length > 0
        ) {
            return false;
        }

        if (route && route.ending) {
            return false;
        }

        return conversation.event === "demo_completed";

    }

    // デモ版終了画面への移行

    function openDemoEnd() {

        if (!isActive() ||
            busy ||
            transitioning ||
            !canFinishDemo()) {

            return;

        }

        transitionTo(
            "demo_end.ks",
            "",
            1600
        );

    }

    // デモ版終了ボタン

    function showDemoEndButton() {

        var button = $("<button>")
            .addClass("nir-talk-demo-end")
            .text("体験版を終了する");

        button.on("click",function(e) {

            e.stopPropagation();

            if(isActive()&&!busy&&!transitioning)NIRAudio.short("next");
            openDemoEnd();

        });

        page.find(".nir-talk-choices").append(button);

    }

    // エンディング判定

    function getEndingRule() {

        if (!conversation.finished) {
            return null;
        }

        if (
            conversation.pending &&
            conversation.pending.length > 0
        ) {
            return null;
        }

        if (route && route.ending) {
            return null;
        }

        // デモ版終了と正式版エンディングを分離する

        if (conversation.event === "demo_completed") {
            return null;
        }

        var data = state.ending_data
            ? state.ending_data[user.id]
            : null;

        if (!data || !data.rules || !data.endings) {
            return null;
        }

        var affection = user.affection || 0;

        var rule = data.rules.find(function(rule) {

            if (
                rule.event !== conversation.event
            ) {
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

            return !!data.endings[rule.ending];

        });

        return rule || null;

    }

    // エンディングへの移行

    function openEnding() {

        if (!isActive() ||
            busy ||
            transitioning ||
            !getEndingRule()) {

            return;

        }

        state.selected_user = user.id;

        transitionTo(
            "ending.ks",
            "",
            1200
        );

    }

    function showEndingButton() {

        var button = $("<button>")
            .addClass("nir-talk-ending")
            .text("エンディングへ進む");

        button.on("click",function(e) {

            e.stopPropagation();

            if(isActive()&&!busy&&!transitioning)NIRAudio.short("next");
            openEnding();

        });

        page.find(".nir-talk-choices").append(button);

    }

    // 会話終了

    function showFinishedState() {

        busy = false;

        page.find(".nir-talk-choices").empty();

        page.find(".nir-talk-typing").hide();

        updateStoryStage();

        if (route && route.ending) {

            setStatus(
                "この物語は終了しました"
            );

        } else if (!kozin && (conversation.event === "meeting_completed" || conversation.event === "demo_completed")) {
            setStatus("連絡先交換の提案");
            if(!conversation.exchangeOffered){
                var exchangeLines = {
                    felt: "もしよろしければ、KOZINでも連絡を取らせていただけませんか？",
                    zex: "今後の連絡にはKOZINを使うとしよう。連絡先を交換するぞ。",
                    yusuke: "よかったら、KOZINの連絡先を交換しないか？",
                    detective: "今後の調査に備えて、KOZINの連絡先を交換しておこうか。",
                    shiori: "よかったら、KOZINでもお話しできませんか？",
                    moka: "ねえねえ、KOZIN交換しない？"
                };
                conversation.exchangeOffered=true;
                addMessage(user.id,exchangeLines[user.id] || "KOZINの連絡先を交換しませんか？");
                auto();
            }
            var accept=$('<button>').addClass('nir-talk-choice').text('連絡先を交換する').on('click',function(){NIRAudio.short('next');askSchedule("交換するとこの相手の個別ルートへ進み、NIRには戻れません。",[{label:"交換する",run:function(){state.kozin_user=user.id;conversation.snsHistory=conversation.history;conversation.history=[];conversation.node="kozin_start";conversation.finished=false;conversation.introduced=false;conversation.event=null;conversation.pending=[];conversation.meetingDay=null;auto();leavePage();TYRANO.kag.ftag.startTag("jump",{storage:"kozin.ks"});}},{label:"戻る",run:function(){}}]);});
            var defer=$('<button>').addClass('nir-talk-choice').text('今は保留する').on('click',function(){NIRAudio.select();auto();leavePage();TYRANO.kag.ftag.startTag("jump",{storage:"chat.ks"});});
            page.find('.nir-talk-choices').append(accept,defer);
        } else if (canFinishDemo()) {

            setStatus(
                "体験版のストーリーはここまでです"
            );

            showDemoEndButton();

        } else if (canMeet()) {

            setStatus(
                routeScene() && routeScene().trigger==="auto" ? "物語を進める" : overdueMeeting() ? "予定の再調整が必要です" : "約束の日へ進む"
            );

            showMeetingButton();

        } else if (getEndingRule()) {

            setStatus(
                "物語の結末へ"
            );

            showEndingButton();

        } else if (user.id === "moka" && conversation.event === "moka_intro_complete") {

            setStatus("次の交流へ進めます");
            var nextButton = $("<button>").addClass("nir-talk-demo-end").text("翌日の交流へ進む");
            nextButton.on("click",function(e) {
                e.stopPropagation();
                NIRAudio.short("next");advanceStory({next:"day2"});
            });
            page.find(".nir-talk-choices").append(nextButton);

        } else if (user.id === "moka" && conversation.event === "moka_call_followup_complete") {
            setStatus("次の交流へ進めます");
            var dateButton = $("<button>").addClass("nir-talk-demo-end").text("翌日の交流へ進む");
            dateButton.on("click",function(e){e.stopPropagation();NIRAudio.short("next");advanceStory({next:"date_invite"});});
            page.find(".nir-talk-choices").append(dateButton);
        } else if (conversation.event === "call_accepted" && !user.call_completed) {
            setStatus("着信を待っています");
        } else if (canCall()) {

            setStatus(
                "電話アイコンから通話できます"
            );

        } else {

            setStatus(
                "現在返信できるメッセージはありません"
            );

        }

        updateCallButton();

        scheduleIncomingCall();

    }

    // 選択肢

    var reservationConfirmed=false;
    function showChoices() {

        if (!isActive()) return;

        busy = false;

        page.find(".nir-talk-choices").empty();

        updateStoryStage();

        if (conversation.finished) {

            showFinishedState();

            return;

        }

        if (scheduleNodes.indexOf(conversation.node) > 0 && overdueMeeting()) {
            setStatus("予定の再調整が必要です"); page.find(".nir-talk-choices").empty(); showMeetingButton();
            return;
        }
        var node = dialogue[conversation.node];

        if (!node) {

            conversation.finished = true;

            showFinishedState();

            return;

        }

        var choices = node.choices || [];

        var onlyAdvance =
            choices.length > 0 &&
            choices.every(function(choice) {

                return choice.advanceOnly === true;

            });

        setStatus(
            onlyAdvance
                ? "次の会話へ進む"
                : "返信を選択してください"
        );

        updateCallButton();

        choices.forEach(function(choice) {

            var button = $("<button>")
                .addClass(
                    choice.advanceOnly
                        ? "nir-talk-advance"
                        : "nir-talk-choice"
                )
                .text(resolveText(choice.text));

            button.on("click",function(e) {

                e.stopPropagation();

                if (busy ||
                    transitioning ||
                    !isActive()) {

                    return;

                }

                // 時間経過ボタンはDMに記録しない

                if (choice.advanceOnly === true) {

                    NIRAudio.short('next');
                    advanceStory(choice);

                    return;

                }

                if (scheduleNodes.indexOf(conversation.node) > 0 && overdueMeeting()) { refreshOverdueMeeting(); return; }
                if (!reservationConfirmed && ((choice.next === "meeting_place" && conversation.node === "meeting_schedule") || (choice.event === "meeting_accepted" && !conversation.meetingDay))) {
                    reserveMeeting(function(){reservationConfirmed=true;button.trigger("click");reservationConfirmed=false;});return;
                }
                busy = true;

                page.find(".nir-talk-choices").empty();

                if (!(choice.event && /^route_ready_/.test(choice.event) && state.realworld_dialogues[user.id][choice.event.substring(12)].trigger==="auto")) addMessage("player",choice.text);

                user.affection =
                    (user.affection || 0) +
                    (choice.affection || 0);

                user.progress =
                    (user.progress || 0) + 1;

                conversation.pending =
                    (choice.replies || []).map(function(t){return String(t).replace(/\{meetingDate\}/g,function(){return gameTime.meetingLabel(conversation.meetingDay || gameTime.nextSaturday(gameTime.now().day));});});

                conversation.node = choice.next;

                conversation.introduced = false;

                if (choice.event) {

                    conversation.event =
                        choice.event;

                }

                if (choice.next === null) {

                    conversation.finished = true;

                }

                auto();
                updateCallButton();
                if(kozin && routeScene() && routeScene().trigger==="auto" && !conversation.pending.length){busy=false;NIRAudio.short("next");openMeeting();return;}

                deliverPending();

            });

            page.find(".nir-talk-choices").append(button);

        });

    }

    // 時間差メッセージ

    function deliverPending() {

        if (!isActive()) return;

        if (conversation.pending.length === 0) {

            page.find(".nir-talk-typing").hide();

            if (conversation.finished) {

                showFinishedState();

            } else if (!conversation.introduced) {

                startNode();

            } else {

                showChoices();

            }

            return;

        }

        busy = true;

        updateCallButton();

        setStatus("返信を待っています");

        page.find(".nir-talk-typing").show();

        scrollBottom();

        dm.kick();

    }

    // 次の会話

    function startNode() {

        if (scheduleNodes.indexOf(conversation.node) > 0 && overdueMeeting()) {
            setStatus("予定の再調整が必要です"); page.find(".nir-talk-choices").empty(); showMeetingButton();
            return;
        }
        var node = dialogue[conversation.node];
        if(kozin && node){
            var id=conversation.node==="kozin_start"?"route_01":conversation.node;
            if(/^route_\d+$/.test(id)) applyRouteDay(id);
        }

        if (!node) {

            conversation.finished = true;

            showFinishedState();

            return;

        }

        // 初回のみシナリオ日時を適用

        if (!conversation.introduced) {

            if (!checkOtherMeeting(targetTime(node)) || !applyNodeTime(node)) { setStatus("先に予定を確認してください"); return; }

            if(kozin && user.id==="yusuke" && conversation.node==="route_06_after_call") conversation.routeDayApplied="route_06";
            conversation.introduced = true;

            conversation.pending =
                (node.messages || []).map(function(t){return String(t).replace(/\{meetingDate\}/g,function(){return gameTime.meetingLabel(conversation.meetingDay || gameTime.nextSaturday(gameTime.now().day));});});

        }

        auto();
        deliverPending();

    }

    // DM一覧へ戻る

    page.find(".nir-talk-back").on("click",function(e) {

        e.stopPropagation();

        if (!isActive() || transitioning) {
            return;
        }

        leavePage();

        TYRANO.kag.ftag.startTag("jump",{
            storage:"chat.ks"
        });

    });

    // 電話アイコン

    page.find(".nir-talk-call").on("click",function(e) {

        e.stopPropagation();

        if (!isActive() || transitioning) {
            return;
        }

        if (route && route.ending) {

            showNotice(
                "この物語は終了しました"
            );

            return;

        }

        if (busy) {

            showNotice(
                "相手の返信を待っています"
            );

            return;

        }

        if (canFinishDemo()) {

            showNotice(
                "体験版のストーリーはここまでです"
            );

            return;

        }

        if (user.call_completed && !kozin) {

            showNotice(
                "次の通話はまだできません"
            );

            return;

        }

        if (!canCall()) {

            showNotice(
                "まだ通話できません"
            );

            return;

        }

        conversation.incoming_triggered = true;

        openCall("outgoing");

    });

    // 初期表示・共通受信処理へ画面を接続

    dm.attach(user.id,conversation,isActive,function(message) {
        renderMessage(message);
    },function() {
        deliverPending();
    },function() {
        if (!isActive() || transitioning) return false;
        leavePage();
        return true;
    });

    if (conversation.pending.length > 0) {

        deliverPending();

    } else if (conversation.finished) {

        showFinishedState();

    } else if (!conversation.introduced) {

        startNode();

    } else {

        showChoices();

    }

    scrollBottom();

    // 可変レイアウト適用後のスクロール位置調整

    window.requestAnimationFrame(function() {

        window.requestAnimationFrame(function() {

            if (isActive()) {

                scrollBottom();

            }

        });

    });

})();

[endscript]

[s]
