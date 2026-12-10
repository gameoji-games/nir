[iscript]
TYRANO.kag.stat.f.dialogues.yusuke = {"start": {"messages": [], "choices": [{"text": "はじめまして", "replies": ["どうも、よろしく。"], "next": "invite"}]}, "invite": {"messages": ["少し話しませんか？"], "choices": [{"text": "通話しよう", "replies": ["では、電話で。"], "event": "call_postponed", "next": null}]}, "after_call": {"messages": ["今度、直接会いませんか？"], "choices": [{"text": "会う約束をする", "replies": ["次の休日に会いましょう。"], "event": "meeting_accepted", "next": null}]}};
[endscript]
[return]
