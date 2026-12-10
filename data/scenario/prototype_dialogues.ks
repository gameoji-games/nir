[iscript]
(function(){var f=TYRANO.kag.stat.f; Object.keys(f.dialogues).forEach(function(id){var d=f.dialogues[id];d.kozin_start={messages:["こちらでもよろしく。"],choices:[{text:"また電話しよう",replies:["いいですよ。"],event:"kozin_call_ready",next:null}]};d.kozin_after_call={messages:["また会いませんか？"],choices:[{text:"会いに行く",replies:["楽しみにしています。"],event:"kozin_meeting_ready",next:null}]};d.kozin_after_meeting={messages:["これからも連絡を取り合いましょう。"],choices:[{text:"これからもよろしく",replies:["こちらこそ。"],event:"prototype_end",next:null}]};});})();
[endscript]
[return]
