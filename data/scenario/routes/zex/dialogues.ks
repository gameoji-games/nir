; ゼクス 仮DM（動作検証用）
[iscript]
TYRANO.kag.stat.f.dialogues.zex = {
    start:{messages:[],choices:[
        {text:"はじめまして！",replies:["ふっ……貴様、俺に何の用だ？"],affection:1,next:"reason"},
        {text:"邪龍って何ですか？",replies:["俺の右腕に封印されし存在だ。","……投稿を見たのか？"],affection:2,next:"reason"}
    ]},
    reason:{messages:[],choices:[
        {text:"気になってDMしました",replies:["そうか。","……まあ、悪くない。"],affection:2,next:"intro"},
        {text:"もっと詳しく教えてください",replies:["説明すると長くなるぞ。","覚悟はできているか？"],affection:2,next:"intro"}
    ]},
    intro:{messages:[],choices:[
        {text:"{player}といいます。よろしく！",replies:["俺はゼクスだ。","よろしくお願いします。……いや、よろしく頼む。"],affection:2,next:"invite"}
    ]},
    invite:{"messages": ["少し話しませんか？"], "choices": [{"text": "通話しよう", "replies": ["では、電話で。"], "event": "call_postponed", "next": null}]},
    after_call:{"messages": ["今度、直接会いませんか？"], "choices": [{"text": "会う約束をする", "replies": ["次の休日に会いましょう。"], "event": "meeting_accepted", "next": null}]}
};
[endscript]
[return]
