[iscript]
(function(){var f=TYRANO.kag.stat.f; var ids=["felt","zex","yusuke","detective"]; ids.forEach(function(id){var all=f.call_dialogues; var d=all[id]||(all[id]={});if(!d.first_call)d.first_call={"start": "hello", "duration": 60, "nodes": {"hello": {"text": "もしもし、聞こえますか？", "choices": [{"text": "聞こえます", "next": "bye", "affection": 1}]}, "bye": {"text": "話せてよかったです。", "end": true}}};d.kozin_call={"start": "hello", "duration": 60, "nodes": {"hello": {"text": "もしもし、聞こえますか？", "choices": [{"text": "聞こえます", "next": "bye", "affection": 1}]}, "bye": {"text": "話せてよかったです。", "end": true}}};});})();
[endscript]
[return]
