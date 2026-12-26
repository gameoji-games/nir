[iscript]
TYRANO.kag.stat.f.realworld_dialogues = {
  "felt": {
    "first_meeting": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": "felt_smile.png",
          "speaker": "",
          "text": "窓際の席で海を眺めていた男性が、こちらに気づいて立ち上がった。",
          "next": "hello"
        },
        "hello": {
          "speaker": "フェルト",
          "text": "あ、{player}さんでしょうか。フェルトです。今日はお時間をいただき、ありがとうございます。",
          "next": "greet",
          "character": "felt_smile.png"
        },
        "greet": {
          "speaker": "フェルト",
          "text": "こちらの席でよろしいですか？ 窓から海が見えるので、いつもここを選ぶんです。",
          "choices": [
            {
              "text": "景色がいいですね。",
              "next": "greet_choice0"
            },
            {
              "text": "ありがとうございます。",
              "next": "greet_choice1"
            },
            {
              "text": "海がよく見える席ですね。",
              "next": "extra_choice_2_22"
            }
          ]
        },
        "menu": {
          "speaker": "",
          "text": "席に座り、少し色褪せたメニューを開いた。",
          "next": "food"
        },
        "food": {
          "speaker": "フェルト",
          "text": "何か食べたいものはありますか？ 私はいつも日替わりを頼んでしまうのですが。",
          "choices": [
            {
              "text": "{pronoun}は日替わりにしてみます。",
              "next": "food_choice0"
            },
            {
              "text": "もう少し考えてみます。",
              "next": "food_choice1"
            },
            {
              "text": "おすすめはありますか？",
              "next": "extra_choice_2_23"
            }
          ],
          "character": "felt_normal.png"
        },
        "order": {
          "speaker": "",
          "text": "注文を済ませ、窓の外へ目を向ける。遠くに小さな船が見えた。",
          "next": "town",
          "sceneHour": 13,
          "sceneMinute": 15
        },
        "town": {
          "speaker": "フェルト",
          "text": "この町にはもう慣れましたか？ 大きな店は多くありませんが、不便ではないでしょうか。",
          "choices": [
            {
              "text": "{pronoun}はこの町の静かなところが気に入っています。",
              "next": "town_choice0"
            },
            {
              "text": "まだ知らない場所が多いです。",
              "next": "town_choice1"
            },
            {
              "text": "海沿いを歩いてみたいです。",
              "next": "extra_choice_2_24"
            }
          ]
        },
        "n1": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": "felt_smile.png",
          "speaker": "フェルト",
          "text": "私はこのくらいの町が落ち着きます。海が近いと、なんとなく気持ちが楽になるんですよ。",
          "next": "past"
        },
        "past": {
          "speaker": "フェルト",
          "text": "子供の頃から、海を眺めるのは好きでした。何をするでもなく、ただ座っているだけですが。",
          "next": "meal"
        },
        "meal": {
          "speaker": "",
          "text": "料理が運ばれてきた。フェルトは小さく手を合わせた。",
          "next": "family",
          "sceneHour": 13,
          "sceneMinute": 40
        },
        "family": {
          "speaker": "フェルト",
          "text": "今日は家族に留守番をお願いしてきました。妹には帰りに何か買っていかなくては。",
          "choices": [
            {
              "text": "妹さんにお土産ですか？",
              "next": "family_choice0"
            },
            {
              "text": "ご家族が待っているんですね。",
              "next": "family_choice1"
            },
            {
              "text": "何を買って帰るんですか？",
              "next": "extra_choice_2_25"
            }
          ],
          "sceneHour": 14,
          "sceneMinute": 10,
          "character": "felt_smile.png"
        },
        "time": {
          "speaker": "",
          "text": "気づけば窓の外の日差しが少し傾いていた。",
          "next": "farewell",
          "sceneHour": 16,
          "sceneMinute": 30,
          "background": "cafe_evening.png"
        },
        "farewell": {
          "speaker": "フェルト",
          "text": "つい長くお話ししてしまいましたね。とても楽しかったです。",
          "next": "n2",
          "character": "felt_smile.png"
        },
        "n2": {
          "location": "ファミレス",
          "background": "cafe_evening.png",
          "character": null,
          "speaker": "",
          "text": "店を出て別れた。静かながらも、どこか印象に残る人だった。",
          "end": true,
          "sceneHour": 16,
          "sceneMinute": 45
        },
        "greet_choice0": {
          "speaker": "フェルト",
          "text": "ええ。晴れた日は特に綺麗ですよ。",
          "character": "felt_smile.png",
          "next": "menu"
        },
        "greet_choice1": {
          "speaker": "フェルト",
          "text": "いえいえ、どうぞお掛けください。",
          "next": "menu"
        },
        "food_choice0": {
          "speaker": "フェルト",
          "text": "では私も同じものにしましょう。",
          "character": "felt_smile.png",
          "next": "order"
        },
        "food_choice1": {
          "speaker": "フェルト",
          "text": "ゆっくり選んでください。急ぎませんから。",
          "character": "felt_smile.png",
          "next": "order"
        },
        "town_choice0": {
          "speaker": "フェルト",
          "text": "そうですか。それは嬉しいです。",
          "character": "felt_smile.png",
          "next": "n1"
        },
        "town_choice1": {
          "speaker": "フェルト",
          "text": "これから少しずつ知っていけるといいですね。",
          "character": "felt_smile.png",
          "next": "n1"
        },
        "family_choice0": {
          "speaker": "フェルト",
          "text": "ええ。甘いものが好きなので、帰りに少し買っていこうかと。",
          "next": "time"
        },
        "family_choice1": {
          "speaker": "フェルト",
          "text": "ええ。帰ったら今日のお話をするつもりです。",
          "next": "time"
        },
        "extra_choice_2_22": {
          "speaker": "フェルト",
          "text": "ええ。海を眺めながら食事をすると落ち着くんです。どうぞお掛けください。",
          "next": "menu"
        },
        "extra_choice_2_23": {
          "speaker": "フェルト",
          "text": "日替わりは外れが少ないですよ。",
          "next": "order"
        },
        "extra_choice_2_24": {
          "speaker": "フェルト",
          "text": "夕暮れ時は特に綺麗ですよ。",
          "next": "n1"
        },
        "extra_choice_2_25": {
          "speaker": "フェルト",
          "text": "甘いものを少し買っていこうと思います。",
          "next": "time"
        }
      },
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 16,
        "minute": 45
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0
      }
    },
    "kozin_meeting": {
      "start": "n0",
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0,
        "dayOffset": 11
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0,
        "dayOffset": 11
      },
      "nodes": {
        "n0": {
          "location": "個別イベント",
          "background": "felt_room.png",
          "character": "felt_smile.png",
          "speaker": "フェルト",
          "text": "両親に紹介しますね。こちらです。",
          "next": "n1",
          "dayOffset": 0
        },
        "n1": {
          "location": "個別イベント",
          "speaker": "",
          "text": "食卓には大きなぬいぐるみが二体、小さなぬいぐるみが一体座っていた。",
          "next": "n2",
          "dayOffset": 0
        },
        "n2": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "父と母です。そして妹のメルちゃん。",
          "choices": [
            {
              "text": "話を続ける",
              "next": "n3"
            },
            {
              "text": "ぬいぐるみを家族扱いするなんておかしい",
              "next": "bad_end"
            }
          ],
          "dayOffset": 0
        },
        "n3": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "ほら、メルちゃんも喜んでいます。",
          "next": "n4",
          "dayOffset": 0
        },
        "n4": {
          "location": "個別イベント",
          "speaker": "",
          "text": "彼は小さな椅子にメルちゃんを座らせ、皿を並べる。",
          "next": "n5",
          "dayOffset": 0
        },
        "n5": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "母は少し人見知りでして。気にしないでください。",
          "next": "n6",
          "dayOffset": 0
        },
        "n6": {
          "location": "個別イベント",
          "speaker": "",
          "text": "食事を終える頃には、彼が家族に向ける表情の柔らかさに気づいた。",
          "next": "n7",
          "dayOffset": 0
        },
        "n7": {
          "location": "個別イベント",
          "background": "park.png",
          "character": "felt_normal.png",
          "speaker": "",
          "text": "数日後。散歩に出ると胸ポケットからメルちゃんが顔を出している。",
          "next": "n8",
          "dayOffset": 2
        },
        "n8": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "妹が心配でついてきてしまいました。",
          "next": "n9",
          "dayOffset": 2
        },
        "n9": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "昔、迷子になったときは本当に困りました。親切な方が見つけてくれたんです。",
          "next": "n10",
          "dayOffset": 2
        },
        "n10": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "……私は幼い頃、親に置いていかれました。",
          "next": "n11",
          "dayOffset": 2
        },
        "n11": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "今の家族がいなければ、どうなっていたか分かりません。",
          "next": "n12",
          "dayOffset": 2
        },
        "n12": {
          "location": "個別イベント",
          "speaker": "",
          "text": "帰り道、急に身体が重くなる。",
          "next": "n13",
          "dayOffset": 2
        },
        "n13": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "顔色が悪いですよ。熱があるのでは？",
          "next": "n14",
          "dayOffset": 2
        },
        "n14": {
          "location": "個別イベント",
          "background": "felt_room.png",
          "character": "felt_serious.png",
          "speaker": "",
          "text": "彼の家で横になる。",
          "next": "n15",
          "dayOffset": 2
        },
        "n15": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "お粥を作ります。材料を買ってきますから、メルちゃんをお願いします。",
          "next": "n16",
          "dayOffset": 2
        },
        "n16": {
          "location": "個別イベント",
          "speaker": "",
          "text": "小さなぬいぐるみを手に握ったまま眠りについた。",
          "next": "n17",
          "dayOffset": 2
        },
        "n17": {
          "location": "個別イベント",
          "background": "felt_room.png",
          "character": null,
          "speaker": "",
          "text": "焦げ臭い。目を開けると煙が広がっている。",
          "next": "n18",
          "dayOffset": 8
        },
        "n18": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "どこですか！",
          "next": "n19",
          "dayOffset": 8
        },
        "n19": {
          "location": "個別イベント",
          "speaker": "",
          "text": "玄関の方から声がする。彼は買い物袋を投げ出し、こちらへ駆け寄った。",
          "next": "n20",
          "dayOffset": 8
        },
        "n20": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "しっかりしてください！",
          "next": "n21",
          "dayOffset": 8
        },
        "n21": {
          "location": "個別イベント",
          "background": "felt_fire.png",
          "character": null,
          "speaker": "",
          "text": "外に運び出された。手にはメルちゃんがいる。",
          "next": "n22",
          "dayOffset": 8
        },
        "n22": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "父さん！ 母さん！",
          "next": "n23",
          "dayOffset": 8
        },
        "n23": {
          "location": "個別イベント",
          "speaker": "",
          "text": "戻ろうとする彼を消防士が止める。",
          "next": "n24",
          "dayOffset": 8
        },
        "n24": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "まだ中にいるんです！ 離してください！",
          "next": "n25",
          "dayOffset": 8
        },
        "n25": {
          "location": "個別イベント",
          "speaker": "",
          "text": "彼はその場に崩れ落ちた。",
          "next": "n26",
          "dayOffset": 8
        },
        "n26": {
          "location": "個別イベント",
          "background": "room.jpg",
          "character": "felt_sad.png",
          "speaker": "",
          "text": "数日後、住む場所を失った彼を自宅に迎えた。",
          "next": "n27",
          "dayOffset": 11
        },
        "n27": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "あなたが謝ることではありません。",
          "next": "n28",
          "dayOffset": 11
        },
        "n28": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "あなたがいたから、私は早く帰ってこられた。メルちゃんも助かったんです。",
          "next": "n29",
          "dayOffset": 11
        },
        "n29": {
          "location": "個別イベント",
          "speaker": "フェルト",
          "text": "……ありがとうございます。",
          "end": true,
          "dayOffset": 11
        },
        "continue_end": {
          "location": "街",
          "text": "そのまま話を続けた。",
          "end": true
        },
        "bad_end": {
          "location": "街",
          "speaker": "フェルト",
          "text": "……もう結構です。",
          "end": true,
          "endingEvent": "bad",
          "character": "felt_angry.png"
        }
      }
    },
    "route_01": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "カラオケ",
          "background": "karaoke.png",
          "character": "felt_smile.png",
          "speaker": "",
          "text": "カラオケ店に入ると、フェルトは少し古い曲名を探し始めた。",
          "next": "a"
        },
        "a": {
          "speaker": "フェルト",
          "text": "こういう場所は久しぶりです。最近の曲はあまり詳しくなくて。",
          "next": "b",
          "character": "felt_confused.png"
        },
        "b": {
          "speaker": "フェルト",
          "text": "先に歌っていただいてもよろしいですか？",
          "next": "c"
        },
        "c": {
          "speaker": "",
          "text": "一曲歌い終えると、フェルトは真剣な顔で拍手をした。",
          "next": "d",
          "character": "felt_serious.png"
        },
        "d": {
          "speaker": "フェルト",
          "text": "いい曲ですね。知らない曲を聴くのも楽しいものです。では、私も。",
          "next": "e",
          "character": "felt_smile.png"
        },
        "e": {
          "speaker": "",
          "text": "フェルトは昭和の歌謡曲を、背筋を伸ばして歌い始めた。",
          "next": "f",
          "character": "felt_serious.png",
          "elapsedMinutes": 30
        },
        "f": {
          "speaker": "フェルト",
          "text": "名曲に流行も何もありませんからね。",
          "choices": [
            {
              "text": "昔の曲もいいですね。",
              "next": "f_choice0"
            },
            {
              "text": "普段から歌うんですか？",
              "next": "f_choice1"
            },
            {
              "text": "聞き入ってしまいました。",
              "next": "extra_choice_2_16"
            }
          ],
          "character": "felt_serious.png"
        },
        "g": {
          "speaker": "",
          "text": "次に予約された曲は、先ほどとは打って変わって明るい子供向けの歌だった。",
          "next": "n1",
          "elapsedMinutes": 60
        },
        "n1": {
          "location": "カラオケ",
          "speaker": "フェルト",
          "text": "妹のメルちゃんが好きな歌なんです。",
          "next": "h",
          "character": "felt_smile.png"
        },
        "h": {
          "speaker": "フェルト",
          "text": "何度も一緒に聴いているうちに、私も覚えてしまいまして。",
          "choices": [
            {
              "text": "{pronoun}もメルちゃんに会ってみたいです。",
              "next": "h_choice0"
            },
            {
              "text": "優しいお兄さんですね。",
              "next": "h_choice1"
            },
            {
              "text": "一緒に歌うんですか？",
              "next": "extra_choice_2_17"
            }
          ]
        },
        "i": {
          "speaker": "",
          "text": "フェルトは最後まで実に真面目な顔で歌い切った。",
          "next": "j",
          "elapsedMinutes": 90
        },
        "j": {
          "speaker": "フェルト",
          "text": "今日はありがとうございました。帰ったら妹にも今日のお話をしますね。",
          "end": true,
          "character": "felt_smile.png",
          "elapsedMinutes": 120
        },
        "f_choice0": {
          "speaker": "フェルト",
          "text": "そう言っていただけると嬉しいです。",
          "next": "g"
        },
        "f_choice1": {
          "speaker": "フェルト",
          "text": "家ではよく歌います。家族も聴いてくれますから。",
          "next": "g"
        },
        "h_choice0": {
          "speaker": "フェルト",
          "text": "きっと喜ぶと思います。",
          "next": "i"
        },
        "h_choice1": {
          "speaker": "フェルト",
          "text": "いえ、兄として当然のことをしているだけですよ。",
          "next": "i"
        },
        "extra_choice_2_16": {
          "speaker": "フェルト",
          "text": "ありがとうございます。少し照れますね。",
          "next": "g",
          "character": "felt_shy.png"
        },
        "extra_choice_2_17": {
          "speaker": "フェルト",
          "text": "ええ。家でもよく一緒に歌うんですよ。",
          "next": "i"
        }
      },
      "trigger": "player",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 120,
      "chatHour": 10
    },
    "route_02": {
      "start": "outside",
      "nodes": {
        "n0": {
          "location": "フェルトの自宅",
          "background": "felt_room.png",
          "character": "felt_smile.png",
          "speaker": "",
          "text": "古いアパートの一室。綺麗に整えられた食卓の向こうに、三体のクマのぬいぐるみが座っていた。",
          "next": "n0_extra0"
        },
        "n1": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "父、母、そして妹のメルちゃんです。",
          "choices": [
            {
              "text": "はじめまして。お邪魔します。",
              "next": "welcome"
            },
            {
              "text": "ぬいぐるみを家族扱いするなんて馬鹿らしい",
              "next": "reject"
            },
            {
              "text": "……こちらが、ご家族なんですか？",
              "next": "extra_choice_2_29"
            }
          ]
        },
        "continue_end": {
          "location": "フェルトの自宅",
          "text": "食後、フェルトは家族の皿を一つずつ片付けた。",
          "next": "continue_end_extra0",
          "background": "felt_room.png",
          "character": "felt_smile.png",
          "elapsedMinutes": 120
        },
        "bad_end": {
          "location": "フェルトの自宅",
          "text": "フェルトはメルちゃんを抱き寄せた。",
          "end": true,
          "endingEvent": "bad",
          "speaker": "",
          "character": "felt_angry.png"
        },
        "manners_intro": {
          "location": "フェルトの自宅",
          "speaker": "",
          "text": "フェルトは家族の前にも食器を並べ、食事の準備を整えた。",
          "next": "manners_intro2",
          "background": "felt_meal.png",
          "character": null,
          "elapsedMinutes": 30
        },
        "manners_intro2": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "メルちゃんはまだ食事の作法を勉強中なんです。大人の私たちがお手本を示さなければなりません。",
          "next": "manners_intro3"
        },
        "manners_intro3": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "念のため、少し確認させていただいてもよろしいですか？",
          "next": "manners_q1"
        },
        "manners_q1": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "まず、食事が始まるとき、ナプキンはどこに置きますか？",
          "mannersDiagram": "napkin",
          "choices": [
            {
              "text": "膝の上",
              "next": "manners_a1"
            },
            {
              "text": "首元",
              "next": "manners_b1"
            },
            {
              "text": "皿の上",
              "next": "manners_b1"
            }
          ]
        },
        "manners_a1": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "はい、その通りです。メルちゃんもよく見ていてくださいね。",
          "next": "manners_q2"
        },
        "manners_b1": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "膝の上に広げるんですよ。ほら、メルちゃんも一緒に覚えましょう。",
          "next": "manners_q2"
        },
        "manners_q2": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "次は、コース料理でフォークが二本並んでいる場合です。最初はどちらを使いますか？",
          "mannersDiagram": "forks",
          "choices": [
            {
              "text": "A：外側のフォーク",
              "next": "manners_a2"
            },
            {
              "text": "B：内側のフォーク",
              "next": "manners_b2"
            }
          ]
        },
        "manners_a2": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "そうです。外側から順に使います。",
          "next": "manners_q3"
        },
        "manners_b2": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "外側から順に使うんです。この機会に覚えておいてくださいね。",
          "next": "manners_q3"
        },
        "manners_q3": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "最後に、食事を終えたことを示すなら、ナイフとフォークはどちらの置き方でしょう？",
          "mannersDiagram": "finish",
          "choices": [
            {
              "text": "A：皿の上で離して置く",
              "next": "manners_b3"
            },
            {
              "text": "B：皿の上で揃えて置く",
              "next": "manners_a3"
            }
          ]
        },
        "manners_a3": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "正解です。綺麗に揃えて置きましょう。",
          "next": "manners_outro"
        },
        "manners_b3": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "食事を終えたら、二本を揃えて置きましょう。",
          "next": "manners_outro"
        },
        "manners_outro": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "ではメルちゃん、今度は一人でやってみましょうか。",
          "next": "manners_outro2",
          "elapsedMinutes": 90
        },
        "manners_outro2": {
          "location": "フェルトの自宅",
          "speaker": "",
          "text": "フェルトはしばらくメルちゃんを見つめていた。フォークは動かない。",
          "next": "manners_outro3"
        },
        "manners_outro3": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "……今日は少し恥ずかしいようですね。私が手伝いましょう。",
          "next": "continue_end"
        },
        "n0_extra0": {
          "speaker": "フェルト",
          "text": "どうぞ、お掛けください。皆、楽しみにしていましたよ。",
          "next": "n0_extra1"
        },
        "n0_extra1": {
          "speaker": "",
          "text": "こげ茶色のクマと薄茶色のクマ。その隣には、小さな白いクマがいた。",
          "next": "n1"
        },
        "welcome": {
          "speaker": "フェルト",
          "text": "ほら、メルちゃん。カラオケでお話しした方ですよ。",
          "next": "welcome2"
        },
        "welcome2": {
          "speaker": "",
          "text": "フェルトは白いクマをこちらに向けた。何かを言うのを待つように、少し間を置いた。",
          "next": "welcome3"
        },
        "welcome3": {
          "speaker": "フェルト",
          "text": "……初めてですから、少し恥ずかしいようです。さあ、食事にしましょう。",
          "next": "manners_intro"
        },
        "continue_end_extra0": {
          "speaker": "player",
          "text": "ごちそうさまでした。",
          "next": "continue_end_extra1"
        },
        "continue_end_extra1": {
          "speaker": "フェルト",
          "text": "お粗末さまでした。今日は賑やかな食卓になりましたね。",
          "next": "continue_end_extra2"
        },
        "continue_end_extra2": {
          "speaker": "",
          "text": "帰り際、フェルトは三体のぬいぐるみに向かって、丁寧に別れの挨拶を促していた。",
          "end": true,
          "elapsedMinutes": 150
        },
        "reject": {
          "speaker": "フェルト",
          "text": "……お帰りください！",
          "next": "bad_end",
          "character": "felt_angry.png",
          "background": "felt_room.png"
        },
        "outside": {
          "location": "フェルトのアパート",
          "background": "felt_apartment.png",
          "character": null,
          "speaker": "",
          "text": "フェルトに案内され、古いアパートの前に着いた。",
          "next": "n0"
        },
        "extra_choice_2_29": {
          "speaker": "フェルト",
          "text": "ええ。父と母、それから妹のメルちゃんです。少し驚かれましたか？",
          "next": "family_reassure"
        },
        "family_reassure": {
          "speaker": "",
          "text": "思わず三体のクマを見つめた。フェルトは穏やかに微笑んでいた。",
          "next": "welcome"
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 12,
      "durationMinutes": 150,
      "chatHour": 11
    },
    "route_03": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "公園を通りかかると、滑り台のそばに見覚えのある眼鏡の男性がいた。",
          "next": "a"
        },
        "a": {
          "speaker": "",
          "text": "フェルトは小さな白いクマを滑り台に乗せ、そっと滑らせていた。",
          "next": "b",
          "background": "felt_slide.png",
          "character": null
        },
        "b": {
          "speaker": "フェルト",
          "text": "おや、こんにちは。",
          "next": "n1",
          "background": "park.png",
          "character": "felt_smile.png"
        },
        "n1": {
          "location": "公園",
          "speaker": "フェルト",
          "text": "メルちゃんが遊びたいと言うものですから。",
          "choices": [
            {
              "text": "メルちゃん、楽しかった？",
              "next": "n1_choice0"
            },
            {
              "text": "フェルトさんも楽しそうですね。",
              "next": "n1_choice1"
            },
            {
              "text": "メルちゃん、もう一度滑りたい？",
              "next": "extra_choice_2_15"
            }
          ]
        },
        "c": {
          "speaker": "",
          "text": "しばらくメルちゃんを滑り台で遊ばせた後、フェルトはその体についた砂を丁寧に払った。",
          "next": "d",
          "elapsedMinutes": 30
        },
        "d": {
          "speaker": "フェルト",
          "text": "以前、外出先でこの子を見失ったことがあるんです。",
          "next": "n2",
          "character": "felt_serious.png"
        },
        "n2": {
          "location": "公園",
          "speaker": "フェルト",
          "text": "探しても見つからなくて……親切な方が拾ってくださったんです。あの時は本当に安心しました。",
          "choices": [
            {
              "text": "見つかって本当によかったです。",
              "next": "n2_choice0"
            },
            {
              "text": "大切な妹さんですもんね。",
              "next": "n2_choice1"
            },
            {
              "text": "どなたが拾ってくれたんですか？",
              "next": "extra_choice_2_16"
            }
          ],
          "character": "felt_sad.png"
        },
        "e": {
          "speaker": "フェルト",
          "text": "それ以来、外出する時には胸ポケットに入れて、こまめに確かめるようにしています。",
          "next": "n3",
          "elapsedMinutes": 60,
          "background": "park_evening.png"
        },
        "n3": {
          "location": "公園",
          "speaker": "フェルト",
          "text": "最近、不審な生き物を見かけたという話を聞きました。夜にメルちゃんを連れ出すのは少し心配ですね。",
          "next": "f",
          "character": "felt_serious.png"
        },
        "f": {
          "speaker": "フェルト",
          "text": "そろそろ帰りましょうか、メルちゃん。",
          "next": "g",
          "character": "felt_normal.png"
        },
        "g": {
          "speaker": "",
          "text": "フェルトはメルちゃんを胸ポケットに入れ、いつものように帰っていった。",
          "end": true,
          "character": "felt_normal_mel.png",
          "elapsedMinutes": 90,
          "background": "park_evening.png"
        },
        "n1_choice0": {
          "speaker": "フェルト",
          "text": "ええ、随分と気に入ったようです。",
          "next": "c"
        },
        "n1_choice1": {
          "speaker": "フェルト",
          "text": "そう見えますか？ メルちゃんが喜んでくれるのが嬉しいんです。",
          "next": "c"
        },
        "n2_choice0": {
          "speaker": "フェルト",
          "text": "ええ。あの方には感謝してもしきれません。",
          "next": "e"
        },
        "n2_choice1": {
          "speaker": "フェルト",
          "text": "はい。もう二度と離れ離れにはなりたくありません。",
          "next": "e"
        },
        "extra_choice_2_15": {
          "speaker": "フェルト",
          "text": "……ええ。どうやら、もう少し遊びたいようです。",
          "next": "c"
        },
        "extra_choice_2_16": {
          "speaker": "フェルト",
          "text": "若い方でした。お礼を言えて本当に良かったです。",
          "next": "e"
        }
      },
      "trigger": "auto",
      "gapDays": 3,
      "startHour": 15,
      "durationMinutes": 90,
      "chatHour": 10
    },
    "route_04": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ショッピングモール",
          "background": "mall.png",
          "character": "felt_smile.png",
          "speaker": "",
          "text": "ショッピングモールの洋菓子店で、フェルトはショーケースをじっと眺めていた。",
          "next": "a"
        },
        "a": {
          "speaker": "フェルト",
          "text": "どれがいいでしょうか。メルちゃんは苺もチョコレートも好きなので、迷ってしまいます。",
          "choices": [
            {
              "text": "苺のショートケーキはどうですか？",
              "next": "a_choice0"
            },
            {
              "text": "チョコレートもいいですね。",
              "next": "a_choice1"
            }
          ],
          "character": "felt_confused.png"
        },
        "b": {
          "speaker": "",
          "text": "小さなケーキを選び、フェルトのアパートへ向かった。",
          "next": "c",
          "location": "フェルトのアパート",
          "background": "felt_apartment.png",
          "character": null,
          "elapsedMinutes": 60
        },
        "c": {
          "speaker": "フェルト",
          "text": "今日はメルちゃんを迎えた日です。父さん、母さん、準備はよろしいですか？",
          "next": "d",
          "location": "フェルトの自宅",
          "background": "felt_room_evening.png",
          "character": "felt_smile.png",
          "elapsedMinutes": 75
        },
        "d": {
          "speaker": "",
          "text": "メルちゃんの前に、小さなケーキが置かれた。",
          "next": "e",
          "background": "felt_mel_celebration.png",
          "character": null,
          "showCake": true,
          "elapsedMinutes": 90
        },
        "e": {
          "speaker": "フェルト",
          "text": "メルちゃん、おめでとう。これからも元気でいてくださいね。",
          "next": "f"
        },
        "f": {
          "speaker": "",
          "text": "フェルトはメルちゃんの方へ顔を近づけ、嬉しそうに微笑んだ。",
          "next": "g",
          "background": "felt_room_evening.png",
          "character": "felt_smile.png"
        },
        "g": {
          "speaker": "フェルト",
          "text": "一緒に祝ってくださる方がいるのは初めてです。ありがとうございます。",
          "choices": [
            {
              "text": "また来年もお祝いしましょう。",
              "next": "g_choice0"
            },
            {
              "text": "メルちゃん、おめでとう。",
              "next": "g_choice1"
            },
            {
              "text": "一緒にお祝いできて嬉しいです。",
              "next": "extra_choice_2_15"
            }
          ],
          "character": "felt_smile.png"
        },
        "h": {
          "speaker": "",
          "text": "ケーキを食べながら、たわいもない話をして過ごした。",
          "next": "i",
          "elapsedMinutes": 150
        },
        "i": {
          "speaker": "フェルト",
          "text": "今日は忘れられない日になりそうです。",
          "next": "family_photo",
          "character": "felt_smile.png"
        },
        "a_choice0": {
          "speaker": "フェルト",
          "text": "そうですね。可愛らしいですし、きっと喜びます。",
          "next": "b",
          "cake": "strawberry"
        },
        "a_choice1": {
          "speaker": "フェルト",
          "text": "ええ。メルちゃんも喜ぶと思います。",
          "next": "b",
          "cake": "chocolate"
        },
        "g_choice0": {
          "speaker": "フェルト",
          "text": "……ええ。そうできたら嬉しいですね。",
          "next": "h"
        },
        "g_choice1": {
          "speaker": "フェルト",
          "text": "ほら、メルちゃん。良かったですね。",
          "next": "h"
        },
        "family_photo": {
          "speaker": "",
          "text": "せっかくなので、フェルトと家族の写真を撮ってあげた。",
          "background": "felt_family_photo_evening.png",
          "character": null,
          "end": true,
          "elapsedMinutes": 180
        },
        "extra_choice_2_15": {
          "speaker": "フェルト",
          "text": "そう言っていただけて嬉しいです。",
          "next": "h"
        }
      },
      "trigger": "other",
      "gapDays": 5,
      "startHour": 15,
      "durationMinutes": 180,
      "chatHour": 11
    },
    "route_05": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "フェルトの自宅",
          "background": "felt_room.png",
          "character": "felt_smile.png",
          "speaker": "",
          "text": "フェルトの家でお茶を飲んでいると、彼は棚の家族を眺めた。",
          "next": "a"
        },
        "a": {
          "speaker": "フェルト",
          "text": "あなたは、私の家族を自然に受け入れてくださいますね。",
          "next": "b"
        },
        "b": {
          "speaker": "フェルト",
          "text": "少し、昔の話をしてもよろしいでしょうか。",
          "choices": [
            {
              "text": "もちろんです。",
              "next": "b_choice0"
            },
            {
              "text": "無理に話さなくてもいいですよ。",
              "next": "b_choice1"
            },
            {
              "text": "ゆっくりで大丈夫です。",
              "next": "extra_choice_2_15"
            }
          ],
          "character": "felt_serious.png"
        },
        "c": {
          "speaker": "フェルト",
          "text": "幼い頃、私は両親に捨てられました。どうしてなのか、今でもよく分かりません。",
          "next": "d",
          "character": "felt_sad.png",
          "elapsedMinutes": 30
        },
        "d": {
          "speaker": "",
          "text": "フェルトは湯呑みを両手で包み、少し黙った。",
          "next": "e"
        },
        "e": {
          "speaker": "フェルト",
          "text": "家族がいることが、当たり前ではないと知りました。帰っても誰もいないというのは、寂しいものです。",
          "next": "f"
        },
        "f": {
          "speaker": "フェルト",
          "text": "今は帰れば皆がいます。朝には挨拶をして、夜には一緒に食事をする。それだけで、私は十分なんです。",
          "next": "n1",
          "character": "felt_normal.png"
        },
        "n1": {
          "location": "フェルトの自宅",
          "speaker": "",
          "text": "棚のクマたちは、何度も手入れされてきたようだった。",
          "next": "g",
          "elapsedMinutes": 60
        },
        "g": {
          "speaker": "フェルト",
          "text": "父も母も、メルちゃんも。私にとっては、かけがえのない家族です。",
          "choices": [
            {
              "text": "大切な家族なんですね。",
              "next": "g_choice0"
            },
            {
              "text": "皆さんと会えてよかったです。",
              "next": "g_choice1"
            },
            {
              "text": "これからも大切にしてください。",
              "next": "extra_choice_2_16"
            }
          ],
          "character": "felt_serious.png"
        },
        "n2": {
          "location": "フェルトの自宅",
          "character": "felt_smile.png",
          "speaker": "",
          "text": "フェルトは家族を見つめ、静かに微笑んだ。",
          "next": "h"
        },
        "h": {
          "speaker": "フェルト",
          "text": "聞いてくださって、ありがとうございました。",
          "end": true,
          "character": "felt_smile.png",
          "elapsedMinutes": 90
        },
        "b_choice0": {
          "speaker": "フェルト",
          "text": "ありがとうございます。",
          "next": "c"
        },
        "b_choice1": {
          "speaker": "フェルト",
          "text": "いえ、あなたにはお話ししておきたいんです。",
          "next": "c"
        },
        "g_choice0": {
          "speaker": "フェルト",
          "text": "ええ。これからも大切にしていきたいです。",
          "next": "n2"
        },
        "g_choice1": {
          "speaker": "フェルト",
          "text": "……そう言ってくださる方に出会えて、私も嬉しいです。",
          "next": "n2"
        },
        "extra_choice_2_15": {
          "speaker": "フェルト",
          "text": "ありがとうございます。",
          "next": "c"
        },
        "extra_choice_2_16": {
          "speaker": "フェルト",
          "text": "ええ、もちろんです。",
          "next": "n2"
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 15,
      "durationMinutes": 90,
      "chatHour": 13
    },
    "route_06": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "道路",
          "background": "coastal_road_evening.png",
          "character": "felt_smile.png",
          "speaker": "",
          "text": "フェルトと海沿いの道を歩いた。夕暮れの風が、少し冷たくなってきた。",
          "next": "n0_extra0"
        },
        "n1": {
          "location": "フェルトの自宅",
          "speaker": "フェルト",
          "text": "お粥の材料を買ってきますね。メルちゃん、この人のことをお願いします。",
          "next": "mel_hand",
          "background": "felt_room_night.png",
          "elapsedMinutes": 60
        },
        "n2": {
          "location": "フェルトの自宅",
          "speaker": "",
          "text": "フェルトが出かけてから三十分ほど経った。うとうとしているうちに、焦げたような匂いがしてきた。",
          "next": "n2_extra0",
          "character": null,
          "elapsedMinutes": 90
        },
        "n3": {
          "location": "アパート前",
          "background": "felt_rescue.png",
          "character": null,
          "speaker": "",
          "text": "目を覚ますと、すぐ目の前にフェルトがいた。",
          "next": "n3_extra0",
          "elapsedMinutes": 100
        },
        "n4": {
          "location": "主人公の自宅",
          "background": "room_night.png",
          "character": null,
          "speaker": "",
          "text": "消防職員によると、出火原因はまだ分からないという。今夜はこちらの家で休んでもらうことにして、フェルトとメルちゃんを連れて帰った。",
          "next": "n4_extra0",
          "elapsedMinutes": 300
        },
        "fever_care": {
          "location": "道路",
          "speaker": "フェルト",
          "text": "顔色が悪いですよ。私の家が近いので、少し休んでいきませんか？",
          "next": "fever_home",
          "character": "felt_serious.png"
        },
        "fever_home": {
          "location": "フェルトの自宅",
          "background": "felt_room_evening.png",
          "character": "felt_serious.png",
          "speaker": "",
          "text": "フェルトの家で体温を測ると高熱が出ていた。布団を借り、横になる。",
          "next": "fever_home_extra0",
          "elapsedMinutes": 15
        },
        "mel_hand": {
          "location": "フェルトの自宅",
          "text": "熱で意識が朦朧とする中、フェルトがそっとメルちゃんを手に持たせてくれた。",
          "speaker": "",
          "next": "mel_hand_extra0"
        },
        "n0_extra0": {
          "speaker": "フェルト",
          "text": "随分と日が暮れるのが早くなりましたね。",
          "next": "n0_extra1"
        },
        "n0_extra1": {
          "speaker": "フェルト",
          "text": "今日はメルちゃんも留守番です。帰ったら、海の話をしてあげようと思います。",
          "next": "n0_extra2"
        },
        "n0_extra2": {
          "speaker": "",
          "text": "返事をしようとしたが、急に寒気がした。足元がふらつく。",
          "next": "n0_extra3"
        },
        "n0_extra3": {
          "speaker": "player",
          "text": "……少し、気分が悪いかもしれません。",
          "next": "fever_care"
        },
        "fever_home_extra0": {
          "speaker": "フェルト",
          "text": "かなり熱がありますね。無理をさせてしまいましたか。",
          "next": "fever_home_extra1",
          "character": "felt_confused.png"
        },
        "fever_home_extra1": {
          "speaker": "player",
          "text": "少し休めば大丈夫です。",
          "next": "fever_home_extra2"
        },
        "fever_home_extra2": {
          "speaker": "フェルト",
          "text": "今は何も心配せず、横になっていてください。",
          "next": "n1",
          "character": "felt_serious.png"
        },
        "mel_hand_extra0": {
          "speaker": "",
          "text": "手のひらに小さな、柔らかい感触が残った。",
          "next": "mel_hand_extra1"
        },
        "mel_hand_extra1": {
          "speaker": "フェルト",
          "text": "すぐ戻りますからね。",
          "next": "mel_hand_extra2"
        },
        "mel_hand_extra2": {
          "speaker": "",
          "text": "玄関の扉が閉まる音がした。",
          "next": "n2"
        },
        "n2_extra0": {
          "speaker": "",
          "text": "遠くで何かが割れる音がした。薄く目を開けると、部屋が煙で霞んでいる。",
          "next": "n2_extra1"
        },
        "n2_extra1": {
          "speaker": "",
          "text": "起き上がろうとしても体に力が入らない。手の中のメルちゃんを握りしめた。",
          "next": "n2_extra2"
        },
        "n2_extra2": {
          "speaker": "フェルト",
          "text": "……！ どこですか！",
          "next": "n2_extra3",
          "elapsedMinutes": 95
        },
        "n2_extra3": {
          "speaker": "",
          "text": "聞き覚えのある声がした。そこで意識が途切れた。",
          "next": "n3"
        },
        "n3_extra0": {
          "speaker": "",
          "text": "冷たい外の空気に触れ、ようやく外へ連れ出してもらったのだと気づいた。",
          "next": "n3_extra1"
        },
        "n3_extra1": {
          "speaker": "フェルト",
          "text": "良かった……本当に、良かった。",
          "next": "n3_extra2"
        },
        "n3_extra2": {
          "speaker": "",
          "text": "アパートの方では、まだ炎が上がっていた。手を開くと、小さな白いクマがいた。",
          "next": "n3_extra3",
          "background": "felt_fire_background.png"
        },
        "n3_extra3": {
          "speaker": "フェルト",
          "text": "……メルちゃん。",
          "next": "n3_extra4"
        },
        "n3_extra4": {
          "speaker": "",
          "text": "彼は小さなクマを両手で包み、燃えた部屋の方を見つめた。",
          "next": "fire_stop"
        },
        "n3_extra5": {
          "speaker": "フェルト",
          "text": "……。",
          "next": "n3_extra6",
          "background": "felt_fire_background.png"
        },
        "n3_extra6": {
          "speaker": "",
          "text": "フェルトの父と母は、戻ってこなかった。彼はそれ以上、何も言わなかった。",
          "next": "n4",
          "elapsedMinutes": 150
        },
        "n4_extra0": {
          "speaker": "フェルト",
          "text": "……。",
          "next": "n4_extra1",
          "character": "felt_sad.png"
        },
        "n4_extra1": {
          "speaker": "player",
          "text": "今はゆっくり休んでください。",
          "next": "n4_extra2"
        },
        "n4_extra2": {
          "speaker": "",
          "text": "フェルトはメルちゃんを抱いたまま、長いこと黙っていた。しばらくの間、二人にここで暮らしてもらうことにした。",
          "elapsedMinutes": 330,
          "next": "recovery_open"
        },
        "fire_stop": {
          "speaker": "",
          "text": "燃えているアパートへ戻ろうとするフェルトを、消防職員が必死に引き止めた。",
          "next": "fire_cry",
          "background": "felt_fire_stop.png",
          "character": null,
          "elapsedMinutes": 110
        },
        "fire_cry": {
          "speaker": "フェルト",
          "text": "父さん！ 母さん！ まだ中にいるんです！",
          "next": "n3_extra5"
        },
        "recovery_open": {
          "location": "主人公の自宅",
          "background": "room.jpg",
          "character": "felt_sad_mel.png",
          "speaker": "",
          "text": "火災から二日後。温かいお茶を淹れると、フェルトはメルちゃんを胸ポケットに入れたまま、静かに窓の外を眺めていた。",
          "next": "recovery_talk",
          "elapsedMinutes": 2700
        },
        "recovery_talk": {
          "speaker": "フェルト",
          "text": "……ふとした時に、帰れば父と母がいるような気がするんです。",
          "choices": [
            {
              "text": "無理に元気にならなくてもいいですよ。",
              "next": "recovery_kind"
            },
            {
              "text": "メルちゃんもそばにいますよ。",
              "next": "recovery_mel"
            },
            {
              "text": "黙って隣に座る。",
              "next": "recovery_silent"
            }
          ]
        },
        "recovery_kind": {
          "speaker": "フェルト",
          "text": "……ありがとうございます。今は、少しずつ受け入れていくしかないですね。",
          "next": "recovery_shared"
        },
        "recovery_mel": {
          "speaker": "フェルト",
          "text": "ええ。私がしっかりしなければ、この子も心配するでしょうからね。",
          "next": "recovery_shared"
        },
        "recovery_silent": {
          "speaker": "",
          "text": "しばらく何も言わず、フェルトの隣で一緒に窓の外を眺めた。",
          "next": "recovery_silent_reply"
        },
        "recovery_silent_reply": {
          "speaker": "フェルト",
          "text": "……こうしてそばにいてくださるだけでも、心強いです。",
          "next": "recovery_shared"
        },
        "recovery_shared": {
          "speaker": "フェルト",
          "text": "毎日お世話になってばかりですみません。明日は、私にも何かお手伝いさせてください。",
          "character": "felt_normal_mel.png",
          "next": "recovery_player"
        },
        "recovery_player": {
          "speaker": "player",
          "text": "無理のない範囲で、少しずつやっていきましょう。",
          "next": "recovery_end"
        },
        "recovery_end": {
          "speaker": "",
          "text": "フェルトは小さく頷いた。二人でお茶を飲みながら、しばらく静かな時間を過ごした。",
          "elapsedMinutes": 2730,
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 17,
      "durationMinutes": 330,
      "chatHour": 14
    },
    "route_07": {
      "start": "opening",
      "trigger": "other",
      "nodes": {
        "n0": {
          "location": "主人公の自宅",
          "speaker": "フェルト",
          "background": "room.jpg",
          "character": "felt_confused_mel.png",
          "text": "火事の前に、家族と話し合ったことがあるんです。",
          "next": "n0_extra0",
          "elapsedMinutes": 15
        },
        "n1": {
          "location": "主人公の自宅",
          "speaker": "フェルト",
          "character": "felt_shy_mel.png",
          "text": "……あなたが好きです。私と、お付き合いしていただけませんか？",
          "choices": [
            {
              "text": "付き合いたい",
              "next": "end_good"
            },
            {
              "text": "友達でいたい",
              "next": "end_normal"
            }
          ],
          "elapsedMinutes": 45
        },
        "end_good": {
          "location": "主人公の自宅",
          "speaker": "フェルト",
          "text": "……本当ですか？ ありがとうございます。メルちゃん、良かったですね。",
          "end": true,
          "endingEvent": "good",
          "elapsedMinutes": 60,
          "character": "felt_smile_mel.png"
        },
        "end_normal": {
          "location": "主人公の自宅",
          "speaker": "フェルト",
          "text": "……そうですか。分かりました。これからも友人としてお付き合いいただけるなら嬉しいです。",
          "end": true,
          "endingEvent": "normal",
          "elapsedMinutes": 60,
          "character": "felt_normal_mel.png"
        },
        "n0_extra0": {
          "speaker": "フェルト",
          "text": "あなたとお付き合いしたいと、父と母に相談しました。",
          "next": "n0_extra1"
        },
        "n0_extra1": {
          "speaker": "フェルト",
          "text": "二人とも賛成してくれました。メルちゃんも、あなたなら嬉しいと言ってくれて。",
          "next": "n0_extra2"
        },
        "n0_extra2": {
          "speaker": "",
          "text": "フェルトは胸ポケットのメルちゃんに目を落とした。",
          "next": "n0_extra3",
          "character": "felt_confused_mel.png"
        },
        "n0_extra3": {
          "speaker": "フェルト",
          "text": "父と母を失ったから、誰かにそばにいてほしいというわけではありません。",
          "next": "n0_extra4",
          "character": "felt_confused_mel.png"
        },
        "n0_extra4": {
          "speaker": "フェルト",
          "text": "あなたと過ごす時間が、いつの間にか私にとって大切になっていたんです。",
          "next": "n0_extra5",
          "character": "felt_sad_mel.png",
          "elapsedMinutes": 30
        },
        "n0_extra5": {
          "speaker": "フェルト",
          "text": "私の家族を、家族として接してくださったことも……本当に嬉しかった。",
          "next": "n0_extra6"
        },
        "n0_extra6": {
          "speaker": "フェルト",
          "text": "あの時、メルちゃんを握っていてくださって、ありがとうございました。",
          "next": "n1"
        },
        "opening": {
          "location": "主人公の自宅",
          "background": "room.jpg",
          "character": "felt_smile_mel.png",
          "speaker": "",
          "text": "火災から五日が過ぎた。その間に、隕石の破片が近くの電気設備を損傷させたことが火災の原因だったと判明した。フェルトとメルちゃんは、今もここで暮らしている。",
          "next": "opening2"
        },
        "opening2": {
          "speaker": "フェルト",
          "text": "少し、お話ししてもよろしいでしょうか。",
          "character": "felt_confused_mel.png",
          "next": "n0"
        }
      },
      "gapDays": 5,
      "startHour": 15,
      "durationMinutes": 60,
      "chatHour": 12
    }
  },
  "zex": {
    "first_meeting": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "ゼクスとファミレスで初対面する。",
          "next": "n1"
        },
        "n1": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "二人で食事をしながら町や日常について話す。",
          "next": "n2"
        },
        "n2": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "また会いたいと思い、帰宅する。",
          "end": true
        }
      },
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0
      }
    },
    "kozin_meeting": {
      "start": "n0",
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0,
        "dayOffset": 12
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0,
        "dayOffset": 12
      },
      "nodes": {
        "n0": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "貴様を対龍禍の組織の構成員に任命する！",
          "next": "n1",
          "dayOffset": 0
        },
        "n1": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "手描きの龍が入った缶バッジを渡された。",
          "next": "n2",
          "dayOffset": 0
        },
        "n2": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "予備も用意してある。いつ新たな構成員が現れるか分からぬからな。",
          "next": "n3",
          "dayOffset": 0
        },
        "n3": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "後日、彼の家を訪ねた。",
          "next": "n4",
          "dayOffset": 2
        },
        "n4": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "母",
          "text": "直樹、お友達？ お茶持っていこうか。",
          "next": "n5",
          "dayOffset": 2
        },
        "n5": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "だからゼクスだ！",
          "next": "n6",
          "dayOffset": 2
        },
        "n6": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "机には龍の絵と細かな設定を書いたノートがある。",
          "next": "n7",
          "dayOffset": 2
        },
        "n7": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "これは機密文書だ。小説などではないぞ。",
          "next": "n8",
          "dayOffset": 2
        },
        "n8": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "帰り道、彼は胸元を探る。",
          "next": "n9",
          "dayOffset": 2
        },
        "n9": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "すまん、バッジを落としたようだ。いや、敵対組織の妨害工作だ！",
          "next": "n10",
          "dayOffset": 2
        },
        "n10": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "クラゲの看板を指さす。",
          "next": "n11",
          "dayOffset": 2
        },
        "n11": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "あっ、あれだ。現世でもここまで規模を膨らませていたとは。",
          "next": "n12",
          "dayOffset": 2
        },
        "n12": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "数日後、神社で儀式を行った。",
          "next": "n13",
          "dayOffset": 3
        },
        "n13": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "今こそ姿を現せ！",
          "next": "n14",
          "dayOffset": 3
        },
        "n14": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "しばらく沈黙が続く。足元をカナヘビが横切った。",
          "next": "n15",
          "dayOffset": 3
        },
        "n15": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "あ、あれが龍だ。思っていたより弱体化していたな。",
          "next": "n16",
          "dayOffset": 3
        },
        "n16": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "昨夜、空に火球が見えたという話を聞き、石を探しに出かけた。",
          "next": "n17",
          "dayOffset": 5
        },
        "n17": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "この石、妙に重いぞ。",
          "next": "n18",
          "dayOffset": 5
        },
        "n18": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "後日、専門家から本物の隕石だと知らされた。",
          "next": "n19",
          "dayOffset": 6
        },
        "n19": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "我が発見が認められたのだ！",
          "next": "n20",
          "dayOffset": 6
        },
        "n20": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "博物館へ対龍禍の組織 ゼクス名義で寄贈した。",
          "next": "n21",
          "dayOffset": 6
        },
        "n21": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "自宅で記事を開く。コメントには名前を笑うものもあった。",
          "next": "n22",
          "dayOffset": 6
        },
        "n22": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "ふん、一般人には価値が分からぬのだ。",
          "next": "n23",
          "dayOffset": 6
        },
        "n23": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "発見そのものはすごいと伝えると、彼は嬉しそうに目を伏せた。",
          "next": "n24",
          "dayOffset": 6
        },
        "n24": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "街で数量限定のイカスミパスタの広告を見かけた。",
          "next": "n25",
          "dayOffset": 7
        },
        "n25": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "漆黒の麺か。……高いな。",
          "next": "n26",
          "dayOffset": 7
        },
        "n26": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "アクセサリー店の前でも値札を見てため息をついた。",
          "next": "n27",
          "dayOffset": 7
        },
        "n27": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "数日後、神社に呼び出された。",
          "next": "n28",
          "dayOffset": 12
        },
        "n28": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "我が魂の契約を……ええと、少し待て。",
          "next": "n29",
          "dayOffset": 12
        },
        "n29": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "紙を取り出して長い文章を読み上げる。意味がよく分からない。",
          "next": "n30",
          "dayOffset": 12
        },
        "n30": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ゼクス",
          "text": "……もういい。僕は……。",
          "next": "n31",
          "dayOffset": 12
        },
        "n31": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "黒水晶で作ったペンダントを差し出した。",
          "end": true,
          "dayOffset": 12
        }
      }
    },
    "route_01": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "海岸・公園",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "海岸でゼクスと魔法陣を描き直す。ゼクスは主人公を対龍禍の組織の仲間として迎える。",
          "next": "n1"
        },
        "n1": {
          "location": "海岸・公園",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "帰り道、公園の黒猫を使い魔と呼ぶ。",
          "choices": [
            {
              "text": "話を続ける",
              "next": "continue_end"
            },
            {
              "text": "中二病なんて馬鹿みたいだ",
              "next": "bad_end"
            }
          ]
        },
        "continue_end": {
          "location": "海岸・公園",
          "text": "そのまま話を続けた。",
          "end": true
        },
        "bad_end": {
          "location": "海岸・公園",
          "text": "相手は傷つき、関係は途絶えた。",
          "end": true,
          "endingEvent": "bad"
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_02": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ショッピングモール",
          "background": "mall.png",
          "character": null,
          "speaker": "",
          "text": "イカスミパスタの貼り紙を見て漆黒の麺と呼ぶが、値段を見て諦める。",
          "next": "n1"
        },
        "n1": {
          "location": "ショッピングモール",
          "background": "mall.png",
          "character": null,
          "speaker": "",
          "text": "アクセサリーも高価で買えない。",
          "end": true
        }
      },
      "trigger": "player",
      "gapDays": 4,
      "startHour": 12,
      "durationMinutes": 90
    },
    "route_03": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ゼクスの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "魔法陣やオカルト関連の研究本が並ぶ。",
          "next": "n1"
        },
        "n1": {
          "location": "ゼクスの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "母親が直樹と呼び、本名が判明する。",
          "next": "badge_gift"
        },
        "badge_gift": {
          "location": "ゼクスの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "ゼクスは本を閉じ、町を守るための研究なのだと念を押す。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_04": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "ゼクス",
          "text": "そういえば貴様にこれを渡すのを忘れていたな。",
          "next": "badge_missing"
        },
        "n1": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "ゼクス",
          "text": "我が紋章が消失した……！ あの敵対組織の仕業に違いない！",
          "next": "unknown_sign"
        },
        "badge_search": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "",
          "text": "通ってきた道を探すが、バッジは見つからなかった。",
          "end": true
        },
        "badge_missing": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "text": "いつも自作の紋章バッジを入れているポケットを探すが、今日は見当たらない。",
          "speaker": "",
          "next": "n1"
        },
        "unknown_sign": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "text": "ゼクスは道路脇にある、奇妙なクラゲのような絵の看板を指差す。",
          "speaker": "",
          "next": "badge_search"
        }
      },
      "trigger": "auto",
      "gapDays": 5,
      "startHour": 15,
      "durationMinutes": 90
    },
    "route_05": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "神社",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "龍の解放が近いというので神社に来た。ゼクスが指差した先にいたのは、ただのトカゲだった。",
          "next": "n1"
        },
        "n1": {
          "location": "神社",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "ゼクスはトカゲの行方を真剣に見守っていた。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 15,
      "durationMinutes": 90
    },
    "route_06": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "海岸",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "海岸で結界の様子を見に来たゼクスが、最近の噂を思い出したように口を開く。",
          "next": "uma_theory"
        },
        "uma_theory": {
          "location": "海岸",
          "background": null,
          "character": null,
          "text": "そういえば最近のUMAだが、敵対組織はクラゲを信仰していた……もしや召喚儀式に成功したのか。もう時間も限られているな。",
          "speaker": "ゼクス",
          "next": "meteor_found"
        },
        "meteor_found": {
          "location": "海岸",
          "background": null,
          "character": null,
          "text": "火球の後、隕石の破片を発見。結界で町から逸らしたと主張する。",
          "speaker": "",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 18,
      "durationMinutes": 90
    },
    "route_07": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "町",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "専門家が鑑定し、隕石は博物館へ寄贈される。",
          "next": "n1"
        },
        "n1": {
          "location": "町",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "町の掲示板に、対龍禍の組織・ゼクス名義の隕石発見の記事が貼られる。",
          "end": true
        }
      },
      "trigger": "auto",
      "gapDays": 5,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_08": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "神社",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "レストランの食事と贈り物を考えていたが買えなかったと明かす。",
          "next": "treasure"
        },
        "n1": {
          "location": "神社",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "大切な黒水晶で作ったペンダントを渡す。",
          "next": "n2"
        },
        "n2": {
          "location": "神社",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "壮大な告白の台詞を忘れ、メモを読む。最後は素の直樹として気持ちを伝える。",
          "next": "n3"
        },
        "n3": {
          "location": "神社",
          "speaker": "ゼクス",
          "background": null,
          "character": null,
          "text": "僕は、あなたのことが好きです！",
          "choices": [
            {
              "text": "付き合いたい",
              "next": "end_good"
            },
            {
              "text": "友達でいたい",
              "next": "end_normal"
            }
          ]
        },
        "end_good": {
          "location": "神社",
          "speaker": "",
          "text": "二人は気持ちを確かめ合った。",
          "end": true,
          "endingEvent": "good"
        },
        "end_normal": {
          "location": "神社",
          "speaker": "",
          "text": "二人はこれからの関係について話した。",
          "end": true,
          "endingEvent": "normal"
        },
        "treasure": {
          "location": "神社",
          "background": null,
          "character": null,
          "text": "前世の財宝があれば、それを貴様に渡せたのだがな。",
          "speaker": "ゼクス",
          "next": "n1"
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 17,
      "durationMinutes": 90
    }
  },
  "yusuke": {
    "first_meeting": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "海沿いのカフェに入ると、窓際の席にユウスケさんのアイコンとよく似た男性が座っていた。",
          "character": "yusuke_normal.png",
          "next": "hello",
          "location": "カフェ",
          "background": "yusuke_cafe.png"
        },
        "hello": {
          "speaker": "ユウスケ",
          "text": "{player}か？ どうも。ユウスケだ。",
          "next": "greet",
          "background": "yusuke_cafe.png"
        },
        "greet": {
          "speaker": "ユウスケ",
          "text": "座ってくれ。まだ何も頼んでいないからな。",
          "choices": [
            {
              "text": "はじめまして。",
              "next": "greet_a",
              "affection": 1
            },
            {
              "text": "今日はありがとうございます。",
              "next": "greet_b",
              "affection": 1
            },
            {
              "text": "すぐに分かりました。",
              "next": "greet_c",
              "affection": 1
            }
          ],
          "background": "yusuke_cafe.png"
        },
        "greet_a": {
          "speaker": "ユウスケ",
          "text": "ああ、よろしく。",
          "next": "menu",
          "background": "yusuke_cafe.png"
        },
        "greet_b": {
          "speaker": "ユウスケ",
          "text": "気にするな。俺も会ってみたかったからな。",
          "next": "menu",
          "background": "yusuke_cafe.png"
        },
        "greet_c": {
          "speaker": "ユウスケ",
          "text": "ああ。アイコンとあまり変わらないだろ。",
          "next": "menu",
          "background": "yusuke_cafe.png"
        },
        "menu": {
          "speaker": "",
          "text": "席に着き、メニューを開いた。",
          "next": "order",
          "background": "yusuke_cafe.png"
        },
        "order": {
          "speaker": "ユウスケ",
          "text": "何にする？",
          "choices": [
            {
              "text": "コーヒーにします。",
              "next": "coffee",
              "affection": 1
            },
            {
              "text": "紅茶にします。",
              "next": "tea",
              "affection": 1
            },
            {
              "text": "おすすめはありますか？",
              "next": "recommend",
              "affection": 1
            }
          ],
          "background": "yusuke_cafe.png"
        },
        "coffee": {
          "speaker": "ユウスケ",
          "text": "じゃあ、俺も同じものにする。",
          "next": "drink",
          "background": "yusuke_cafe.png"
        },
        "tea": {
          "speaker": "ユウスケ",
          "text": "分かった。俺はコーヒーにする。",
          "next": "drink",
          "background": "yusuke_cafe.png"
        },
        "recommend": {
          "speaker": "ユウスケ",
          "text": "ここのコーヒーはうまいぞ。俺はそれにする。",
          "next": "recommend_accept",
          "background": "yusuke_cafe.png"
        },
        "drink": {
          "speaker": "",
          "text": "注文を済ませ、しばらくすると飲み物が運ばれてきた。",
          "next": "talk",
          "sceneHour": 13,
          "sceneMinute": 20,
          "background": "yusuke_cafe.png"
        },
        "talk": {
          "speaker": "ユウスケ",
          "text": "こうして話すのは、電話とはまた違うな。",
          "choices": [
            {
              "text": "腕時計、素敵ですね。",
              "next": "watch",
              "affection": 1
            },
            {
              "text": "よくこのカフェに来るんですか？",
              "next": "cafe",
              "affection": 1
            },
            {
              "text": "この辺りは静かですね。",
              "next": "quiet",
              "affection": 1
            }
          ],
          "background": "yusuke_cafe.png"
        },
        "watch": {
          "speaker": "ユウスケ",
          "text": "これか。母にもらったものでな。長く使っているんだ。",
          "next": "watch_more",
          "background": "yusuke_cafe.png"
        },
        "watch_more": {
          "speaker": "",
          "text": "彼は腕時計にちらりと目を落とした。",
          "next": "town",
          "background": "yusuke_cafe.png"
        },
        "cafe": {
          "speaker": "ユウスケ",
          "text": "たまにな。落ち着いて過ごせるから。",
          "next": "town",
          "background": "yusuke_cafe.png"
        },
        "quiet": {
          "speaker": "ユウスケ",
          "text": "ああ。騒がしくないのがいい。",
          "next": "town",
          "background": "yusuke_cafe.png"
        },
        "town": {
          "speaker": "ユウスケ",
          "text": "この町で気に入った場所は見つかったか？",
          "character": "yusuke_normal.png",
          "choices": [
            {
              "text": "海沿いの景色が気に入っています。",
              "next": "town_a",
              "affection": 1
            },
            {
              "text": "まだあまり出かけていないんです。",
              "next": "town_b",
              "affection": 1
            },
            {
              "text": "商店街が気になっています。",
              "next": "town_c",
              "affection": 1
            }
          ],
          "background": "yusuke_cafe.png"
        },
        "town_a": {
          "speaker": "ユウスケ",
          "text": "ああ。海沿いはいいな。",
          "character": "yusuke_smile.png",
          "next": "phone",
          "background": "yusuke_cafe.png"
        },
        "town_b": {
          "speaker": "ユウスケ",
          "text": "そうか。少しずつ見て回るといい。",
          "next": "phone",
          "background": "yusuke_cafe.png"
        },
        "town_c": {
          "speaker": "ユウスケ",
          "text": "古い店もいくつか残っているからな。",
          "character": "yusuke_smile.png",
          "next": "phone",
          "background": "yusuke_cafe.png"
        },
        "phone": {
          "speaker": "",
          "text": "ふと、テーブルに置かれた彼のスマートフォンが震えた。",
          "next": "phone_check",
          "sceneHour": 14,
          "sceneMinute": 0,
          "background": "yusuke_cafe.png"
        },
        "phone_check": {
          "speaker": "ユウスケ",
          "text": "……悪い。仕事の連絡だ。",
          "character": "yusuke_serious.png",
          "next": "phone_reply",
          "background": "yusuke_cafe.png"
        },
        "phone_reply": {
          "speaker": "",
          "text": "彼は短く返信すると、スマートフォンをしまった。",
          "next": "leave",
          "background": "yusuke_cafe.png"
        },
        "leave": {
          "speaker": "ユウスケ",
          "text": "悪いが、今日はこの辺にしてもいいか？ 少し戻らないといけなくなった。",
          "choices": [
            {
              "text": "大丈夫です。お仕事頑張ってください。",
              "next": "leave_a",
              "affection": 1
            },
            {
              "text": "忙しいのに来てくれてありがとうございます。",
              "next": "leave_b",
              "affection": 1
            },
            {
              "text": "また時間があるときに会いましょう。",
              "next": "leave_c",
              "affection": 1
            }
          ],
          "background": "yusuke_cafe.png"
        },
        "leave_a": {
          "speaker": "ユウスケ",
          "text": "ありがとう。助かる。",
          "character": "yusuke_smile.png",
          "next": "exit",
          "background": "yusuke_cafe.png"
        },
        "leave_b": {
          "speaker": "ユウスケ",
          "text": "いや、来てよかったと思ってる。",
          "character": "yusuke_smile.png",
          "next": "exit",
          "background": "yusuke_cafe.png"
        },
        "leave_c": {
          "speaker": "ユウスケ",
          "text": "ああ、そうしよう。",
          "character": "yusuke_smile.png",
          "next": "exit",
          "background": "yusuke_cafe.png"
        },
        "exit": {
          "speaker": "ユウスケ",
          "text": "今日はありがとう。またな。",
          "next": "depart",
          "background": "yusuke_cafe.png"
        },
        "depart": {
          "speaker": "",
          "text": "店を出ると、ユウスケさんは足早に歩いていった。帰宅することにした。",
          "character": null,
          "end": true,
          "sceneHour": 14,
          "sceneMinute": 10,
          "background": "yusuke_cafe.png"
        },
        "recommend_accept": {
          "speaker": "{player}",
          "text": "それでは、同じものをお願いします。",
          "next": "drink",
          "background": "yusuke_cafe.png"
        }
      },
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 14,
        "minute": 15
      },
      "returnTime": {
        "day": 4,
        "hour": 14,
        "minute": 45
      }
    },
    "kozin_meeting": {
      "start": "n0",
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0,
        "dayOffset": 7
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0,
        "dayOffset": 7
      },
      "nodes": {
        "n0": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "ああ、だから前も聞いてきたのか。これは乳首の毛だ。",
          "next": "n1",
          "dayOffset": 0
        },
        "n1": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "彼は首元の黒い束を指した。",
          "next": "n2",
          "dayOffset": 0
        },
        "n2": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "片方で五メートルくらいだな。",
          "choices": [
            {
              "text": "話を続ける",
              "next": "n3"
            },
            {
              "text": "気持ち悪い",
              "next": "bad_end"
            }
          ],
          "dayOffset": 0
        },
        "n3": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "昔は暖房代も惜しかったからな。意外と暖かいんだ。",
          "next": "n4",
          "dayOffset": 0
        },
        "n4": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "母と二人で暮らしていた頃は、自分で料理を作っていた。",
          "next": "n5",
          "dayOffset": 0
        },
        "n5": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "古い腕時計を見せてくれる。",
          "next": "n6",
          "dayOffset": 0
        },
        "n6": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "店を始めたとき母がくれたものだ。今もちゃんと動くんだ。",
          "next": "n7",
          "dayOffset": 0
        },
        "n7": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "今はイタリア料理の店をいくつかやっている。",
          "next": "n8",
          "dayOffset": 0
        },
        "n8": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "数量限定の新メニューが話題になっているらしい。",
          "next": "n9",
          "dayOffset": 7
        },
        "n9": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "後日、アパート火災のニュースが流れた。",
          "next": "n10",
          "dayOffset": 8
        },
        "n10": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "火事か……気をつけないとな。",
          "next": "n11",
          "dayOffset": 8
        },
        "n11": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "別の日、彼が昔よく来たという丘を訪れた。",
          "next": "n12",
          "dayOffset": 9
        },
        "n12": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "店がうまくいかない頃は、ここでよく考え事をしたものだ。",
          "next": "n13",
          "dayOffset": 9
        },
        "n13": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "足元の土が崩れた。視界が落ちる。",
          "next": "n14",
          "dayOffset": 9
        },
        "n14": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "これにつかまれ！",
          "next": "n15",
          "dayOffset": 9
        },
        "n15": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "黒い束が垂れてきた。必死につかまり、どうにか上へ戻る。",
          "next": "n16",
          "dayOffset": 9
        },
        "n16": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "彼は地面に倒れていた。周囲には長い黒い毛が散らばっている。",
          "next": "n17",
          "dayOffset": 9
        },
        "n17": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "しばらくして彼は目を開けた。",
          "next": "n18",
          "dayOffset": 9
        },
        "n18": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "無事か。よかった。",
          "next": "n19",
          "dayOffset": 9
        },
        "n19": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "普段からたまに抜けることはあったんだけどな。一度にこんなに抜けたのは初めてだ。",
          "next": "n20",
          "dayOffset": 9
        },
        "n20": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "数日後、駅前に現れた彼は以前と同じようなマフラーを巻いていた。",
          "next": "n21",
          "dayOffset": 12
        },
        "n21": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "抜けた毛で作ったんだ。",
          "next": "n22",
          "dayOffset": 12
        },
        "n22": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "彼の店へ案内され、黒いパスタが運ばれてくる。",
          "next": "n23",
          "dayOffset": 12
        },
        "n23": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "数量限定の新メニューだ。",
          "next": "n24",
          "dayOffset": 7
        },
        "n24": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "皿とマフラーを交互に見てしまう。",
          "next": "n25",
          "dayOffset": 7
        },
        "n25": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "ユウスケ",
          "text": "どうした？ 食べないのか？",
          "end": true,
          "dayOffset": 7
        },
        "continue_end": {
          "location": "街",
          "text": "そのまま話を続けた。",
          "end": true
        },
        "bad_end": {
          "location": "街",
          "speaker": "ユウスケ",
          "text": "人に向かってそんな失礼なことを言う人だとは思わなかった。",
          "end": true,
          "endingEvent": "bad"
        }
      }
    },
    "route_01": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "なかなか寝つけない。飲み物でも買って、少し気分転換をすることにした。",
          "character": null,
          "background": "room_night.png",
          "location": "自宅",
          "next": "n1"
        },
        "n1": {
          "speaker": "",
          "text": "夜のコンビニに向かうと、入口の近くに見覚えのある姿があった。",
          "character": "yusuke_normal.png",
          "background": "convenience_store_exterior_night.png",
          "location": "コンビニ",
          "next": "n2",
          "elapsedMinutes": 10
        },
        "n2": {
          "speaker": "ユウスケ",
          "text": "……{player}か。こんな時間に珍しいな。",
          "choices": [
            {
              "text": "眠れなくて、飲み物を買いに来ました。",
              "next": "n3",
              "affection": 1
            },
            {
              "text": "少し気分転換に出てきました。",
              "next": "n3b",
              "affection": 1
            }
          ]
        },
        "n3": {
          "speaker": "ユウスケ",
          "text": "そうか。俺もちょうど何か買おうと思っていたところだ。",
          "next": "n4"
        },
        "n3b": {
          "speaker": "ユウスケ",
          "text": "そうか。少し外の空気を吸うのも悪くないな。",
          "next": "n4"
        },
        "n4": {
          "speaker": "ユウスケ",
          "text": "何か飲むか？ 俺がおごるよ。",
          "choices": [
            {
              "text": "温かい飲み物をお願いします。",
              "next": "n5a",
              "affection": 1
            },
            {
              "text": "お茶をお願いします。",
              "next": "n5b",
              "affection": 1
            },
            {
              "text": "自分で買いますよ。",
              "next": "n5c",
              "affection": 1
            }
          ]
        },
        "n5a": {
          "speaker": "ユウスケ",
          "text": "分かった。中に入るか。",
          "next": "buy"
        },
        "n5b": {
          "speaker": "ユウスケ",
          "text": "ああ。",
          "next": "buy"
        },
        "n5c": {
          "speaker": "ユウスケ",
          "text": "いいから。今日は俺におごらせてくれ。",
          "character": "yusuke_smile.png",
          "next": "buy"
        },
        "n6": {
          "speaker": "",
          "text": "店を出ると、ユウスケさんが飲み物を手渡してくれた。",
          "next": "n7",
          "elapsedMinutes": 15,
          "background": "convenience_store_exterior_night.png",
          "character": "yusuke_normal.png"
        },
        "n7": {
          "speaker": "ユウスケ",
          "text": "少し座っていくか？ 近くに公園がある。",
          "next": "n8"
        },
        "n8": {
          "speaker": "",
          "text": "二人で公園のベンチに腰掛けた。夜風が心地よい。",
          "character": "yusuke_normal.png",
          "background": "park_night.png",
          "location": "公園",
          "next": "n9",
          "elapsedMinutes": 20
        },
        "n9": {
          "speaker": "ユウスケ",
          "text": "夜は静かでいいな。",
          "choices": [
            {
              "text": "夜に散歩することが多いんですか？",
              "next": "n10a",
              "affection": 1
            },
            {
              "text": "昼間と違った雰囲気ですね。",
              "next": "n10b",
              "affection": 1
            },
            {
              "text": "ユウスケさんも眠れないんですか？",
              "next": "n10c",
              "affection": 1
            }
          ]
        },
        "n10a": {
          "speaker": "ユウスケ",
          "text": "たまにな。仕事が終わってから歩くことがある。",
          "next": "n11"
        },
        "n10b": {
          "speaker": "ユウスケ",
          "text": "ああ。この時間なら人もほとんどいない。",
          "next": "n11"
        },
        "n10c": {
          "speaker": "ユウスケ",
          "text": "今日は少し外の空気を吸いたかっただけだ。",
          "next": "n11"
        },
        "n11": {
          "speaker": "",
          "text": "街灯の下で、二人でしばらく飲み物を飲んだ。",
          "next": "game_q",
          "elapsedMinutes": 35
        },
        "n12": {
          "speaker": "ユウスケ",
          "text": "少しは気分転換になったか？",
          "choices": [
            {
              "text": "はい。気分が落ち着きました。",
              "next": "n13a",
              "affection": 1
            },
            {
              "text": "もう少し話していたいです。",
              "next": "n13b",
              "affection": 1
            }
          ]
        },
        "n13a": {
          "speaker": "ユウスケ",
          "text": "それならよかった。",
          "character": "yusuke_smile.png",
          "next": "n14"
        },
        "n13b": {
          "speaker": "ユウスケ",
          "text": "……そうか。じゃあ、もう少しだけな。",
          "character": "yusuke_smile.png",
          "next": "n13_extra"
        },
        "n14": {
          "speaker": "ユウスケ",
          "text": "そろそろ帰るか。夜更かししすぎるなよ。",
          "next": "n15",
          "elapsedMinutes": 45
        },
        "n15": {
          "speaker": "",
          "text": "飲み物のお礼を言い、帰宅した。",
          "character": null,
          "end": true
        },
        "n13_extra": {
          "speaker": "",
          "text": "それからもう少し、他愛のない話をして過ごした。",
          "next": "n14",
          "elapsedMinutes": 44
        },
        "buy": {
          "speaker": "",
          "text": "二人で店に入った。店内には他に客がほとんどいなかった。",
          "background": "convenience_store_night.png",
          "character": null,
          "next": "buy_shelf"
        },
        "buy_shelf": {
          "speaker": "",
          "text": "飲み物売り場に向かい、ユウスケさんは二人分の飲み物を手に取った。",
          "next": "buy_smalltalk"
        },
        "buy_smalltalk": {
          "speaker": "ユウスケ",
          "text": "この時間は空いていていいな。",
          "character": "yusuke_normal.png",
          "next": "buy_reply"
        },
        "buy_reply": {
          "speaker": "{player}",
          "text": "昼間とは雰囲気が違いますね。",
          "next": "buy_register"
        },
        "buy_register": {
          "speaker": "ユウスケ",
          "text": "じゃあ、会計してくるよ。",
          "next": "buy_thanks"
        },
        "buy_thanks": {
          "speaker": "{player}",
          "text": "ありがとうございます。",
          "next": "buy_paid"
        },
        "buy_paid": {
          "speaker": "",
          "text": "ユウスケさんがレジで会計を済ませた。",
          "character": null,
          "elapsedMinutes": 14,
          "next": "n6"
        },
        "game_q": {
          "speaker": "{player}",
          "text": "ユウスケさんは、昔はどんなことをして遊んでいたんですか？",
          "next": "game_a"
        },
        "game_a": {
          "speaker": "ユウスケ",
          "text": "うちは金に余裕がなくてな。ゲーム機もなかった。母がよく公園で遊んでくれたんだ。",
          "next": "game_q2"
        },
        "game_q2": {
          "speaker": "{player}",
          "text": "そうだったんですね。ゲームセンターにも行ったことがないんですか？",
          "next": "game_a2"
        },
        "game_a2": {
          "speaker": "ユウスケ",
          "text": "ああ。子供の頃は縁がなかったし、大人になってからは仕事ばかりでな。",
          "next": "game_a3"
        },
        "game_a3": {
          "speaker": "ユウスケ",
          "text": "商店街の近くに一軒あるだろ。どんなところか、一度くらい入ってみたいな。",
          "next": "game_player"
        },
        "game_player": {
          "speaker": "{player}",
          "text": "いろんなゲームがありますし、見て回るだけでも面白いですよ。",
          "next": "game_reply"
        },
        "game_reply": {
          "speaker": "ユウスケ",
          "text": "そうか。今度のぞいてみるか。",
          "next": "game_pause"
        },
        "game_pause": {
          "speaker": "",
          "text": "その後も他愛のない話をしているうちに、飲み物がなくなった。",
          "next": "n12"
        }
      },
      "trigger": "auto",
      "gapDays": 2,
      "startHour": 23,
      "durationMinutes": 50,
      "chatHour": 22
    },
    "route_02": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "町の小さなゲームセンターにやってきた。年季の入った筐体が並んでいる。",
          "character": "yusuke_normal.png",
          "background": "arcade.png",
          "location": "ゲームセンター",
          "next": "n1"
        },
        "n1": {
          "speaker": "ユウスケ",
          "text": "こういうところなんだな。思ったよりいろんなゲームがある。",
          "next": "n2"
        },
        "n2": {
          "speaker": "ユウスケ",
          "text": "この筐体、二人で遊べるみたいだな。やったことあるか？",
          "choices": [
            {
              "text": "格闘ゲームですね。やってみますか？",
              "next": "n3a",
              "affection": 1
            },
            {
              "text": "あまりやったことがないです。",
              "next": "n3b",
              "affection": 1
            },
            {
              "text": "対戦しましょう。",
              "next": "n3c",
              "affection": 1
            }
          ]
        },
        "n3a": {
          "speaker": "ユウスケ",
          "text": "ああ。やってみるか。",
          "next": "fight"
        },
        "n3b": {
          "speaker": "ユウスケ",
          "text": "操作はここに書いてあるな。パンチ、キック、ガードか。",
          "next": "fight"
        },
        "n3c": {
          "speaker": "ユウスケ",
          "text": "いいぞ。手加減はしないからな。",
          "character": "yusuke_smile.png",
          "next": "fight"
        },
        "fight": {
          "speaker": "",
          "text": "ユウスケさんと対戦することになった。",
          "next": "result",
          "minigame": "fight"
        },
        "result": {
          "speaker": "ユウスケ",
          "text": "{fightResult}",
          "character": "yusuke_smile.png",
          "next": "n4",
          "elapsedMinutes": 25
        },
        "n4": {
          "speaker": "ユウスケ",
          "text": "……暑いな。",
          "character": "yusuke_normal.png",
          "next": "n5"
        },
        "n5": {
          "speaker": "",
          "text": "彼はジャケットを脱いだ。",
          "next": "n6",
          "character": "yusuke_reveal.png"
        },
        "n6": {
          "speaker": "",
          "text": "首に巻かれた黒い束が、シャツの左右の穴へと続いている。",
          "character": "yusuke_reveal.png",
          "next": "n7"
        },
        "n7": {
          "speaker": "{player}",
          "text": "……そのマフラー、どうなってるんですか？",
          "next": "n8"
        },
        "n8": {
          "speaker": "ユウスケ",
          "text": "これは乳首の毛だ。茂と呼んでいる。",
          "next": "n9"
        },
        "n9": {
          "speaker": "{player}",
          "text": "……乳首の毛、ですか？",
          "next": "n10"
        },
        "n10": {
          "speaker": "ユウスケ",
          "text": "ああ。長いから首に巻いているんだ。",
          "choices": [
            {
              "text": "……長すぎませんか？",
              "next": "n11a",
              "affection": 1
            },
            {
              "text": "名前までつけているんですか？",
              "next": "n11b",
              "affection": 1
            },
            {
              "text": "気持ち悪い。",
              "next": "bad_react",
              "affection": 0
            }
          ]
        },
        "n11a": {
          "speaker": "ユウスケ",
          "text": "片方で五メートルくらいあるな。",
          "next": "n12"
        },
        "n11b": {
          "speaker": "ユウスケ",
          "text": "ああ。昔から一緒にいるからな。",
          "next": "n12"
        },
        "n12": {
          "speaker": "{player}",
          "text": "それを首に巻いていたんですか……。",
          "next": "n13"
        },
        "n13": {
          "speaker": "ユウスケ",
          "text": "ああ。暖かいし、邪魔にもならないからな。",
          "next": "n14"
        },
        "n14": {
          "speaker": "",
          "text": "ユウスケさんは何事もなかったように、別の筐体に目を向けた。",
          "next": "n15"
        },
        "n15": {
          "speaker": "ユウスケ",
          "text": "せっかくだ。もう一つやっていくか。",
          "next": "n16"
        },
        "n16": {
          "speaker": "",
          "text": "不可思議な光景が頭から離れないまま、しばらく二人で遊んだ。",
          "character": null,
          "end": true,
          "elapsedMinutes": 80
        },
        "bad_react": {
          "speaker": "ユウスケ",
          "text": "……そうか。",
          "character": "yusuke_sad.png",
          "next": "bad_leave"
        },
        "bad_leave": {
          "speaker": "",
          "text": "ユウスケさんは静かにジャケットを着直した。",
          "character": "yusuke_normal.png",
          "next": "bad_end"
        },
        "bad_end": {
          "speaker": "ユウスケ",
          "text": "悪い。今日は帰る。",
          "character": "yusuke_serious.png",
          "end": true,
          "endingEvent": "bad"
        }
      },
      "trigger": "player",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 90,
      "chatHour": 10,
      "chatMinute": 42
    },
    "route_03": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "夕暮れの海岸に着き、砂浜のそばの堤防に二人で腰掛けた。海から少し冷たい風が吹いている。",
          "character": "yusuke_normal.png",
          "background": "beach_seawall_evening.png",
          "location": "海岸",
          "next": "n1"
        },
        "n1": {
          "speaker": "ユウスケ",
          "text": "今日は風があるな。",
          "choices": [
            {
              "text": "茂は暖かそうですね。",
              "next": "n2a",
              "affection": 1
            },
            {
              "text": "海の近くだと、やっぱり冷えますね。",
              "next": "n2b",
              "affection": 1
            },
            {
              "text": "ユウスケさんは寒くないんですか？",
              "next": "n2c",
              "affection": 1
            }
          ]
        },
        "n2a": {
          "speaker": "ユウスケ",
          "text": "ああ。かなり暖かいぞ。昔はずいぶん助けられた。",
          "next": "n3"
        },
        "n2b": {
          "speaker": "ユウスケ",
          "text": "ああ。海風は冷たいな。こういうときは茂が役に立つ。昔はもっと世話になった。",
          "next": "n3"
        },
        "n2c": {
          "speaker": "ユウスケ",
          "text": "俺は平気だ。茂があるからな。昔はずいぶん助けられた。",
          "next": "n3"
        },
        "n3": {
          "speaker": "ユウスケ",
          "text": "昔は金がなくてな。暖房もろくにつけられなかった。",
          "next": "n4"
        },
        "n4": {
          "speaker": "",
          "text": "彼は以前の暮らしについて、ぽつぽつと話した。",
          "character": null,
          "background": "yusuke_flashback.png",
          "location": "回想",
          "next": "n5"
        },
        "n5": {
          "speaker": "ユウスケ",
          "text": "薄い布団しかなくて、冬は茂にくるまって寝ていた。",
          "next": "n6"
        },
        "n6": {
          "speaker": "ユウスケ",
          "text": "苦楽を共にしてきたからな。いつの間にか名前までつけていた。",
          "next": "n7"
        },
        "n7": {
          "speaker": "",
          "text": "ユウスケさんは海を眺めながら、首元に手をやった。",
          "character": "yusuke_normal.png",
          "background": "beach_seawall_evening.png",
          "location": "海岸",
          "next": "n8"
        },
        "n8": {
          "speaker": "ユウスケ",
          "text": "今は昔ほど困ってないが、手放す気はないな。",
          "next": "walk_question"
        },
        "n9": {
          "speaker": "",
          "text": "冷たい風が吹き、思わず肩をすくめた。",
          "next": "n10"
        },
        "n10": {
          "speaker": "ユウスケ",
          "text": "寒いか？",
          "next": "n11"
        },
        "n11": {
          "speaker": "ユウスケ",
          "text": "ほら。寒いなら、お前も使うか。",
          "character": null,
          "background": "yusuke_beach_shigeru.png",
          "next": "n12"
        },
        "n12": {
          "speaker": "",
          "text": "彼は首元から伸びる茂の片方をこちらに差し出した。",
          "choices": [
            {
              "text": "……借りてもいいんですか？",
              "next": "n13a",
              "affection": 2
            },
            {
              "text": "ありがとうございます。",
              "next": "n13b",
              "affection": 2
            },
            {
              "text": "大丈夫です。気持ちだけ受け取ります。",
              "next": "n13c",
              "affection": 0
            }
          ]
        },
        "n13a": {
          "speaker": "ユウスケ",
          "text": "ああ。暖かいぞ。",
          "next": "n14a"
        },
        "n13b": {
          "speaker": "ユウスケ",
          "text": "気にするな。",
          "next": "n14a"
        },
        "n13c": {
          "speaker": "ユウスケ",
          "text": "そうか。冷えないようにな。",
          "next": "n14b"
        },
        "n14a": {
          "speaker": "",
          "text": "そっと茂を受け取った。思っていたよりも暖かい。",
          "next": "n15"
        },
        "n14b": {
          "speaker": "",
          "text": "ユウスケさんは茂を首元へ戻した。",
          "character": "yusuke_normal.png",
          "background": "beach_seawall_evening.png",
          "next": "n15"
        },
        "n15": {
          "speaker": "",
          "text": "波の音を聞きながら、しばらく二人で過ごした。帰る時間になり、堤防を後にした。",
          "end": true,
          "elapsedMinutes": 55
        },
        "walk_question": {
          "speaker": "{player}",
          "text": "散歩する時も、いつも首に巻いているんですか？",
          "next": "walk_answer"
        },
        "walk_answer": {
          "speaker": "ユウスケ",
          "text": "いつもじゃない。たまに茂を開放して散歩するんだ。",
          "next": "n9"
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 17,
      "durationMinutes": 65,
      "chatHour": 14,
      "chatMinute": 18
    },
    "route_04": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "教えてもらった住所に着くと、落ち着いた雰囲気のイタリアンレストランがあった。",
          "character": null,
          "background": "yusuke_restaurant_exterior.png",
          "location": "イタリアンレストラン",
          "next": "n1"
        },
        "n1": {
          "speaker": "",
          "text": "店に入ると、白いコックコートを着たユウスケさんが迎えてくれた。",
          "character": "yusuke_chef.png",
          "background": "yusuke_restaurant.png",
          "next": "n2"
        },
        "n2": {
          "speaker": "ユウスケ",
          "text": "来てくれたか。ゆっくりしていってくれ。",
          "choices": [
            {
              "text": "ご自分で料理もされるんですか？",
              "next": "n3a",
              "affection": 1
            },
            {
              "text": "その服、似合っていますね。",
              "next": "n3b",
              "affection": 1
            },
            {
              "text": "素敵なお店ですね。",
              "next": "n3c",
              "affection": 1
            }
          ]
        },
        "n3a": {
          "speaker": "ユウスケ",
          "text": "ああ。店の経営だけじゃなく、厨房にも立っている。",
          "next": "n4"
        },
        "n3b": {
          "speaker": "ユウスケ",
          "text": "ありがとう。普段はここでシェフもやっているんだ。",
          "next": "n4"
        },
        "n3c": {
          "speaker": "ユウスケ",
          "text": "ありがとう。料理も俺が作っているんだ。",
          "next": "n4"
        },
        "n4": {
          "speaker": "ユウスケ",
          "text": "今日はぜひ食べてもらいたくてな。",
          "next": "n5"
        },
        "n5": {
          "speaker": "ユウスケ",
          "text": "新しいイカスミパスタを作ったんだ。特別な麺を使ってるから数量限定だが。",
          "next": "n6"
        },
        "n6": {
          "speaker": "",
          "text": "しばらくすると、ユウスケさんが皿を運んできた。",
          "character": null,
          "background": "yusuke_ink_pasta.png",
          "next": "n7",
          "elapsedMinutes": 20
        },
        "n7": {
          "speaker": "",
          "text": "ソースだけでなく、麺まで真っ黒だ。おそるおそる口に運ぶ。",
          "choices": [
            {
              "text": "……おいしい！",
              "next": "n8a",
              "affection": 2
            },
            {
              "text": "こんなパスタ、初めて食べました。",
              "next": "n8b",
              "affection": 2
            },
            {
              "text": "見た目と違って食べやすいですね。",
              "next": "n8c",
              "affection": 1
            }
          ]
        },
        "n8a": {
          "speaker": "ユウスケ",
          "text": "そうか。よかった。",
          "background": "yusuke_restaurant_smile.png",
          "next": "n9"
        },
        "n8b": {
          "speaker": "ユウスケ",
          "text": "そうか。ゆっくり味わってくれ。",
          "background": "yusuke_restaurant_smile.png",
          "next": "n9"
        },
        "n8c": {
          "speaker": "ユウスケ",
          "text": "気に入ってくれたなら何よりだ。",
          "background": "yusuke_restaurant_smile.png",
          "next": "n9"
        },
        "n9": {
          "speaker": "",
          "text": "食事を続けると、向かいのユウスケさんがふっと微笑んだ。",
          "next": "n10"
        },
        "n10": {
          "speaker": "ユウスケ",
          "text": "……うまそうに食べるな、お前。",
          "next": "n11"
        },
        "n11": {
          "speaker": "{player}",
          "text": "だって、本当においしいですから。",
          "next": "n12"
        },
        "n12": {
          "speaker": "ユウスケ",
          "text": "そうか。",
          "next": "n13"
        },
        "n13": {
          "speaker": "",
          "text": "彼は満足そうな表情を浮かべていた。",
          "next": "n14",
          "elapsedMinutes": 45
        },
        "n14": {
          "speaker": "ユウスケ",
          "text": "ゆっくりできたか？",
          "character": "yusuke_chef.png",
          "background": "yusuke_restaurant.png",
          "next": "n15"
        },
        "n15": {
          "speaker": "{player}",
          "text": "はい。ごちそうさまでした。",
          "next": "n16"
        },
        "n16": {
          "speaker": "ユウスケ",
          "text": "そういえば最近、この辺りで不審者が出るらしいな。",
          "choices": [
            {
              "text": "この辺りでですか？",
              "next": "n17a",
              "affection": 1
            },
            {
              "text": "どんな不審者ですか？",
              "next": "n17b",
              "affection": 1
            },
            {
              "text": "夜は気をつけないとですね。",
              "next": "n17c",
              "affection": 1
            }
          ]
        },
        "n17a": {
          "speaker": "ユウスケ",
          "text": "ああ。夜に出るらしい。気をつけろよ。",
          "next": "n18"
        },
        "n17b": {
          "speaker": "ユウスケ",
          "text": "黒っぽい何かが歩いているとか。よく分からないが。",
          "next": "n18"
        },
        "n17c": {
          "speaker": "ユウスケ",
          "text": "ああ。気をつけろよ。",
          "next": "n18"
        },
        "n18": {
          "speaker": "ユウスケ",
          "text": "また食べに来てくれ。",
          "next": "n19"
        },
        "n19": {
          "speaker": "",
          "text": "お礼を言い、店を後にした。",
          "character": null,
          "background": "yusuke_restaurant_exterior.png",
          "end": true,
          "elapsedMinutes": 70
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 12,
      "durationMinutes": 80,
      "chatHour": 10,
      "chatMinute": 35
    },
    "route_05": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "ユウスケさんと丘に登った。夕日に照らされた町と海が一望できる。",
          "character": "yusuke_normal.png",
          "background": "hill_overlook_evening.png",
          "location": "丘",
          "next": "n1"
        },
        "n1": {
          "speaker": "ユウスケ",
          "text": "ここはよく来るんだ。景色がいいだろ。",
          "choices": [
            {
              "text": "きれいですね。",
              "next": "n2a",
              "affection": 1
            },
            {
              "text": "町全体が見えますね。",
              "next": "n2b",
              "affection": 1
            }
          ]
        },
        "n2a": {
          "speaker": "ユウスケ",
          "text": "ああ。何も考えずに過ごすにはちょうどいい。",
          "next": "n3"
        },
        "n2b": {
          "speaker": "ユウスケ",
          "text": "そうだな。ここからだと小さく見える。",
          "next": "n3"
        },
        "n3": {
          "speaker": "",
          "text": "もう少し海をよく見ようと、古びた木の手すりに近づいた。",
          "character": null,
          "next": "n4"
        },
        "n4": {
          "speaker": "",
          "text": "手を添えた瞬間、嫌な音がした。",
          "next": "n5",
          "sound": "rail_crack"
        },
        "n5": {
          "speaker": "",
          "text": "柵が崩れ、足元から地面が消えた。",
          "background": "hill_overlook_broken_evening.png",
          "next": "n6"
        },
        "n6": {
          "speaker": "",
          "text": "……！",
          "background": null,
          "next": "n7",
          "blackout": true
        },
        "n7": {
          "speaker": "ユウスケ",
          "text": "おい！ これに掴まれ！！",
          "next": "n8",
          "blackout": true
        },
        "n8": {
          "speaker": "",
          "text": "目を開けると、二本の黒い毛束がロープのように束ねられていた。夢中で掴む。",
          "character": null,
          "background": "yusuke_rescue.png",
          "next": "n9"
        },
        "n9": {
          "speaker": "ユウスケ",
          "text": "ぐっ……！ 離すな……っ！！",
          "next": "n10"
        },
        "n10": {
          "speaker": "",
          "text": "ユウスケさんは茂の根元を両手で掴み、顔を真っ赤にして踏ん張っている。",
          "next": "n11"
        },
        "n11": {
          "speaker": "ユウスケ",
          "text": "うおおおおおおっ！！",
          "next": "n12"
        },
        "n12": {
          "speaker": "",
          "text": "勢いよく引き上げられ、地面に倒れ込んだ。",
          "background": null,
          "next": "n13",
          "blackout": true
        },
        "n13": {
          "speaker": "",
          "text": "しばらくして目を開ける。手には大量のちぎれた茂が握られ、目の前ではユウスケさんが白目をむいて泡を吹いて倒れていた。",
          "character": null,
          "background": "yusuke_rescue_after.png",
          "next": "n14"
        },
        "n14": {
          "speaker": "{player}",
          "text": "ユウスケさん！！ 茂がぁああああ！！",
          "next": "n15"
        },
        "n15": {
          "speaker": "",
          "text": "慌ててユウスケさんに声をかける。",
          "next": "n16"
        },
        "n16": {
          "speaker": "{player}",
          "text": "ユウスケさん……！ 大丈夫ですか？",
          "next": "n17"
        },
        "n17": {
          "speaker": "ユウスケ",
          "text": "……う、うう……。",
          "next": "recover_stand"
        },
        "n18": {
          "speaker": "ユウスケ",
          "text": "お前……怪我はないか……？",
          "next": "n19",
          "background": "hill_overlook_broken_evening.png",
          "character": "yusuke_rescue_stand.png"
        },
        "n19": {
          "speaker": "{player}",
          "text": "大丈夫です。でも……茂が……。",
          "next": "n20"
        },
        "n20": {
          "speaker": "ユウスケ",
          "text": "……そうか。なら……いい。",
          "next": "n21"
        },
        "n21": {
          "speaker": "",
          "text": "ユウスケさんが歩けるようになるまで待ち、二人で丘を下りた。その後、念のため二人で病院に行き、診察を受けた。",
          "background": null,
          "end": true,
          "blackout": true,
          "elapsedMinutes": 60,
          "character": null
        },
        "recover_stand": {
          "speaker": "",
          "text": "しばらくすると、ユウスケさんはゆっくりと立ち上がった。首元からは茂が消えていた。",
          "background": "hill_overlook_broken_evening.png",
          "character": "yusuke_rescue_stand.png",
          "next": "n18"
        }
      },
      "trigger": "player",
      "gapDays": 3,
      "startHour": 17,
      "durationMinutes": 75,
      "chatHour": 13,
      "chatMinute": 12
    },
    "route_06": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "数日後、ユウスケさんを訪ねた。",
          "character": "yusuke_after_normal.png",
          "background": "yusuke_room.png",
          "location": "ユウスケの自宅",
          "next": "n1"
        },
        "n1": {
          "speaker": "ユウスケ",
          "text": "来たか。まあ、座ってくれ。",
          "next": "n2"
        },
        "n2": {
          "speaker": "{player}",
          "text": "本当にありがとうございました。……茂のこと、ごめんなさい。",
          "next": "n3"
        },
        "n3": {
          "speaker": "ユウスケ",
          "text": "気にするな。たまに抜けることもあるからな。",
          "character": "yusuke_after_smile.png",
          "next": "n4"
        },
        "n4": {
          "speaker": "",
          "text": "……たまに抜ける？ ふと、先日食べた真っ黒な麺を思い出した。",
          "next": "n5"
        },
        "n5": {
          "speaker": "ユウスケ",
          "text": "どうした？",
          "character": "yusuke_after_normal.png",
          "next": "n6"
        },
        "n6": {
          "speaker": "",
          "text": "聞いてはいけない気がした。",
          "choices": [
            {
              "text": "何でもないです。",
              "next": "n7a",
              "affection": 1
            },
            {
              "text": "茂はどうなったんですか？",
              "next": "n7b",
              "affection": 1
            },
            {
              "text": "本当に無事でよかったです。",
              "next": "n7c",
              "affection": 1
            }
          ]
        },
        "n7a": {
          "speaker": "ユウスケ",
          "text": "そうか。",
          "next": "n8"
        },
        "n7b": {
          "speaker": "ユウスケ",
          "text": "拾った分は取ってある。長い付き合いだったからな。",
          "character": "yusuke_after_sad.png",
          "next": "n8"
        },
        "n7c": {
          "speaker": "ユウスケ",
          "text": "ああ。大した怪我がなくて何よりだ。",
          "character": "yusuke_after_smile.png",
          "next": "n8"
        },
        "n8": {
          "speaker": "ユウスケ",
          "text": "茂がいなくなったのは寂しいが……お前が無事でよかった。",
          "character": "yusuke_after_serious.png",
          "next": "n9"
        },
        "n9": {
          "speaker": "{player}",
          "text": "……ありがとうございます。",
          "next": "n10"
        },
        "n10": {
          "speaker": "ユウスケ",
          "text": "そんな顔をするな。ほら、何か飲むか。",
          "character": "yusuke_after_smile.png",
          "next": "n11"
        },
        "n11": {
          "speaker": "",
          "text": "その後、ふだん通りの話をしながら、少しのんびり過ごした。",
          "next": "rumor_q",
          "elapsedMinutes": 50
        },
        "n12": {
          "speaker": "",
          "text": "少し気になったが、それ以上は聞かず、ユウスケさんの家を後にした。",
          "character": null,
          "background": "street.png",
          "end": true,
          "location": "商店街"
        },
        "rumor_q": {
          "speaker": "{player}",
          "text": "そういえば、お店で言っていた不審者は最近も出るんですか？",
          "next": "rumor_a"
        },
        "rumor_a": {
          "speaker": "ユウスケ",
          "text": "いや、最近はそういう話を聞かなくなったな。",
          "character": "yusuke_after_serious.png",
          "next": "n12"
        }
      },
      "trigger": "other",
      "gapDays": 2,
      "startHour": 13,
      "durationMinutes": 60,
      "chatHour": 11,
      "chatMinute": 6
    },
    "route_07": {
      "start": "n0",
      "nodes": {
        "n0": {
          "speaker": "",
          "text": "夕方、教えてもらった駄菓子屋の前へ向かった。ユウスケさんの首には、見覚えのある黒いマフラーが巻かれていた。",
          "character": "yusuke_normal.png",
          "background": "dagashiya_exterior_evening.png",
          "location": "駄菓子屋",
          "next": "scarf_q"
        },
        "n1": {
          "speaker": "ユウスケ",
          "text": "この店、昔よく来たんだ。",
          "next": "n2"
        },
        "n2": {
          "speaker": "ユウスケ",
          "text": "久しぶりに寄っていかないか？",
          "next": "n3"
        },
        "n3": {
          "speaker": "",
          "text": "店の中には色とりどりの駄菓子が並んでいる。",
          "background": "dagashiya_evening.png",
          "next": "n4"
        },
        "n4": {
          "speaker": "ユウスケ",
          "text": "こういうの、今でもあるんだな。何か食べるか？",
          "choices": [
            {
              "text": "ラムネがいいです。",
              "next": "n5a",
              "affection": 1
            },
            {
              "text": "チョコのお菓子がいいです。",
              "next": "n5b",
              "affection": 1
            },
            {
              "text": "ユウスケさんのおすすめで。",
              "next": "n5c",
              "affection": 1
            }
          ]
        },
        "n5a": {
          "speaker": "ユウスケ",
          "text": "ああ。昔よく買ったな。",
          "character": "yusuke_smile.png",
          "next": "n6"
        },
        "n5b": {
          "speaker": "ユウスケ",
          "text": "いいな。俺も一つ買うか。",
          "character": "yusuke_smile.png",
          "next": "n6"
        },
        "n5c": {
          "speaker": "ユウスケ",
          "text": "じゃあ、これにするか。",
          "character": "yusuke_smile.png",
          "next": "n6"
        },
        "n6": {
          "speaker": "",
          "text": "駄菓子を買い、二人で公園に向かった。",
          "character": "yusuke_normal.png",
          "background": "park_evening.png",
          "location": "公園",
          "next": "n7",
          "elapsedMinutes": 20
        },
        "n7": {
          "speaker": "",
          "text": "ベンチに座り、買った駄菓子を一つずつ開けた。",
          "next": "n8"
        },
        "n8": {
          "speaker": "ユウスケ",
          "text": "……こういう時間、ずいぶん久しぶりだ。",
          "next": "n9"
        },
        "n9": {
          "speaker": "ユウスケ",
          "text": "店を始めてからは、仕事のことばかり考えていたからな。",
          "next": "n10"
        },
        "n10": {
          "speaker": "ユウスケ",
          "text": "うまくいくのは嬉しい。それでも、いつの間にかこういう何でもない時間を忘れていた。",
          "next": "n11"
        },
        "n11": {
          "speaker": "ユウスケ",
          "text": "お前といると、何でもないことが妙に楽しいんだ。",
          "character": "yusuke_smile.png",
          "next": "n12"
        },
        "n12": {
          "speaker": "ユウスケ",
          "text": "楽しそうに食事をしたり、ただ座って話したり……。",
          "next": "n13"
        },
        "n13": {
          "speaker": "ユウスケ",
          "text": "……ずっとこんな時間が続けばいいと思っている。",
          "character": "yusuke_serious.png",
          "next": "n14"
        },
        "n14": {
          "speaker": "",
          "text": "ユウスケさんはこちらを向いた。",
          "character": null,
          "background": "yusuke_confession_scarf.png",
          "next": "n15"
        },
        "n15": {
          "speaker": "ユウスケ",
          "text": "お前が好きだ。これからも、一緒にいてくれないか。",
          "choices": [
            {
              "text": "{pronoun}も好きです。",
              "next": "good_a",
              "affection": 3
            },
            {
              "text": "ごめんなさい。友達でいたいです。",
              "next": "normal_a",
              "affection": 0
            }
          ]
        },
        "good_a": {
          "speaker": "ユウスケ",
          "text": "……そうか。ありがとう。",
          "background": "yusuke_confession_scarf.png",
          "next": "good_b"
        },
        "good_b": {
          "speaker": "",
          "text": "ユウスケさんは、どこか安心したように微笑んだ。",
          "next": "good_end",
          "background": "yusuke_good_scarf.png"
        },
        "good_end": {
          "speaker": "ユウスケ",
          "text": "これからも、よろしくな。",
          "end": true,
          "endingEvent": "good"
        },
        "normal_a": {
          "speaker": "ユウスケ",
          "text": "……そうか。",
          "background": "yusuke_rejected_scarf.png",
          "next": "normal_b"
        },
        "normal_b": {
          "speaker": "ユウスケ",
          "text": "無理にとは言わない。話を聞いてくれてありがとう。",
          "next": "normal_end"
        },
        "normal_end": {
          "speaker": "ユウスケ",
          "text": "これからも、気軽に店に来てくれ。",
          "end": true,
          "endingEvent": "normal"
        },
        "scarf_q": {
          "speaker": "{player}",
          "text": "そのマフラー……もしかして、茂ですか？",
          "next": "scarf_a"
        },
        "scarf_a": {
          "speaker": "ユウスケ",
          "text": "ああ。あのとき拾っておいた茂で作ったんだ。今度は正真正銘のマフラーだな。",
          "next": "n1"
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 16,
      "durationMinutes": 65,
      "chatHour": 14,
      "chatMinute": 25
    }
  },
  "detective": {
    "first_meeting": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "黒岩とファミレスで初対面する。",
          "next": "n1"
        },
        "n1": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "二人で食事をしながら町や日常について話す。",
          "next": "n2"
        },
        "n2": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "また会いたいと思い、帰宅する。",
          "end": true
        }
      },
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0
      }
    },
    "kozin_meeting": {
      "start": "n0",
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0,
        "dayOffset": 11
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0,
        "dayOffset": 11
      },
      "nodes": {
        "n0": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "コンビニで奇妙なバッジを拾った。龍の紋章だ。",
          "next": "n1",
          "dayOffset": 0
        },
        "n1": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "落とし主が現れるまで届けておこう。",
          "next": "n2",
          "dayOffset": 0
        },
        "n2": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "丘で長い黒い毛を見つける。",
          "next": "n3",
          "dayOffset": 2
        },
        "n3": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "この長さ……未知の生物かもしれないぞ。",
          "next": "n4",
          "dayOffset": 2
        },
        "n4": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "別の日、クラゲの看板を指さした。",
          "next": "n5",
          "dayOffset": 3
        },
        "n5": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "見ろ助手君、あんな看板前はなかったんだぞ。",
          "next": "n6",
          "dayOffset": 3
        },
        "n6": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "彼女は場所と日付を手帳に記録する。",
          "next": "n7",
          "dayOffset": 3
        },
        "n7": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "私はミサキという。まあ、黒岩で構わないがね。",
          "next": "n8",
          "dayOffset": 3
        },
        "n8": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "ある夕方、住宅街で不審な一団を見つけた。",
          "next": "n9",
          "dayOffset": 10
        },
        "n9": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "あの家、住人は留守のはずだ。",
          "next": "n10",
          "dayOffset": 10
        },
        "n10": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "彼女は離れた場所から記録を取る。",
          "next": "n11",
          "dayOffset": 10
        },
        "n11": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "思わず声をかけると、一人がこちらを振り向いた。",
          "next": "n12",
          "dayOffset": 10
        },
        "n12": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "助手君、警察に！",
          "next": "n13",
          "dayOffset": 10
        },
        "n13": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "通報すると、やがてサイレンが聞こえた。一団は逃げ出した。",
          "next": "n14",
          "dayOffset": 10
        },
        "n14": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "後日、逃げた者たちの一部が近くで倒れていたと報じられた。",
          "next": "n15",
          "dayOffset": 11
        },
        "n15": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "黒岩の記録は逮捕に役立った。教団の一部幹部が関与していたという。",
          "next": "n16",
          "dayOffset": 11
        },
        "n16": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "警察から防犯活動の感謝状を受け取った。",
          "next": "n17",
          "dayOffset": 11
        },
        "n17": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "助手君、探偵としての功績についてはどこに書かれているのかね。",
          "next": "n18",
          "dayOffset": 11
        },
        "n18": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "書いてないね、と答える。",
          "next": "n19",
          "dayOffset": 11
        },
        "n19": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "黒岩",
          "text": "おかしいな。",
          "next": "n20",
          "dayOffset": 11
        },
        "n20": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "感謝状を大切そうに抱えていた。",
          "end": true,
          "dayOffset": 11
        }
      }
    },
    "route_01": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "海岸",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "黒岩が砂浜の魔法陣を詳しく記録し、飛躍した推理を披露する。",
          "choices": [
            {
              "text": "話を続ける",
              "next": "continue_end"
            },
            {
              "text": "探偵ごっこなんて馬鹿らしい",
              "next": "bad_end"
            }
          ]
        },
        "continue_end": {
          "location": "海岸",
          "text": "そのまま話を続けた。",
          "end": true
        },
        "bad_end": {
          "location": "海岸",
          "text": "相手は傷つき、関係は途絶えた。",
          "end": true,
          "endingEvent": "bad"
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_02": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ゲームセンター",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "黒岩はクレーンゲームの仕組みを調査すると称し、可愛い景品を欲しがる。",
          "next": "n1"
        },
        "n1": {
          "location": "ゲームセンター",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "主人公が景品を取って渡す。",
          "end": true
        }
      },
      "trigger": "player",
      "gapDays": 4,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_03": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "住宅街・公園",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "町を巡って猫を発見する。黒岩は素直に喜ぶ。",
          "next": "n1"
        },
        "n1": {
          "location": "住宅街・公園",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "以前、落とし物のぬいぐるみを持ち主に返したことや、コンビニの近くで奇妙なバッジを拾ったことも話す。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 14,
      "durationMinutes": 90
    },
    "route_04": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "夜の町",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "町を巡回中、異様に長い黒い毛を発見する。",
          "next": "n1"
        },
        "n1": {
          "location": "夜の町",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "その先に黒い触手のようなものをなびかせた影がいる。",
          "next": "n2"
        },
        "n2": {
          "location": "夜の町",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "二人で追うが、レストラン前で見失う。真相は分からない。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 5,
      "startHour": 15,
      "durationMinutes": 90
    },
    "route_05": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "住宅街",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "窃盗団を目撃し、黒岩が証拠を記録する。",
          "next": "n1"
        },
        "n1": {
          "location": "住宅街",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "主人公が声をかけたことで気づかれ、主人公が警察に通報する。",
          "next": "n2"
        },
        "n2": {
          "location": "住宅街",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "警察が来る前に窃盗団の一人が逃げていく。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 16,
      "durationMinutes": 90
    },
    "route_06": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "町",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "事件解決後、黒岩は防犯活動への貢献として警察から感謝状を受け取る。",
          "end": true
        }
      },
      "trigger": "auto",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_07": {
      "start": "n0",
      "trigger": "other",
      "nodes": {
        "n0": {
          "location": "公園",
          "speaker": "黒岩",
          "background": "park.png",
          "character": null,
          "text": "君には助手でいてもらわないと困る。……恋人としても。",
          "choices": [
            {
              "text": "付き合いたい",
              "next": "end_good"
            },
            {
              "text": "友達でいたい",
              "next": "end_normal"
            }
          ]
        },
        "end_good": {
          "location": "公園",
          "speaker": "",
          "text": "二人は気持ちを確かめ合った。",
          "end": true,
          "endingEvent": "good",
          "background": "park.png"
        },
        "end_normal": {
          "location": "公園",
          "speaker": "",
          "text": "二人はこれからの関係について話した。",
          "end": true,
          "endingEvent": "normal",
          "background": "park.png"
        }
      },
      "gapDays": 5,
      "startHour": 15,
      "durationMinutes": 90
    }
  },
  "shiori": {
    "first_meeting": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "しおりとファミレスで初対面する。",
          "next": "n1"
        },
        "n1": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "二人で食事をしながら町や日常について話す。",
          "next": "n2"
        },
        "n2": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "また会いたいと思い、帰宅する。",
          "end": true
        }
      },
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0
      }
    },
    "kozin_meeting": {
      "start": "n0",
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0,
        "dayOffset": 11
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0,
        "dayOffset": 11
      },
      "nodes": {
        "n0": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "どうぞ。スリッパも用意してありますよ。",
          "next": "n1",
          "dayOffset": 0
        },
        "n1": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "洗面所には歯ブラシが二本、食器も二人分揃っている。",
          "next": "n2",
          "dayOffset": 0
        },
        "n2": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "紙が床に落ちた。婚姻届だった。",
          "next": "n3",
          "dayOffset": 0
        },
        "n3": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "見ましたか？",
          "next": "n4",
          "dayOffset": 0
        },
        "n4": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "いつの間にか隣に立っていた。笑顔で紙を受け取る。",
          "next": "n5",
          "dayOffset": 0
        },
        "n5": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "お料理が冷めてしまいますよ。",
          "next": "n6",
          "dayOffset": 0
        },
        "n6": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "部屋の一角にクラゲの祭壇がある。",
          "next": "n7",
          "dayOffset": 0
        },
        "n7": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "ポムル様です。ポムル真理教を信仰しているんですよ。",
          "next": "n8",
          "dayOffset": 0
        },
        "n8": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "すべての出会いには意味があるんです。",
          "next": "n9",
          "dayOffset": 0
        },
        "n9": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "食事の前、彼女は短い不思議な祈りを唱えた。",
          "next": "n10",
          "dayOffset": 0
        },
        "n10": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "後日、家に招かれるとクラゲの衣装を着ていた。",
          "next": "n11",
          "dayOffset": 4
        },
        "n11": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "今日は年に一度の降臨祭ですから。",
          "next": "n12",
          "dayOffset": 4
        },
        "n12": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "クラゲの形をしたオムライスが並ぶ。",
          "next": "n13",
          "dayOffset": 4
        },
        "n13": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "夜、丘へ向かう。彼女は空に向かって手を合わせた。",
          "next": "n14",
          "dayOffset": 4
        },
        "n14": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "突然、明るい火球が空を横切った。",
          "next": "n15",
          "dayOffset": 4
        },
        "n15": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "ポムル様が祝福してくださったんですね。",
          "next": "n16",
          "dayOffset": 4
        },
        "n16": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "数日後、テレビでアパート火災のニュースを見た。",
          "next": "n17",
          "dayOffset": 8
        },
        "n17": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "さらに後日、空き巣事件に教団の一部幹部が関与したと報じられた。",
          "next": "n18",
          "dayOffset": 11
        },
        "n18": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "……私、何も知りませんでした。",
          "next": "n19",
          "dayOffset": 11
        },
        "n19": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "昔から、好きになると相手に重いと言われてしまって。",
          "next": "n20",
          "dayOffset": 11
        },
        "n20": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "ここなら、愛することは悪くないと言ってもらえたんです。",
          "next": "n21",
          "dayOffset": 11
        },
        "n21": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "次に巡り合う人が運命の人だって。",
          "next": "n22",
          "dayOffset": 11
        },
        "n22": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "……私のこと、嫌いになりましたか？",
          "next": "n23",
          "dayOffset": 11
        },
        "n23": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "彼女はいつものように微笑もうとしていた。",
          "end": true,
          "dayOffset": 11
        }
      }
    },
    "route_01": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "カラオケ",
          "background": "karaoke.png",
          "character": null,
          "speaker": "",
          "text": "しおりは主人公の目を見つめながら恋愛ソングを歌う。",
          "end": true
        }
      },
      "trigger": "player",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_02": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "スーパー",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "買い物にスーパーへ出かけると、偶然しおりに会う。かごには一人暮らしとは思えない量の食材が入っている。",
          "next": "shopping_chat"
        },
        "shopping_chat": {
          "location": "スーパー",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "あら、偶然ですね。今日はたくさん作ろうと思って。",
          "end": true
        }
      },
      "trigger": "auto",
      "gapDays": 4,
      "startHour": 11,
      "durationMinutes": 90
    },
    "route_03": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "しおりの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "触手を模した飾りがひらひら揺れるエプロンで出迎えられる。可愛らしいデザインだと思った。",
          "next": "n1"
        },
        "n1": {
          "location": "しおりの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "部屋にはクラゲのようなぬいぐるみを祀った祭壇がある。食卓には同じ姿を模したオムライス。ペアの生活用品が並び、記入済みの婚姻届も見つける。",
          "next": "n2"
        },
        "n2": {
          "location": "しおりの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "しおりはポムル真理教を信仰し、次に出会う人が運命の人と教えられたと語る。",
          "next": "n3"
        },
        "n3": {
          "location": "丘の展望台",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "食事後、丘の上で祈りを捧げると火球が空を横切る。",
          "next": "n4"
        },
        "n4": {
          "location": "丘の展望台",
          "background": null,
          "character": null,
          "speaker": "しおり",
          "text": "ポムル様の祝福です。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 12,
      "durationMinutes": 90
    },
    "route_04": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "大量の手作り弁当を一緒に食べる。",
          "next": "n1"
        },
        "n1": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "転んだ子供をしおりがハンカチで優しく手当てする。",
          "next": "n2"
        },
        "n2": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "なんて優しい人なんだ……ポムル様のハンカチでなければ100点だった。",
          "next": "n3"
        },
        "n3": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "UMAについて、ポムル様が見守ってくださっていると話す。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 5,
      "startHour": 12,
      "durationMinutes": 90
    },
    "route_05": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "窃盗団逮捕後、ポムル真理教の一部幹部が信者の個人情報を流していたことが報道される。",
          "next": "n1"
        },
        "n1": {
          "location": "自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "知らなかったしおりは不安になる。",
          "end": true
        }
      },
      "trigger": "auto",
      "gapDays": 4,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_06": {
      "start": "n0",
      "trigger": "other",
      "nodes": {
        "n0": {
          "location": "公園",
          "speaker": "しおり",
          "background": "park.png",
          "character": null,
          "text": "あなたは運命の人だと思っていました。",
          "next": "n1"
        },
        "n1": {
          "location": "公園",
          "speaker": "しおり",
          "background": "park.png",
          "character": null,
          "text": "あなたのことが好きです。ずっと一緒にいてくれますか？",
          "choices": [
            {
              "text": "信仰から離れて、二人で付き合おう",
              "next": "end_good"
            },
            {
              "text": "信仰も一緒に大切にしたい",
              "next": "end_normal"
            },
            {
              "text": "告白を断る",
              "next": "end_bad"
            }
          ]
        },
        "end_good": {
          "location": "公園",
          "speaker": "",
          "text": "二人は気持ちを確かめ合った。",
          "end": true,
          "endingEvent": "good",
          "background": "park.png"
        },
        "end_normal": {
          "location": "公園",
          "speaker": "",
          "text": "二人はこれからの関係について話した。",
          "end": true,
          "endingEvent": "normal",
          "background": "park.png"
        },
        "end_bad": {
          "location": "公園",
          "speaker": "",
          "text": "二人の関係は変わってしまった。",
          "end": true,
          "endingEvent": "bad",
          "background": "park.png"
        }
      },
      "gapDays": 3,
      "startHour": 15,
      "durationMinutes": 90
    }
  },
  "moka": {
    "first_meeting": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "モカとファミレスで初対面する。",
          "next": "n1"
        },
        "n1": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "二人で食事をしながら町や日常について話す。",
          "next": "n2"
        },
        "n2": {
          "location": "ファミレス",
          "background": "cafe.png",
          "character": null,
          "speaker": "",
          "text": "また会いたいと思い、帰宅する。",
          "end": true
        }
      },
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0
      }
    },
    "kozin_meeting": {
      "start": "n0",
      "startTime": {
        "day": 4,
        "hour": 13,
        "minute": 0
      },
      "endTime": {
        "day": 4,
        "hour": 15,
        "minute": 0,
        "dayOffset": 10
      },
      "returnTime": {
        "day": 4,
        "hour": 17,
        "minute": 0,
        "dayOffset": 10
      },
      "nodes": {
        "n0": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "忘れ物を取りに戻ると、部屋から声がした。",
          "next": "n1",
          "dayOffset": 0
        },
        "n1": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "笑顔満開！ ニコピンク！",
          "next": "n2",
          "dayOffset": 0
        },
        "n2": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "ピンクの全身衣装でポーズを取っていた。",
          "next": "n3",
          "dayOffset": 0
        },
        "n3": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "うわっ！ なんで戻ってきてんの！？",
          "next": "n4",
          "dayOffset": 0
        },
        "n4": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "美容の専門学校行ってるんだけどさ、バイトでヒーローショーやってんの。",
          "choices": [
            {
              "text": "話を続ける",
              "next": "n5"
            },
            {
              "text": "そんな仕事、馬鹿みたい",
              "next": "bad_end"
            }
          ],
          "dayOffset": 0
        },
        "n5": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "数日後、グリーン役が負傷したと連絡があった。",
          "next": "n6",
          "dayOffset": 2
        },
        "n6": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "お願い！ 一回だけ代わりに出てくんない？",
          "next": "n7",
          "dayOffset": 2
        },
        "n7": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "練習場でポーズと演技を教わる。",
          "next": "n8",
          "dayOffset": 2
        },
        "n8": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "笑顔戦隊ニコレンジャー！ そこ、もっと元気よく！",
          "next": "n9",
          "dayOffset": 2
        },
        "n9": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "本番、子供たちの歓声が響く。",
          "next": "n10",
          "dayOffset": 2
        },
        "n10": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "ショーを終え、二人で缶ジュースを飲んだ。",
          "next": "n11",
          "dayOffset": 2
        },
        "n11": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "最初はお金のためだったんだけどね。あの顔見るとさ、悪くないなって。",
          "next": "n12",
          "dayOffset": 2
        },
        "n12": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "別の日、話題の店へ行った。",
          "next": "n13",
          "dayOffset": 7
        },
        "n13": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "ここの数量限定のイカスミパスタ、マジで話題になってるんだよね！",
          "next": "n14",
          "dayOffset": 7
        },
        "n14": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "彼女はおいしそうに食べていた。",
          "next": "n15",
          "dayOffset": 7
        },
        "n15": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "ある夕方、遠くからサイレンが聞こえた。",
          "next": "n16",
          "dayOffset": 10
        },
        "n16": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "走ってきた一団がこちらへ向かってくる。",
          "next": "n17",
          "dayOffset": 10
        },
        "n17": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "ちょっと、危ないって！",
          "next": "n18",
          "dayOffset": 10
        },
        "n18": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "揉み合いになり、モカが数人を退けた。最後の一人が迫る。",
          "next": "n19",
          "dayOffset": 10
        },
        "n19": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "ニコニコサンドイッチ！",
          "next": "n20",
          "dayOffset": 10
        },
        "n20": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "練習で覚えた動きが反射的に出た。",
          "next": "n21",
          "dayOffset": 10
        },
        "n21": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "騒ぎが収まり、二人は息をついた。",
          "next": "n22",
          "dayOffset": 10
        },
        "n22": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "さすがニコグリーンじゃん！",
          "next": "n23",
          "dayOffset": 10
        },
        "n23": {
          "location": "個別イベント",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "思わず笑ってしまった。",
          "end": true,
          "dayOffset": 10
        },
        "continue_end": {
          "location": "街",
          "text": "そのまま話を続けた。",
          "end": true
        },
        "bad_end": {
          "location": "街",
          "speaker": "モカ",
          "text": "そんなこと言う人だと思わなかった。……もう帰って。",
          "end": true,
          "endingEvent": "bad"
        }
      }
    },
    "route_01": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "カラオケ",
          "background": "karaoke.png",
          "character": null,
          "speaker": "",
          "text": "モカが戦隊モノの歌を振り付きで歌い、自然と口ずさむほど覚えていることに驚く。",
          "next": "song_memory"
        },
        "song_memory": {
          "location": "カラオケ",
          "background": "karaoke.png",
          "character": null,
          "speaker": "モカ",
          "text": "あー、これ？ 何回も聞いてたら勝手に覚えちゃってさ。最初は何とも思ってなかったんだけど、結構いい曲じゃん？",
          "end": true
        }
      },
      "trigger": "player",
      "gapDays": 3,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_02": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "モカの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "モカの部屋に遊びに行き、しばらくおしゃべりをした。帰宅途中、スマートフォンを部屋に置き忘れたことに気づく。",
          "next": "forgot_return"
        },
        "n1": {
          "location": "モカの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "鏡の前でピンクの全身タイツ姿で決めポーズを練習していた。",
          "next": "n2"
        },
        "n2": {
          "location": "モカの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "モカは笑顔戦隊ニコレンジャーのニコピンクを演じるアルバイトをしていると明かす。",
          "choices": [
            {
              "text": "話を続ける",
              "next": "continue_end"
            },
            {
              "text": "そんな仕事、馬鹿みたい",
              "next": "bad_end"
            }
          ]
        },
        "continue_end": {
          "location": "モカの自宅",
          "text": "モカは顔を赤くしながらも、仕事そのものを恥じているわけではないと話す。忘れたスマートフォンを受け取り、帰る。",
          "end": true
        },
        "bad_end": {
          "location": "モカの自宅",
          "text": "そんなこと言う人だと思わなかった。……もう帰って。",
          "end": true,
          "endingEvent": "bad",
          "speaker": "モカ"
        },
        "forgot_return": {
          "location": "モカの自宅",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "家に戻ると家族が出迎え、「モカなら部屋にいるよ」と教えてくれる。お礼を言い、部屋の前へ向かう。",
          "next": "n1"
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 14,
      "durationMinutes": 90
    },
    "route_03": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "夜の浜辺",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "なかなか眠れず夜の浜辺を散歩していると、ニコピンク姿で砂浜を走るモカに出くわす。",
          "next": "n1"
        },
        "n1": {
          "location": "夜の浜辺",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "衣装着て動くのって結構大変なんだよね。だから人がいないところで練習してるんだ。",
          "next": "practice_reason"
        },
        "practice_reason": {
          "location": "夜の浜辺",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "最初はお金のために始めたバイトなんだけどさ。子供たちが楽しみにしてるんだから、テキトーにはできないじゃん？",
          "end": true
        }
      },
      "trigger": "auto",
      "gapDays": 3,
      "startHour": 19,
      "durationMinutes": 90
    },
    "route_04": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "ニコグリーン役に欠員が出たため、モカに頼まれ主人公が代役を引き受ける。",
          "next": "n1"
        },
        "n1": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "練習を始めるが、二人で敵役を挟む必殺技「ニコニコサンドイッチ」がなかなか合わない。",
          "next": "train1"
        },
        "train1": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "モカ",
          "text": "合図はウチが出すから、相手の反対側に回って！ タイミングがずれたらもう一回ね。",
          "next": "train2"
        },
        "train2": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "speaker": "",
          "text": "何度も動きを合わせ、最初は笑っていた主人公も次第に真剣になる。ようやく息が合った。",
          "next": "show_day"
        },
        "show_day": {
          "location": "ショッピングモール",
          "background": "mall.png",
          "character": null,
          "speaker": "",
          "text": "本番の日、ショッピングモールのショーで子供たちから声援が飛ぶ。二人は合図を交わし、練習した必殺技を決める。",
          "next": "show_after"
        },
        "show_after": {
          "location": "ショッピングモール",
          "background": "mall.png",
          "character": null,
          "speaker": "モカ",
          "text": "やったじゃん、ニコグリーン！ ……あの子たち、すっごい笑顔だったね。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 5,
      "startHour": 13,
      "durationMinutes": 90
    },
    "route_05": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "イタリアンレストラン",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "バイト代で海沿いの有名なイタリアンレストランへ行き、数量限定のイカスミパスタを食べる。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 4,
      "startHour": 12,
      "durationMinutes": 90
    },
    "route_06": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "丘の展望台",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "手すりにはところどころ錆が浮いている。",
          "next": "n1"
        },
        "n1": {
          "location": "丘の展望台",
          "background": null,
          "character": null,
          "speaker": "モカ",
          "text": "昔はこんな田舎嫌だって思ってたんだけどね。今は結構愛着あるんだよね。",
          "next": "n2"
        },
        "n2": {
          "location": "丘の展望台",
          "background": null,
          "character": null,
          "speaker": "",
          "text": "UMAが怪獣ならウチらでやっつけようと冗談を言う。",
          "end": true
        }
      },
      "trigger": "other",
      "gapDays": 3,
      "startHour": 15,
      "durationMinutes": 90
    },
    "route_07": {
      "start": "n0",
      "nodes": {
        "n0": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "",
          "text": "モカと町を歩いていると、路地から飛び出してきた男が通行人にぶつかる。男は慌てた様子で、止めようとした人ともみ合いになる。",
          "next": "danger"
        },
        "n1": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "",
          "text": "主人公は練習を思い出し、モカの合図に合わせる。二人のニコニコサンドイッチが決まり、犯人は動きを止められる。",
          "next": "police"
        },
        "danger": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "",
          "text": "モカは転びそうになった通行人を支える。男は逃げようとして二人の方へ向かってくる。",
          "next": "callback"
        },
        "callback": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "モカ",
          "text": "ニコグリーン！ ……覚えてるよね、あれ！",
          "next": "n1"
        },
        "police": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "",
          "text": "駆けつけた警察が男を確保する。後から窃盗団の逃走犯だったと知る。通行人にけがはなかった。",
          "next": "hero_after"
        },
        "hero_after": {
          "location": "道路",
          "background": "coastal_road.png",
          "character": null,
          "speaker": "モカ",
          "text": "……本当にやることになるとは思わなかったね。一緒にいてくれてよかった。",
          "end": true
        }
      },
      "trigger": "auto",
      "gapDays": 5,
      "startHour": 17,
      "durationMinutes": 90
    },
    "route_08": {
      "start": "n0",
      "trigger": "other",
      "nodes": {
        "n0": {
          "location": "公園",
          "speaker": "モカ",
          "background": "park.png",
          "character": null,
          "text": "ねえ、ニコグリーン。これからもウチの相棒でいてくんない？",
          "next": "hero_question"
        },
        "n1": {
          "location": "公園",
          "speaker": "モカ",
          "background": "park.png",
          "character": null,
          "text": "違うって！ 恋人として！",
          "next": "n2"
        },
        "n2": {
          "location": "公園",
          "speaker": "モカ",
          "background": "park.png",
          "character": null,
          "text": "……ウチ、あなたのことマジで好きなんだよね。",
          "choices": [
            {
              "text": "付き合いたい",
              "next": "end_good"
            },
            {
              "text": "友達でいたい",
              "next": "end_normal"
            }
          ]
        },
        "end_good": {
          "location": "公園",
          "speaker": "",
          "text": "二人は気持ちを確かめ合った。",
          "end": true,
          "endingEvent": "good",
          "background": "park.png"
        },
        "end_normal": {
          "location": "公園",
          "speaker": "",
          "text": "二人はこれからの関係について話した。",
          "end": true,
          "endingEvent": "normal",
          "background": "park.png"
        },
        "hero_question": {
          "location": "公園",
          "background": "park.png",
          "character": null,
          "text": "ヒーローショーのこと？",
          "speaker": "player",
          "next": "n1"
        }
      },
      "gapDays": 4,
      "startHour": 15,
      "durationMinutes": 90
    }
  }
};
[endscript]
[return]
