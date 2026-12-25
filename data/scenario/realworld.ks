
; NIR 現実世界イベントシステム・可変レイアウト・オートセーブ対応
; キャラクター表示名・プレイヤー名変換対応
; 仮人物シルエット廃止・背景のみの表示対応
; 画像差分更新・DOM参照キャッシュによる描画軽量化

[clearfix]
[cm]
[layopt layer="message" visible=false]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="realworld_dialogues.ks"]
[call storage="yusuke_fight.ks"]

[html left="0" top="0"]

<style>

.nir-real-page {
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

.nir-real-background {
    position:absolute;
    inset:0;
    background:linear-gradient(180deg,#536681,#141C29);
    background-position:center;
    background-size:cover;
    background-repeat:no-repeat;
}

.nir-real-page.nir-yusuke-blackout .nir-real-background {background:#000 !important;}

.nir-real-character {
    position:absolute;
    left:0;
    top:270px;
    width:720px;
    height:calc(900px + var(--nir-extra-height,0px));
    background-position:center bottom;
    background-repeat:no-repeat;
    background-size:contain;
    pointer-events:none;
}

.nir-real-location {
    position:absolute;
    top:35px;
    left:30px;
    padding:18px 28px;
    border-radius:16px;
    background:rgba(20,28,41,0.85);
    font-size:26px;
}

.nir-real-location-name {
    font-size:26px;
    font-weight:bold;
}

.nir-real-datetime {
    margin-top:8px;
    font-size:20px;
    color:#B5C2D5;
}

.nir-real-panel {
    position:absolute;
    left:25px;
    bottom:25px;
    width:670px;
    min-height:300px;
    max-height:calc(100% - 200px);
    padding:30px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:24px;
    background:rgba(20,28,41,0.95);
    overflow-y:auto;
    overflow-x:hidden;
    touch-action:pan-y;
    overscroll-behavior:contain;
}

.nir-real-speaker {
    margin-bottom:20px;
    color:#78A9FF;
    font-size:30px;
    font-weight:bold;
}

.nir-real-text {
    min-height:100px;
    font-size:30px;
    line-height:1.7;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
}

.nir-real-choices {
    margin-top:20px;
}

.nir-real-choice {
    display:block;
    width:100%;
    min-height:75px;
    margin-top:12px;
    padding:15px 20px;
    box-sizing:border-box;
    border:2px solid #526681;
    border-radius:16px;
    background:#202D40;
    color:#EEEEEE;
    font-size:26px;
    cursor:pointer;
}

.nir-real-choice:active {
    background:#344D75;
    border-color:#78A9FF;
}

.nir-real-next {
    display:block;
    width:100%;
    min-height:70px;
    margin-top:20px;
    border:none;
    border-radius:16px;
    background:#344D75;
    color:#EEEEEE;
    font-size:26px;
    cursor:pointer;
}

.nir-real-transition {
    display:none;
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background:#101010;
    color:#EEEEEE;
    font-size:36px;
    letter-spacing:3px;
    align-items:center;
    justify-content:center;
    z-index:200;
    pointer-events:auto;
}

.nir-real-save {position:absolute;top:35px;right:30px;z-index:20;padding:16px 22px;border:1px solid #526681;border-radius:16px;background:rgba(20,28,41,.90);color:#eee;font-size:22px;cursor:pointer;}

.nir-manners-diagram {
    margin:16px 0 8px;
    padding:12px;
    border:1px solid #526681;
    border-radius:16px;
    background:#e9dfca;
}
.nir-manners-diagram svg {display:block;width:100%;height:auto;max-height:260px;}
</style>

<div class="nir-real-page" data-nir-responsive="realworld">

    <div class="nir-real-background"></div>

    <div class="nir-real-character"></div>

    <div class="nir-real-location">

        <div class="nir-real-location-name"></div>

        <div class="nir-real-datetime"></div>

    </div>

    <button class="nir-real-audio" style="position:absolute;top:105px;right:30px;z-index:20;padding:12px;background:#202c40;color:white;border:1px solid #526681;border-radius:12px;font-size:20px">音声設定</button>
    <button class="nir-real-save">セーブ・ロード</button>
    <div class="nir-real-panel">

        <div class="nir-real-speaker"></div>

        <div class="nir-real-text"></div>

        <div class="nir-real-choices"></div>

        <button class="nir-real-next">

            次へ ▾

        </button>

    </div>

    <div class="nir-real-transition"></div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;
    var state = kag.stat.f;
    var gameTime = kag.nirTime;

    var user = state.characters.find(function(c) {
        return c.id === state.selected_user;
    });

    var conversation =
        user ? state.conversations[user.id] : null;

    var userScenes =
        user ? state.realworld_dialogues[user.id] : null;

    var sceneId =
        state.realworld_id || "first_meeting";

    var scenario =
        userScenes ? userScenes[sceneId] : null;

    if (!user || !user.romance ||
        !conversation || !scenario) {

        kag.ftag.startTag("jump",{
            storage:"chat.ks"
        });

        return;

    }

    if (!state.realworld_progress) {
        state.realworld_progress = {};
    }

    var progressKey =
        user.id + "_" + sceneId;

    if (!state.realworld_progress[progressKey]) {

        state.realworld_progress[progressKey] = {
            node:scenario.start,
            completed:false,
            started:false,
            startedTime:null,
            endedTime:null,
            returnedTime:null,
            location:"",
            background:null,
            character:null
        };

    }

    var progress =
        state.realworld_progress[progressKey];
    if (!scenario.nodes[progress.node] && !progress.completed) progress.node=scenario.start;

    // 現在の画面だけを操作する

    var page = $(".nir-real-page").last();
    state.current_page="realworld";

    // DOM参照を保持する

    var ui = {

        background:
            page.find(".nir-real-background"),

        character:
            page.find(".nir-real-character"),

        location:
            page.find(".nir-real-location-name"),

        datetime:
            page.find(".nir-real-datetime"),

        panel:
            page.find(".nir-real-panel"),

        speaker:
            page.find(".nir-real-speaker"),

        text:
            page.find(".nir-real-text"),

        choices:
            page.find(".nir-real-choices"),

        next:
            page.find(".nir-real-next"),

        transition:
            page.find(".nir-real-transition")

    };

    // 現在表示している内容を保持する
    // セーブデータには保存しない

    var rendered = {

        background:undefined,

        character:undefined,

        location:undefined,

        datetime:undefined

    };

    var active = true;
    var locked = false;
    var currentNode = null;
    var previousLocation,previousNode;
    var audio = null;

    page.find(".nir-real-audio").on("click",function(e){e.stopPropagation();if(isActive())NIRAudio.open();});
    page.find(".nir-real-save").on("click",function(e){
        e.stopPropagation();
        if(!isActive() || locked || !currentNode || progress.completed) return;
        active=false;
        stopAudio();
        NIRAudio.scene(null,null,null);
        kag.nirSaveOrigin="realworld";
        kag.ftag.startTag("jump",{storage:"save.ks"});
    });

    function isActive() {

        return active &&
            page.closest("body").length > 0;

    }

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

    // テキスト内のプレイヤー名を変換

    function resolveText(text) {

        if (
            text === null ||
            typeof text === "undefined"
        ) {

            return "";

        }

        return String(text).replace(
            /\{player\}|\{pronoun\}/g,
            function(token) {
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

    // 内部識別子から話者の表示名を取得

    function resolveSpeaker(speaker) {

        if (!speaker) {

            return "";

        }

        if (speaker === "player") {

            return getPlayerName() + "（主人公）";

        }

        var character = state.characters.find(
            function(c) {

                return c.id === speaker;

            }
        );

        if (character && character.name) {

            return character.name;

        }

        return resolveText(speaker);

    }

    // 日時の適用

    function applyTime(time) {

        if (!time) {
            return true;
        }

        var result = gameTime.moveTo(
            (conversation.meetingDay || time.day) + (time.dayOffset || 0),
            time.hour,
            time.minute
        );

        if (result === false) {

            console.warn(
                "NIR 現実世界の指定日時に移動できません",
                time
            );

            return false;

        }

        return true;

    }

    // イベント開始時刻

    function initializeSceneTime() {

        if (progress.started) {
            return;
        }

        applyTime(scenario.startTime);

        progress.started = true;

        progress.startedTime = gameTime.now();

    }

    // 日時表示
    // 変化した場合のみ更新

    function renderDateTime() {

        var datetime =
            gameTime.formatDateTime(
                gameTime.now()
            );

        if (rendered.datetime !== datetime) {

            ui.datetime.text(datetime);

            rendered.datetime = datetime;

        }

    }

    // 音声処理

    function stopAudio() {

        if (audio) {

            NIRAudio.release(audio);
            audio.pause();
            audio.currentTime = 0;
            audio = null;

        }

    }

    function playVoice(file) {

        stopAudio();

        if (!file ||
            state.voice_enabled === false) {

            return;

        }

        try {

            audio = NIRAudio.createAudio(
                "./data/sound/" + file
            );

            NIRAudio.track(audio,1,false);
            var result = audio.play();

            if (result && result.catch) {

                result.catch(function(){});

            }

        } catch(error) {}

    }

    // デート完了時のオートセーブ

    function saveCompletedMeeting() {

        if (
            !kag.nirSave ||
            typeof kag.nirSave.autosave !== "function"
        ) {

            console.warn(
                "NIR Meeting Autosave: 保存システムがありません"
            );

            return;

        }

        try {

            var result = kag.nirSave.autosave(
                "meeting_completed"
            );

            if (result.success) {

                console.log(
                    "NIR Meeting Autosave: 保存完了"
                );

            } else if (result.skipped) {

                console.log(
                    "NIR Meeting Autosave: 保存を省略",
                    result.reason
                );

            } else {

                console.warn(
                    "NIR Meeting Autosave: 保存失敗",
                    kag.nirSave.getLastError()
                );

            }

        } catch(error) {

            console.warn(
                "NIR Meeting Autosave:",error
            );

        }

    }

    // 背景・立ち絵・場所・日時
    // 変更された項目だけを更新する

    // Scene-local image cache. Never stored in save data.
    var imageCache = Object.create(null);
    var visualVersion = {background:0, character:0};
    var requested = {background:undefined, character:undefined};

    function visualURL(folder,filename) {
        var revised = user.id === "yusuke" && /^(yusuke_reveal|yusuke_ink_pasta|yusuke_restaurant_smile|beach_seawall_evening|convenience_store_exterior_night)\.png$/.test(filename);
        var rev41 = user.id === "yusuke" && /^(yusuke_cafe|yusuke_rescue_stand|yusuke_good_scarf)\.png$/.test(filename);
        return "./data/nir_light/" + folder + "/" + filename.replace(/\.[^.]+$/,"") + ".webp?v=" + (user.id === "yusuke" && filename === "yusuke_good_scarf.png" ? "43" : rev41 ? "41" : revised ? "38" : "13");
    }
    function loadVisual(url) {
        if (imageCache[url]) return imageCache[url];
        var image = new Image();
        var entry = {image:image, ready:false, promise:null};
        imageCache[url] = entry;
        entry.promise = new Promise(function(resolve) {
            function finish(ok) {
                entry.ready = ok;
                if (!ok) delete imageCache[url];
                resolve(ok);
            }
            image.onload = function() {
                if (typeof image.decode === "function") {
                    image.decode().then(function(){finish(true);},function(){finish(true);});
                } else {
                    finish(true);
                }
            };
            image.onerror = function(){finish(false);};
            image.src = url;
        });
        return entry;
    }

    function updateVisual(kind, filename) {
        if (requested[kind] === filename) return;
        requested[kind] = filename;
        var version = ++visualVersion[kind];
        var target = ui[kind];
        if (!filename) {
            if (kind === "background") {
                target.css("background-image","linear-gradient(180deg,#536681,#141C29)");
            } else {
                target.css("background-image","none").hide();
            }
            rendered[kind] = null;
            return;
        }
        var url = visualURL(kind === "background" ? "bgimage" : "fgimage", filename);
        var entry = loadVisual(url);
        function apply(ok) {
            if (!isActive() || visualVersion[kind] !== version) return;
            if (!ok) {
                if (user.id === "yusuke" && url.indexOf("/nir_light/") >= 0) {
                    url = "./data/" + (kind === "background" ? "bgimage" : "fgimage") + "/" + filename + "?v=" + (filename === "yusuke_good_scarf.png" ? "43" : /^(yusuke_cafe|yusuke_rescue_stand)\.png$/.test(filename) ? "41" : "38");
                    var backup = loadVisual(url);
                    if (backup.ready) apply(true);
                    else backup.promise.then(apply);
                    return;
                }
                requested[kind] = undefined;
                console.warn("NIR image load failed:",url);
                return;
            }
            target.css("background-image","url('" + url + "')");
            if (kind === "character") target.show();
            rendered[kind] = filename;
        }
        if (entry.ready) apply(true);
        else entry.promise.then(apply);
    }

    function preloadSceneVisuals() {
        var urls = [];
        if (Object.keys(scenario.nodes).some(function(id){return /^park/.test(scenario.nodes[id].background || "");})) { ["park.png","park_evening.png","park_night.png"].forEach(function(name){urls.push(visualURL("bgimage",name));}); }
        if (user.id === "felt" && sceneId === "route_04") {
            ["felt_cake_strawberry.png","felt_cake_chocolate.png"].forEach(function(name){
                urls.push(visualURL("bgimage",name));
            });
        }
        Object.keys(scenario.nodes).forEach(function(id) {
            var node = scenario.nodes[id];
            [["bgimage",node.background],["fgimage",node.character]].forEach(function(pair) {
                if (!pair[1]) return;
                var url = visualURL(pair[0],pair[1]);
                if (urls.indexOf(url) === -1) urls.push(url);
            });
        });
        var index = 0;
        function worker() {
            if (!isActive() || index >= urls.length) return;
            loadVisual(urls[index++]).promise.then(worker);
        }
        worker();
        worker();
        worker();
    }

    function renderVisuals() {
        var location = progress.location || "";
        if (rendered.location !== location) {
            ui.location.text(location);
            rendered.location = location;
        }
        renderDateTime();
        var bgName = progress.background || null;
        if (bgName && /^park(?:_evening|_night)?\.png$/.test(bgName)) { var hour = gameTime.now().hour; bgName = hour >= 18 || hour < 6 ? "park_night.png" : hour >= 16 ? "park_evening.png" : "park.png"; }
        updateVisual("background",bgName);
        updateVisual("character",progress.character || null);
    }

    // SNSへ戻る処理

    function returnToSNS() {

        if (!isActive()) return;

        // 二重終了処理を防止

        if (progress.completed) {

            active = false;

            stopAudio();

            kag.ftag.startTag("jump",{
                storage:"talk.ks"
            });

            return;

        }

        // 帰宅後の日時まで進める

        if(scenario.durationMinutes && !(user.id === "felt" && sceneId === "route_06")) gameTime.advance(30);
        else if (user.id === "felt" && sceneId === "route_06") {}
        else applyTime(scenario.returnTime);

        progress.returnedTime = gameTime.now();

        // イベント完了

        progress.completed = true;

        if (/^route_\d+$/.test(sceneId)) {
            var nextId="route_"+("0"+(Number(sceneId.substring(6))+1)).slice(-2);
            conversation.node=user.id==="yusuke" && sceneId==="route_05" ? "rescue_call" : userScenes[nextId]?nextId:"kozin_after_meeting";
            conversation.event=null;
            conversation.introduced=false;
            conversation.pending=[];
        } else {
            conversation.event=sceneId === "kozin_meeting" ? "kozin_meeting_completed" : "meeting_completed";
        }
        conversation.meetingDay=null;

        conversation.finished = !/^route_\d+$/.test(sceneId);

        user.progress =
            (user.progress || 0) + 1;

        if (
            state.story &&
            state.story.routes &&
            state.story.routes[user.id]
        ) {

            state.story.routes[user.id].stage =
                Math.max(
                    state.story.routes[user.id].stage,
                    6
                );

        }

        active = false;

        stopAudio();

        state.current_page="home";
        // デート完了後にオートセーブ

        saveCompletedMeeting();

        // DM画面へ戻る

        kag.ftag.startTag("jump",{
            storage:"talk.ks"
        });

    }

    // イベント終了

    function finishScene() {
        NIRAudio.scene(null,null,null);
        var finalNode = scenario.nodes[progress.node];
        if (finalNode && finalNode.endingEvent) { state.kozin_user=user.id; conversation.event=finalNode.endingEvent; conversation.finished=true; conversation.meetingDay=null; progress.completed=true; state.current_page="home"; conversation.pending=[]; active=false; stopAudio(); kag.ftag.startTag("jump",{storage:"ending.ks"}); return; }

        if (!isActive()) return;

        locked = true;

        stopAudio();

        // デート終了時刻

        if(scenario.durationMinutes && !(user.id === "felt" && sceneId === "route_06")) gameTime.advance((user.id === "felt" || user.id === "yusuke") ? Math.max(0,scenario.durationMinutes - ((gameTime.now().day-progress.startedTime.day)*1440+(gameTime.now().hour-progress.startedTime.hour)*60+gameTime.now().minute-progress.startedTime.minute)) : scenario.durationMinutes);
        else applyTime(scenario.endTime);

        progress.endedTime = gameTime.now();

        renderDateTime();

        ui.next.prop("disabled",true);

        ui.choices
            .find("button")
            .prop("disabled",true);

        // 帰宅までの時間経過演出

        var returnDateTime = /^route_\d+$/.test(sceneId) ? "帰宅" : "";

        if (user.id === "felt" && sceneId === "route_06") {
            var confessionDay = (progress.startedTime || gameTime.now()).day + 5;
            var remainingDays = Math.max(0, confessionDay-gameTime.now().day);
            returnDateTime = remainingDays ? remainingDays+"日後" : "その後";
        }
        if (scenario.returnTime) {

            returnDateTime =
                gameTime.formatDateTime(
                    Object.assign({},scenario.returnTime,{day:(conversation.meetingDay || scenario.returnTime.day)+(scenario.returnTime.dayOffset || 0)})
                );

        }

        ui.transition
            .text(returnDateTime)
            .css("display","flex")
            .hide()
            .fadeIn(500);

        setTimeout(function() {

            if (!isActive()) return;

            if (user.id === "felt" && sceneId === "route_06") {
                progress.completed=true; progress.returnedTime=gameTime.now();
                conversation.node="route_07"; conversation.event=null; conversation.pending=[];
                conversation.meetingDay=null; conversation.finished=false; conversation.introduced=false;
                conversation.routeDayApplied="route_07";
                gameTime.moveTo(Math.max(gameTime.now().day,(progress.startedTime || gameTime.now()).day+5),15,0);
                state.realworld_id="route_07"; state.selected_user=user.id;
                active=false; stopAudio();
                kag.ftag.startTag("jump",{storage:"realworld.ks"});
                return;
            }
            returnToSNS();

        },1600);

    }


    // Decorative diagrams for Felt's table manners lesson. Choices remain
    // ordinary scenario nodes so saving, loading and route progression work.
    function mannersDiagram(kind) {
        var plate='<circle cx="300" cy="108" r="79" fill="#fffdf7" stroke="#a09685" stroke-width="3"/><circle cx="300" cy="108" r="59" fill="none" stroke="#d5cbb8" stroke-width="2"/>';
        var fork='<path d="M-11 -60 V-35 Q-11 -20 0 -18 Q11 -20 11 -35 V-60 M-4 -60 V-34 M4 -60 V-34 M0 -18 V60" fill="none" stroke="#516173" stroke-width="5" stroke-linecap="round"/>';
        var knife='<path d="M0 -60 Q-14 -42 -9 -10 L0 0 V60" fill="#aab4be" stroke="#516173" stroke-width="4" stroke-linejoin="round"/>';
        function utensil(shape,x,y,angle) {
            return '<g transform="translate('+x+' '+y+') rotate('+angle+')">'+shape+'</g>';
        }
        function label(x,y,t) {
            return '<text x="'+x+'" y="'+y+'" font-size="24" font-weight="bold" fill="#36414d" text-anchor="middle">'+t+'</text>';
        }
        var drawing='';
        if(kind==='napkin') {
            drawing=plate+'<rect x="400" y="50" width="85" height="115" rx="5" fill="#b77d64" stroke="#885b49" stroke-width="3"/><path d="M400 50 L485 165" stroke="#e7b9a0" stroke-width="2"/>'+label(443,199,'ナプキン');
        } else if(kind==='forks') {
            drawing=plate+utensil(fork,127,108,0)+utensil(fork,186,108,0)+utensil(knife,413,108,0)+label(127,199,'A')+label(186,199,'B');
        } else if(kind==='finish') {
            drawing='<g transform="translate(0 8)"><circle cx="150" cy="100" r="83" fill="#fffdf7" stroke="#a09685" stroke-width="3"/><circle cx="450" cy="100" r="83" fill="#fffdf7" stroke="#a09685" stroke-width="3"/>'+utensil(fork,122,97,-25)+utensil(knife,178,97,25)+utensil(fork,437,100,-35)+utensil(knife,463,100,-35)+'</g>'+label(150,219,'A')+label(450,219,'B');
        } else return null;
        return $('<div>').addClass('nir-manners-diagram').html('<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 235" aria-hidden="true">'+drawing+'</svg>');
    }

    // シナリオ表示

    function showNode(nodeId) {

        if (!isActive()) return;

        var node = scenario.nodes[nodeId];

        if (!node) {

            ui.text.text(
                "シナリオデータが見つかりません。"
            );

            ui.choices.empty();

            ui.next
                .text("SNSへ戻る")
                .show()
                .off("click")
                .on("click",function(e) {

                    e.stopPropagation();

                    active = false;

                    stopAudio();

                    kag.ftag.startTag("jump",{
                        storage:"talk.ks"
                    });

                });

            ui.panel.scrollTop(0);

            return;

        }

        locked = false;

        currentNode = node;

        progress.node = nodeId;
        if (typeof node.dayOffset === "number" && conversation.meetingDay) { var targetDay=conversation.meetingDay+node.dayOffset; if(targetDay>gameTime.now().day) gameTime.moveTo(targetDay,13,0); }

        // 場面ごとの日時を適用
        if (typeof node.elapsedMinutes === "number" && progress.startedTime) {
            var now = gameTime.now(), start = progress.startedTime;
            var elapsed = (now.day-start.day)*1440+(now.hour-start.hour)*60+now.minute-start.minute;
            if (node.elapsedMinutes > elapsed) gameTime.advance(node.elapsedMinutes-elapsed);
        }


        if (typeof node.sceneHour === "number") { gameTime.moveTo(gameTime.now().day,node.sceneHour,node.sceneMinute || 0); }
        if (node.cake) progress.cake = node.cake;
        if (node.time) {

            applyTime(node.time);

        }

        if (typeof node.location !== "undefined") {

            progress.location = node.location;

        }

        if (typeof node.background !== "undefined") {

            progress.background = node.showCake ? (progress.cake ? "felt_cake_"+progress.cake+".png" : "felt_mel_celebration.png") : node.background;

        }

        if (typeof node.character !== "undefined") {

            progress.character = node.character;

        }

        // 変更された画像のみ更新

        page.toggleClass("nir-yusuke-blackout",user.id==="yusuke" && !!node.blackout);
        renderVisuals();
        if(user.id==='felt') {
            var music=null,ambient=[],loc=progress.location||'',hour=gameTime.now().hour,minute=gameTime.now().minute||0;
            if(loc==='ファミレス')ambient=['restaurant','sea_indoor'];
            if(loc==='カラオケ')ambient=['karaoke'];
            if(loc==='ショッピングモール')ambient=['mall'];
            if(loc==='街')ambient=['road'];
            var residential=hour<6||hour>=19||(hour===18&&minute>=30)?['night']:hour>=17?['higurashi','trees']:hour>=16?['crow','trees']:hour<9?['morning']:['trees'];
            if(loc==='フェルトのアパート')ambient=residential;
            if(/自宅/.test(loc))ambient=residential.map(function(n){return n+'_indoor';});
            if(loc==='公園')ambient=hour>=19||(hour===18&&minute>=30)||hour<6?['night','trees']:hour>=16?['higurashi','trees','crow']:['trees','tsuku'];
            if(sceneId==='route_02'&&(/^manners_(q|a|b)[123]$/.test(nodeId)||/^manners_outro[23]?$/.test(nodeId)))music='manners';
            if(sceneId==='route_02'&&/^continue_end/.test(nodeId))music=null;
            if(sceneId==='route_06'){
                if(loc==='道路')ambient=hour>=19||(hour===18&&minute>=30)?['sea','night']:['sea','higurashi'];
                if(['n2','n2_extra0','n2_extra1','n2_extra2'].indexOf(nodeId)>=0)ambient=['fire'];
                if(loc==='アパート前')ambient=['fire','siren_near'];
                if(nodeId==='n2_extra3')ambient=[];
                if(['fire_stop','fire_cry','n3_extra5','n3_extra6'].indexOf(nodeId)>=0)music='fire_music';
                if(['n4','n4_extra0','n4_extra1','n4_extra2'].indexOf(nodeId)>=0)music='sad';
            }
            if(sceneId==='route_07')music='love';
            if(previousLocation!==undefined&&previousLocation!==loc)NIRAudio.stopWorld();
            if(music)ambient=[];
            // Restore indoor ambience explicitly after the manners game.
            var afterManners=sceneId==='route_02'&&/^continue_end(?:_extra[0-9]+)?$/.test(nodeId);
            if(afterManners){music=null;ambient=residential.map(function(n){return n+'_indoor';});}
            NIRAudio.scene(page[0],music,ambient,afterManners?1.6:1);
            var se=null;
            if(previousLocation!==loc&&previousLocation!==undefined){if(/自宅/.test(loc))se='door_open';else if(/自宅/.test(previousLocation))se='door_close';else if(loc==='公園')se='walk_soil';else if(loc==='街'||loc==='道路')se='walk_asphalt';else if(loc==='カラオケ')se='walk_carpet';else if(loc==='ショッピングモール'||loc==='ファミレス')se='walk_floor';}
            if(nodeId==='family_photo')se='shutter';
            if(sceneId==='route_02'&&nodeId==='continue_end')se='dishes';
            if(sceneId==='route_02'&&previousNode==='continue_end'&&nodeId!==previousNode)NIRAudio.stopWorld();
            if(sceneId==='route_06'&&nodeId==='mel_hand_extra2')se='door_close';
            if(sceneId==='route_06'&&nodeId==='fire_stop')se=null;
            if(se&&previousNode!==nodeId)NIRAudio.world(se);
            previousLocation=loc;previousNode=nodeId;
        }

        if(user.id==='yusuke') {
            var yloc=progress.location||'', ymusic=null, yambient=[];
            var yh=gameTime.now().hour;
            if(yloc==='カフェ')ymusic='yusuke_cafe';
            if(yloc==='ゲームセンター')ymusic='arcade_lobby';
            if(yloc==='イタリアンレストラン')yambient=['sea','gulls'];
            if(yloc==='コンビニ'){if(/^convenience_store(?:_evening|_night)?\.png$/.test(progress.background||''))ymusic='convenience_store';else yambient=['night'];}
            if(yloc==='海岸')yambient=['sea','gulls'];
            if(yloc==='丘')yambient=['trees','higurashi'];
            if(yloc==='公園')yambient=yh>=19||yh<6?['night','trees']:['trees','higurashi'];
            if(yloc==='自宅'||yloc==='ユウスケの自宅')yambient=yh>=19||yh<6?['night_indoor']:['trees_indoor'];
            if(yloc==='駄菓子屋')yambient=['residential_indoor'];
            if(sceneId==='route_04'&&yloc==='イタリアンレストラン'&&nodeId!=='n0'&&nodeId!=='n19')ymusic='yusuke_restaurant';
            if(yloc==='回想')ymusic='yusuke_theme';
            if(sceneId==='route_05'&&/^n([5-9]|1[0-2])$/.test(nodeId))ymusic='yusuke_rescue';
            if(sceneId==='route_07'&&/^(?:n1[0-5]|(?:good|normal)_.*)$/.test(nodeId))ymusic='yusuke_theme';
            if(previousLocation!==yloc&&previousLocation!==undefined)NIRAudio.stopWorld();
            NIRAudio.scene(page[0],ymusic,yambient);
            if(node.sound&&previousNode!==nodeId)NIRAudio.world(node.sound);
            previousLocation=yloc;previousNode=nodeId;
        }

        // 内部識別子を表示名へ変換

        var speaker = resolveSpeaker(
            node.speaker
        );

        ui.speaker
            .text(speaker)
            .toggle(speaker !== "");

        // プレイヤー名を変換して表示

        ui.text.text(
            resolveText(user.id==="yusuke"&&nodeId==="result"&&sceneId==="route_02"?({win:"……やるな。負けたよ。",lose:"今回は俺の勝ちだな。",draw:"引き分けか。いい勝負だったな。"}[progress.fightResult]||"いい勝負だったな。"):node.text)
        );

        ui.choices.empty();

        ui.next.hide();

        // 新しい会話の先頭へ戻す

        ui.panel.scrollTop(0);

        playVoice(node.voice);

        if (node.mannersDiagram) {
            var diagram = mannersDiagram(node.mannersDiagram);
            if (diagram) ui.choices.append(diagram);
        }

        if(user.id==="yusuke"&&node.minigame==="fight"){
            if(progress.fightResult){showNode(node.next);return;}
            locked=true;
            kag.nirYusukeFight(page[0],function(result){
                if(!isActive())return;
                progress.fightResult=result;
                showNode(node.next);
            },function(){
                if(!isActive()||progress.completed)return;
                // Ready screen: retain current fight node, no match result yet.
                active=false;
                stopAudio();
                NIRAudio.scene(null,null,null);
                kag.nirSaveOrigin="realworld";
                kag.ftag.startTag("jump",{storage:"save.ks"});
            });
            return;
        }

        // 選択肢

        if (node.choices && node.choices.length) {

            var fragment =
                document.createDocumentFragment();

            node.choices.forEach(function(choice) {

                var button = $("<button>")
                    .addClass("nir-real-choice")
                    .text(resolveText(choice.text));

                button.on("click",function(e) {

                    e.stopPropagation();

                    if (!isActive() || locked) {

                        return;

                    }

                    locked = true;

                    if(/^manners_[ab][123]$/.test(choice.next))NIRAudio.world(choice.next.charAt(8)==='a'?'correct':'wrong','operation');else NIRAudio.short('choice');
                    user.affection =
                        (user.affection || 0) +
                        (choice.affection || 0);

                    var destination=scenario.nodes[choice.next];
                    if(destination && destination.endingEvent && user.id !== "yusuke" && !(user.id === "felt" && (destination.endingEvent === "bad" || sceneId === "route_07"))){progress.node=choice.next;finishScene();return;}
                    showNode(choice.next);

                });

                fragment.appendChild(button[0]);

            });

            // 選択肢をまとめて追加する

            ui.choices.append(fragment);

            return;

        }

        // 次へ・終了ボタン

        ui.next
            .text(
                node.end
                    ? (user.id === "yusuke" && node.endingEvent ? "エンディングへ" : user.id === "felt" && sceneId === "route_06" ? "3日後へ" : (user.id === "felt" && sceneId === "route_07" && node.endingEvent ? "エンディングへ" : "帰宅する"))
                    : (user.id === "felt" && sceneId === "route_06" && nodeId === "n4_extra2" ? "2日後へ" : "次へ ▾")
            )
            .show()
            .off("click")
            .on("click",function(e) {

                e.stopPropagation();

                if (!isActive() || locked) {

                    return;

                }

                locked = true;
                NIRAudio.short('next');
                if (node.end) {

                    finishScene();

                } else {

                    showNode(node.next);

                }

            });

    }

    // 完了済みイベントの再実行を防止

    if (progress.completed) {

        kag.ftag.startTag("jump",{
            storage:"talk.ks"
        });

        return;

    }

    // デート開始日時を適用

    initializeSceneTime();

    // シナリオ開始

    showNode(progress.node);

    preloadSceneVisuals();

})();

[endscript]

[s]
