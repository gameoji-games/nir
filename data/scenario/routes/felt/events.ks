
; NIR フェルト専用ストーリーイベント
; 内部識別子：felt

[iscript]

var events = TYRANO.kag.stat.f.story_events;

// 初回通話終了後

events.push({

    id:"felt_after_first_call",

    user:"felt",

    conditions:{
        event:"call_completed",
        minStage:0
    },

    effects:{

        stage:3,

        notification:{
            body:"フェルトからメッセージが届きました",
            time:"たった今"
        },

        messages:[
            "お疲れ様です",
            "思ったより長く話してましたね"
        ],

        post:{
            body:"気づいたら1時間以上経ってた",
            time:"たった今"
        },

        nextDialogue:"after_call"

    }

});

[endscript]
[return]
