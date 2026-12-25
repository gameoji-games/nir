; NIR ホーム画面・オートセーブ対応

[if exp="f.kozin_user"]
[jump storage="kozin.ks"]
[endif]
[clearfix]
[cm]
[layopt layer="message" visible=false]

[eval exp="f.current_page = 'home'"]

[call storage="characters.ks"]
[call storage="time.ks"]
[call storage="dm_system.ks"]

[html left="0" top="0"]

<style>

.nir-home {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:1280px;
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:auto;
}

.nir-home-header {
    position:absolute;
    top:25px;
    left:30px;
    width:660px;
    height:80px;
    display:flex;
    align-items:center;
    gap:25px;
}

.nir-logo {
    font-size:54px;
    font-weight:800;
    letter-spacing:2px;
    color:#78A9FF;
    margin-right:auto;
}

.nir-header-button {
    width:65px;
    height:65px;
    display:flex;
    align-items:center;
    justify-content:center;
    border-radius:18px;
    cursor:pointer;
}

.nir-feed-scroll {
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

.nir-post-card {
    margin:0 25px 20px;
    padding:25px;
    background:#202D40;
    border-radius:24px;
}

.nir-post-header {
    display:flex;
    align-items:center;
    gap:18px;
}

.nir-post-avatar {
    position:relative;
    width:70px;
    height:70px;
    border-radius:50%;
    overflow:hidden;
    flex-shrink:0;
    cursor:pointer;
}

.nir-post-name {
    font-size:27px;
    font-weight:bold;
    cursor:pointer;
}

.nir-post-time {
    margin-left:auto;
    font-size:20px;
    color:#8D9BAE;
}

.nir-post-body {
    margin-top:20px;
    font-size:27px;
    line-height:1.65;
    white-space:pre-wrap;
    overflow-wrap:anywhere;
}

.nir-post-actions {
    margin-top:22px;
    display:flex;
    align-items:center;
    gap:35px;
    color:#8D9BAE;
}

.nir-like {
    display:inline-flex;
    align-items:center;
    gap:8px;
    cursor:pointer;
}

</style>

<div class="nir-home">

    <!-- ヘッダー -->

    <div class="nir-home-header">

        <div class="nir-logo">NIR</div>

        <button type="button" class="nir-header-button nir-home-save" aria-label="セーブ・ロード" style="background:#2C3B50;color:#78A9FF;border:0;width:192px;font-size:22px;font-weight:bold;">セーブ・ロード</button>

        <div class="nir-header-button nir-compose-open" role="button" aria-label="投稿を作成" style="background:#2C3B50;">

            <svg width="38" height="38" viewBox="0 0 24 24" fill="none" stroke="#78A9FF" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">

                <path d="M12 4H4V20H20V12"/>

                <path d="M10 14L12 9L19 2L22 5L15 12Z"/>

            </svg>

        </div>

    </div>

    <!-- タイムライン -->

    <div class="nir-feed-scroll">

        <div class="nir-open-feed">

            <div style="margin:0 30px 20px;font-size:27px;font-weight:bold;">

                最新の投稿

            </div>

            <div class="nir-post-list"></div>

        </div>


    </div>

</div>

[endhtml]

[iscript]

(function() {

    var kag = TYRANO.kag;

    var state = kag.stat.f;

    var page = $(".nir-home");
    page.find(".nir-home-save").on("click",function(e){e.stopPropagation();NIRAudio.short("tap");kag.nirSaveOrigin="home";kag.ftag.startTag("jump",{storage:"save.ks"});});

    // 初期化

    if (!state.likes) {

        state.likes = {};

    }

    // 旧セーブのフィード設定を一本化
    state.home_feed = "open";

    // オートセーブ処理

    function runAutosave(reason) {

        if (
            !kag.nirSave ||
            typeof kag.nirSave.autosave !== "function"
        ) {

            console.warn(
                "NIR Autosave: 保存システムがありません"
            );

            return;

        }

        try {

            var result = kag.nirSave.autosave(reason);

            if (result.success) {

                console.log(
                    "NIR Autosave: 保存完了",
                    reason
                );

            } else if (result.skipped) {

                console.log(
                    "NIR Autosave: 保存を省略",
                    result.reason
                );

            } else {

                console.warn(
                    "NIR Autosave: 保存失敗",
                    kag.nirSave.getLastError()
                );

            }

        } catch(error) {

            console.warn(
                "NIR Autosave:",error
            );

        }

    }

    // 投稿カード生成

    function createPost(post,user) {

        var liked = state.likes[post.id];

        var item = $(`

            <div class="nir-post-card">

                <div class="nir-post-header">

                    <div class="nir-open-profile nir-post-avatar" data-user="${user.id}" style="background:${user.color};">

                        <div style="position:absolute;top:10px;left:23px;width:24px;height:24px;background:#BBBBBB;border-radius:50%;"></div>

                        <div style="position:absolute;top:40px;left:10px;width:50px;height:40px;background:#BBBBBB;border-radius:30px 30px 0 0;"></div>

                    </div>

                    <div class="nir-open-profile nir-post-name" data-user="${user.id}"></div>

                    <div class="nir-post-time"></div>

                </div>

                <div class="nir-post-body"></div>

                <div class="nir-post-actions">

                    <div class="nir-like" data-post="${post.id}" style="color:${liked ? "#EF6680" : "#8D9BAE"};">

                        <span class="nir-heart" style="font-size:34px;line-height:38px;">${liked ? "♥" : "♡"}</span><span class="nir-like-count" style="font-size:23px;">${(post.baseLikes || 0) + (liked ? 1 : 0)}</span>

                    </div>

                    <div style="display:flex;align-items:center;gap:8px;"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="#8D9BAE" stroke-width="1.8" stroke-linejoin="round">

                        <path d="M21 11C21 5 17 2 12 2C6 2 2 6 2 11C2 14 3 16 5 18L3 22L10 20C17 21 21 17 21 11Z"/>

                    </svg><span style="color:#8D9BAE;font-size:23px;">${post.baseComments || 0}</span></div>

                    <div style="margin-left:auto;font-size:32px;">⋯</div>

                </div>

            </div>

        `);

        item.find(".nir-post-name").text(
            user.name
        );

        item.find(".nir-post-time").text(
            kag.nirTime.postLabel(post)
        );

        item.find(".nir-post-body").text(
            post.body
        );

        if (user.icon) {

            item.find(".nir-post-avatar").empty().append(

                $("<img>").attr(
                    "src",user.icon
                ).css({

                    width:"100%",

                    height:"100%",

                    objectFit:"cover"

                })

            );

        }

        return item;

    }

    // タイムライン生成

    function postStamp(post) { return kag.nirTime.postStamp(post); }
    state.posts.slice().sort(function(a,b){return postStamp(b)-postStamp(a);}).forEach(function(post) {

        var user = state.characters.find(function(c) {

            return c.id === post.user;

        });

        if (!user) return;

        page.find(".nir-post-list").append(

            createPost(post,user).attr("data-post-stamp",postStamp(post))

        );

    });

    // プレイヤー投稿（保存順は古い順）
    if (!Array.isArray(state.player_posts)) state.player_posts = [];
    function renderPlayerPosts() {
        page.find(".nir-player-post-card").remove();
        state.player_posts.forEach(function(post) {
            var card = $("<div>").addClass("nir-post-card nir-player-post-card").css({background:"#484037",border:"3px solid #C8A574",borderLeft:"8px solid #E1B77F",boxSizing:"border-box"});
            var header = $("<div>").addClass("nir-post-header");
            var avatar = $("<div>").addClass("nir-post-avatar").css({background:"#344D75",display:"flex",alignItems:"center",justifyContent:"center",cursor:"default"});
            avatar.append('<svg width="44" height="44" viewBox="0 0 24 24" fill="none" stroke="#A8C5F5" stroke-width="1.5" stroke-linecap="round"><circle cx="12" cy="8" r="4"/><path d="M4 21V19C4 12 20 12 20 19V21"/></svg>');
            var identity = $("<div>").css({flex:"1",minWidth:0});
            identity.append($("<div>").addClass("nir-post-name").css({cursor:"default",overflowWrap:"anywhere"}).text(state.player_name || "ゲスト"));
            identity.append($("<div>").css({color:"#F4D3A3",fontSize:"19px",fontWeight:"bold"}).text("自分の投稿"));
            header.append(avatar,identity,$("<div>").addClass("nir-post-time").text(kag.nirTime.postLabel(post)));
            card.append(header);
            card.append($("<div>").addClass("nir-post-body").text(post.body || ""));
            page.find(".nir-post-list").append(card.attr("data-post-stamp",postStamp(post)));
        });
        var list=page.find(".nir-post-list");
        list.children("[data-post-stamp]").sort(function(a,b){return Number($(b).attr("data-post-stamp"))-Number($(a).attr("data-post-stamp"));}).appendTo(list);
    }
    renderPlayerPosts();
    var topics = [{"text": "昔の歌を聴くと、なんだか落ち着く。", "tag": "oldmusic", "openings": {"felt": ["投稿を拝見しました。", "昔の歌は良いですよね。"]}}, {"text": "この町には美味しいレストランがあるのかな。", "tag": "food", "openings": {"yusuke": ["投稿を見た。", "この辺りなら、おすすめの店がいくつかある。"]}}, {"text": "たまには公園を散歩するのもいいな。", "tag": "park", "openings": {"yusuke": ["公園の投稿を見た。", "散歩にはいい場所だよな。"], "detective": ["公園に興味があるのかね？", "私も巡回でよく立ち寄るぞ。"], "felt": ["投稿を拝見しました。", "私も時々、妹と近所の公園へ出かけるんですよ。"]}}, {"text": "この町には不思議な噂があるらしい。", "tag": "mystery", "openings": {"detective": ["興味深い投稿だな。", "君も町の謎に興味があるのかね？"], "zex": ["貴様もこの町の異変に気づいたか。", "我はゼクス。対龍禍の組織を率いている。"]}}, {"text": "夜空を眺めるのが好き。", "tag": "sky", "openings": {"zex": ["夜空を見上げるとは、なかなか感心だ。", "星々には深い意味があるのだぞ。"]}}, {"text": "最近、自炊することが増えた。", "tag": "cooking", "openings": {"shiori": ["投稿を拝見しました。", "お料理をされるんですね。私も好きなんです。"], "felt": ["投稿を拝見しました。", "私も自炊しています。家族の献立を考えるのは、なかなか難しいものですね。"]}}, {"text": "たまにはカラオケに行きたいな。", "tag": "karaoke", "openings": {"moka": ["投稿見たよ〜！", "カラオケ好きなの？", "ウチもよく行くんだよね！"], "felt": ["カラオケの投稿を拝見しました。", "私も歌を聴くのは好きです。"]}}, {"text": "この町でおすすめの場所を知りたい。", "tag": "town", "openings": {"moka": ["投稿見たよ！", "この辺ならおすすめあるよ〜！"], "detective": ["この町のことなら私に聞きたまえ。", "日々巡回しているからね。"]}}];
    page.find(".nir-compose-open").on("click",function(e) {
        e.stopPropagation();
        if (page.find(".nir-compose-overlay").length) return;
        var selected = 0;
        var overlay = $("<div>").addClass("nir-compose-overlay").css({position:"absolute",inset:0,zIndex:150,background:"rgba(0,0,0,.65)",display:"flex",alignItems:"center",justifyContent:"center"});
        var panel = $("<div>").css({width:"640px",maxHeight:"85%",overflowY:"auto",touchAction:"pan-y",boxSizing:"border-box",padding:"28px",background:"#202D40",borderRadius:"24px",fontSize:"26px"});
        var preview = $("<div>").css({padding:"20px",background:"#141C29",borderRadius:"15px",margin:"20px 0",overflowWrap:"anywhere"});
        function body() { return topics[selected].text; }
        function refresh() { preview.text(body()); }
        panel.append($("<div>").css({fontSize:"32px",fontWeight:"bold",marginBottom:"20px"}).text("投稿を作成"));
        panel.append($("<div>").css({fontSize:"22px",color:"#A8B9CE",lineHeight:1.5,marginBottom:"16px"}).text("投稿をきっかけに、趣味の合う人からメッセージが届くことがあります。"));
        var row=$("<div>").css({display:"flex",flexDirection:"column",gap:"8px"});
        topics.forEach(function(option,j){
            var b=$("<button type='button'>").css({textAlign:"left",fontSize:"23px",padding:"12px",border:0,borderRadius:"12px",color:"#EEEEEE",background:j===0?"#35679C":"#34445A"}).text(option.text);
            b.on("click",function(ev){ev.stopPropagation();selected=j;row.children().css("background","#34445A");b.css("background","#35679C");refresh();});row.append(b);
        });
        panel.append(row);
        panel.append(preview);
        var actions = $("<div>").css({display:"flex",justifyContent:"space-between",gap:"20px"});
        function action(label,color,fn) { return $("<button type='button'>").css({flex:1,padding:"16px",fontSize:"27px",border:0,borderRadius:"14px",background:color,color:"#EEEEEE"}).text(label).on("click",function(ev){ev.stopPropagation();fn();}); }
        actions.append(action("キャンセル","#34445A",function(){overlay.remove();}));
        var submitted = false;
        actions.append(action("投稿","#35679C",function(){
            if(submitted) return;
            submitted = true;
            var time = kag.nirTime ? kag.nirTime.formatDateTime(kag.nirTime.now()) : "たった今";
            state.player_posts.push({id:"player_"+Date.now()+"_"+state.player_posts.length,user:"player",body:body(),time:time,postStamp:kag.nirTime.postNow(),tags:[topics[selected].tag]});
            overlay.remove();
            renderPlayerPosts();
            page.find(".nir-feed-scroll").scrollTop(0);
            var openings=topics[selected].openings;
            Object.keys(openings).forEach(function(id,index){
                if(!state.characters.some(function(u){return u.id===id;}) || state.conversations[id])return;
                var tag=topics[selected].tag;
                var node=id==="felt" && ["oldmusic","karaoke","park","cooking"].indexOf(tag)>=0 ? "incoming_"+tag : "incoming";
                state.conversations[id]={history:[],node:node,introduced:true,finished:false,pending:openings[id].slice(),event:null,unread:0,receiveAfter:Date.now()+6000+index*6500};
            });
            kag.nirDM.kick();
            runAutosave("post");
        }));
        panel.append(actions);overlay.append(panel);page.append(overlay);refresh();
    });

    // プロフィール画面への移動

    page.find(".nir-open-profile").on("click",function(e) {

        e.stopPropagation();

        state.selected_user =
            $(this).attr("data-user");

        kag.ftag.startTag("jump",{

            storage:"profile.ks"

        });

    });

    // いいね・取り消し

    page.find(".nir-like").on("click",function(e) {

        e.stopPropagation();

        var id = $(this).attr("data-post");

        state.likes[id] = !state.likes[id];

        var likes = page.find(".nir-like").filter(function() { return $(this).attr("data-post") === id; });
        likes.css("color",state.likes[id] ? "#EF6680" : "#8D9BAE");
        likes.find(".nir-heart").text(state.likes[id] ? "♥" : "♡");
        likes.find(".nir-like-count").text((((state.posts || []).find(function(p){return p.id===id;}) || {}).baseLikes || 0) + (state.likes[id] ? 1 : 0));

        // いいね変更時にオートセーブ

        runAutosave("like");

    });

    if (!Array.isArray(state.notifications)) {
        state.notifications = [{id:"welcome",user:"system",body:"NIRへようこそ！新しいつながりを見つけましょう。",time:"たった今",read:false}];
    }

    // ホーム画面の初期化完了後にオートセーブ

    runAutosave("home");

})();

[endscript]

[call storage="navigation.ks"]

[s]