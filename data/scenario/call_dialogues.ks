[iscript]
TYRANO.kag.stat.f.call_dialogues = {
  "felt": {
    "first_call": {
      "start": "hello",
      "duration": 5076,
      "nodes": {
        "hello": {
          "text": "もしもし。聞こえていますか？",
          "choices": [
            {
              "text": "はい、聞こえています。",
              "next": "mid",
              "affection": 1
            },
            {
              "text": "少し緊張しますね。",
              "next": "nervous",
              "affection": 1
            },
            {
              "text": "フェルトさんの声、聞こえていますよ。",
              "next": "mid"
            }
          ]
        },
        "mid": {
          "text": "ご連絡いただいて嬉しかったです。この町での暮らしはいかがですか？",
          "choices": [
            {
              "text": "まだ町のことをよく知らなくて。",
              "next": "town",
              "affection": 1
            },
            {
              "text": "少しずつ慣れてきました。",
              "next": "town2",
              "affection": 1
            },
            {
              "text": "海の近くを散歩しました。",
              "next": "town_sea"
            }
          ]
        },
        "bye": {
          "text": "ええ、ぜひ。またご連絡ください。今日はありがとうございました。",
          "end": true
        },
        "nervous": {
          "text": "私もです。文字で話すのとは少し違いますね。",
          "choices": [
            {
              "text": "ゆっくりお話ししましょう。",
              "next": "mid"
            }
          ]
        },
        "town": {
          "text": "最初はそうですよね。困ったことがあれば、私でよければ聞いてください。",
          "choices": [
            {
              "text": "ありがとうございます。",
              "next": "daily"
            }
          ]
        },
        "town2": {
          "text": "それは良かった。夕方の海は綺麗なので、機会があればぜひ。",
          "choices": [
            {
              "text": "今度見に行ってみます。",
              "next": "daily"
            }
          ]
        },
        "daily": {
          "text": "ところで、一人で過ごす時間と、誰かと過ごす時間では、どちらがお好きですか？",
          "choices": [
            {
              "text": "一人で過ごす時間が好きです。",
              "next": "home"
            },
            {
              "text": "誰かと過ごす方が好きです。",
              "next": "out"
            },
            {
              "text": "どちらも大切にしたいです。",
              "next": "mood"
            }
          ]
        },
        "home": {
          "text": "一人の時間も落ち着きますよね。私は家族と過ごす時間も大切にしています。",
          "choices": [
            {
              "text": "ご家族との時間も大事なんですね。",
              "next": "family"
            }
          ]
        },
        "out": {
          "text": "気の合う人と過ごす時間は良いものですね。私も家族といる時間が好きです。",
          "choices": [
            {
              "text": "ご家族と仲がいいんですね。",
              "next": "family"
            }
          ]
        },
        "mood": {
          "text": "ええ、どちらも大切ですね。私は家族と予定を相談したり、静かに過ごしたりしています。",
          "choices": [
            {
              "text": "どんなことを相談するんですか？",
              "next": "family"
            }
          ]
        },
        "family": {
          "text": "家族といっても、休日の過ごし方はそれぞれでして。妹は外で遊ぶのが好きで、父と母は家で過ごしたがることが多いんです。",
          "choices": [
            {
              "text": "妹さんは元気なんですね。",
              "next": "sister"
            },
            {
              "text": "家族それぞれ違うんですね。",
              "next": "parents"
            },
            {
              "text": "皆さんで出かけることもあるんですか？",
              "next": "family_outing"
            }
          ]
        },
        "sister": {
          "text": "ええ。外で遊ぶのが好きなんです。ただ、あまり遠くへ行くと疲れてしまうので、近所が多いですね。",
          "choices": [
            {
              "text": "いいですね。",
              "next": "values"
            }
          ]
        },
        "parents": {
          "text": "皆の希望を叶えるのはなかなか難しいものです。でも、相談する時間も好きなんですよ。",
          "choices": [
            {
              "text": "楽しそうですね。",
              "next": "values"
            }
          ]
        },
        "endtalk": {
          "text": "今日はそろそろ失礼しましょうか。",
          "choices": [
            {
              "text": "お話しできて楽しかったです。",
              "next": "bye_fun"
            },
            {
              "text": "またお話ししましょう。",
              "next": "bye"
            },
            {
              "text": "ありがとうございました。",
              "next": "bye_thanks"
            }
          ]
        },
        "town_sea": {
          "text": "海沿いを歩かれたんですね。夕暮れ時も綺麗ですよ。",
          "choices": [
            {
              "text": "今度は夕方に行ってみます。",
              "next": "daily"
            }
          ]
        },
        "family_outing": {
          "text": "ええ、たまにありますよ。ただ、父も母も家で過ごす方が好きなので、妹と二人で出かけることの方が多いですね。",
          "choices": [
            {
              "text": "そうなんですね。",
              "next": "values"
            }
          ]
        },
        "values": {
          "text": "私にとっては、何気ない時間を大切にできることが一番なんです。{player}さんは、どんな時に落ち着きますか？",
          "choices": [
            {
              "text": "好きなことをしている時です。",
              "next": "values_hobby"
            },
            {
              "text": "誰かとゆっくり話している時です。",
              "next": "values_talk"
            },
            {
              "text": "何もせずにぼんやりしている時です。",
              "next": "values_quiet"
            }
          ]
        },
        "values_hobby": {
          "text": "いいですね。自分が好きなことに時間を使えるのは素敵なことだと思います。",
          "choices": [
            {
              "text": "そう思います。",
              "next": "closing_bridge"
            }
          ]
        },
        "values_talk": {
          "text": "そうなんですね。私も、こうしてゆっくり話せるのは嬉しいです。",
          "choices": [
            {
              "text": "ゆっくりお話しできてよかったです。",
              "next": "closing_bridge"
            }
          ]
        },
        "values_quiet": {
          "text": "分かります。何もしない時間も、意外と大切なものですよね。",
          "choices": [
            {
              "text": "ええ、そうですね。",
              "next": "closing_bridge"
            }
          ]
        },
        "closing_bridge": {
          "text": "いろいろお話しできて良かったです。時計を見るまで、時間を忘れていました。",
          "choices": [
            {
              "text": "もうこんな時間なんですね。",
              "next": "endtalk"
            }
          ]
        },
        "bye_fun": {
          "text": "私も楽しかったです。今日はありがとうございました。",
          "end": true
        },
        "bye_thanks": {
          "text": "こちらこそ、ありがとうございました。それでは失礼しますね。",
          "end": true
        }
      }
    },
    "kozin_call": {
      "start": "hello",
      "duration": 300,
      "nodes": {
        "hello": {
          "text": "家族にあなたの話をしました。",
          "choices": [
            {
              "text": "どんな反応でしたか？",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "妹が特に興味を持っていまして。",
          "choices": [
            {
              "text": "会うのが楽しみです",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "では、家でお待ちしています。",
          "end": true
        }
      }
    }
  },
  "zex": {
    "first_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "聞こえるか、我が声が。",
          "choices": [
            {
              "text": "聞こえます",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "よし。通信に異常はないようだ。",
          "choices": [
            {
              "text": "夜遅くまで起きているんですか？",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "母に早く寝なさいと言われた。……魔力回復の時間だ。",
          "end": true
        }
      }
    },
    "kozin_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "組織の紋章を考えたぞ。",
          "choices": [
            {
              "text": "見てみたい",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "手作りだが、なかなかの出来だ。",
          "choices": [
            {
              "text": "楽しみにしてる",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "次に会うときに渡そう。",
          "end": true
        }
      }
    }
  },
  "yusuke": {
    "first_call": {
      "start": "hello",
      "duration": 1800,
      "nodes": {
        "hello": {
          "text": "もしもし、聞こえてるか？",
          "choices": [
            {
              "text": "はい、聞こえてます。",
              "next": "mid",
              "affection": 1
            },
            {
              "text": "聞こえてます。今はお時間大丈夫ですか？",
              "next": "mid_busy",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "ああ、よかった。",
          "choices": [
            {
              "text": "今日は何をしていたんですか？",
              "next": "busy",
              "affection": 1
            },
            {
              "text": "遠くへ出かけることはありますか？",
              "next": "town",
              "affection": 1
            },
            {
              "text": "電話だと少し緊張しますね。",
              "next": "relax",
              "affection": 1
            }
          ]
        },
        "busy": {
          "text": "仕事をしていた。今は家でのんびりしてる。",
          "choices": [
            {
              "text": "お疲れさまです。",
              "next": "topic",
              "affection": 0
            }
          ]
        },
        "town": {
          "text": "あまり遠出はしないな。近場を歩くくらいだ。",
          "choices": [
            {
              "text": "そうなんですね。",
              "next": "topic",
              "affection": 0
            }
          ]
        },
        "relax": {
          "text": "そうか。そんなに気を遣わなくていいぞ。",
          "choices": [
            {
              "text": "ありがとうございます。",
              "next": "topic",
              "affection": 0
            }
          ]
        },
        "topic": {
          "text": "お前は普段、休みの日をどう過ごしてるんだ？",
          "choices": [
            {
              "text": "散歩したりしています。",
              "next": "walk",
              "affection": 1
            },
            {
              "text": "出かけて知らない場所を見て回っています。",
              "next": "explore",
              "affection": 1
            },
            {
              "text": "家でのんびり過ごすことが多いです。",
              "next": "home",
              "affection": 1
            }
          ]
        },
        "walk": {
          "text": "ああ、散歩はいいな。気分転換にもなる。",
          "choices": [
            {
              "text": "そうですね。",
              "next": "question",
              "affection": 0
            }
          ]
        },
        "explore": {
          "text": "そうか。歩いてみると意外な場所が見つかるものだ。",
          "choices": [
            {
              "text": "色々見つかると楽しいです。",
              "next": "question",
              "affection": 0
            }
          ]
        },
        "home": {
          "text": "そういう時間も大事だな。",
          "choices": [
            {
              "text": "はい、落ち着くので。",
              "next": "question",
              "affection": 0
            }
          ]
        },
        "question": {
          "text": "この辺りで外食することはあるか？",
          "choices": [
            {
              "text": "自炊することが多いです。",
              "next": "cook",
              "affection": 1
            },
            {
              "text": "外食することも多いです。",
              "next": "eat",
              "affection": 1
            },
            {
              "text": "家で料理もします。ユウスケさんは？",
              "next": "him",
              "affection": 1
            }
          ]
        },
        "cook": {
          "text": "そうか。自分で作ると好きなものが食べられるからな。",
          "choices": [
            {
              "text": "そうですね。",
              "next": "closing",
              "affection": 0
            }
          ]
        },
        "eat": {
          "text": "そうか。この辺りにもいい店があるぞ。",
          "choices": [
            {
              "text": "今度探してみます。",
              "next": "closing",
              "affection": 0
            }
          ]
        },
        "him": {
          "text": "ああ、俺もよく作る。",
          "choices": [
            {
              "text": "そうなんですね。",
              "next": "closing",
              "affection": 0
            }
          ]
        },
        "closing": {
          "text": "そろそろ切るか。今日は話せてよかった。",
          "choices": [
            {
              "text": "こちらこそ、ありがとうございました。",
              "next": "bye",
              "affection": 1
            },
            {
              "text": "またお話ししましょう。",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "ああ。それじゃあな。",
          "end": true
        },
        "mid_busy": {
          "text": "ああ、大丈夫だ。ゆっくり話そう。",
          "choices": [
            {
              "text": "今日は何をしていたんですか？",
              "next": "busy",
              "affection": 1
            },
            {
              "text": "遠くへ出かけることはありますか？",
              "next": "town",
              "affection": 1
            },
            {
              "text": "電話だと少し緊張しますね。",
              "next": "relax",
              "affection": 1
            }
          ]
        }
      },
      "resumeIntros": [
        "もしもし、聞こえるか？",
        "もう一度つながったな。聞こえてるか？"
      ],
      "interruptionReactions": [
        {
          "message": "途中で通話が終わったな。時間があればまた話そう。",
          "affection": 0
        }
      ]
    },
    "kozin_call": {
      "start": "hello",
      "duration": 900,
      "nodes": {
        "hello": {
          "text": "もしもし。どうした？",
          "choices": [
            {
              "text": "昨日のことが心配で……。",
              "next": "worry",
              "affection": 0
            },
            {
              "text": "体の調子はどうですか？",
              "next": "health",
              "affection": 0
            }
          ]
        },
        "worry": {
          "text": "ああ、もう大丈夫だ。お前はどうだ？ どこか痛むところはないか？",
          "choices": [
            {
              "text": "私は大丈夫です。",
              "next": "fine",
              "affection": 0
            }
          ]
        },
        "health": {
          "text": "もう大丈夫だ。お前の方はどうだ？",
          "choices": [
            {
              "text": "私は大丈夫です。",
              "next": "fine",
              "affection": 0
            }
          ]
        },
        "fine": {
          "text": "そうか。それならよかった。",
          "choices": [
            {
              "text": "本当に怖かったです。",
              "next": "fear",
              "affection": 0
            },
            {
              "text": "助けてくれてありがとうございました。",
              "next": "thanks",
              "affection": 0
            }
          ]
        },
        "fear": {
          "text": "俺も焦ったよ。突然お前が目の前からいなくなったからな。",
          "choices": [
            {
              "text": "茂がなかったら、どうなっていたか……。",
              "next": "shigeru",
              "affection": 0
            }
          ]
        },
        "thanks": {
          "text": "無事でよかった。あのときは俺も必死だったからな。",
          "choices": [
            {
              "text": "茂がなかったら、どうなっていたか……。",
              "next": "shigeru",
              "affection": 0
            }
          ]
        },
        "shigeru": {
          "text": "ああ。あいつには最後まで世話になったな。",
          "choices": [
            {
              "text": "大切な存在だったんですね。",
              "next": "shigeru_memory",
              "affection": 0
            },
            {
              "text": "昨日は家に帰ってから休めましたか？",
              "next": "rest",
              "affection": 0
            }
          ]
        },
        "invite": {
          "text": "そうか。明日、うちに来るか？",
          "choices": [
            {
              "text": "いいんですか？",
              "next": "address",
              "affection": 0
            }
          ]
        },
        "invite2": {
          "text": "もちろんだ。明日、うちに来るか？",
          "choices": [
            {
              "text": "いいんですか？",
              "next": "address",
              "affection": 0
            }
          ]
        },
        "address": {
          "text": "ああ。場所は後で送っておく。",
          "choices": [
            {
              "text": "ありがとうございます。",
              "next": "bye",
              "affection": 0
            }
          ]
        },
        "bye": {
          "text": "今日はゆっくり休めよ。おやすみ。",
          "end": true
        },
        "shigeru_memory": {
          "text": "ああ、ずいぶん長い付き合いだったからな。",
          "choices": [
            {
              "text": "……無理はしないでくださいね。",
              "next": "rest_reply",
              "affection": 0
            }
          ]
        },
        "rest": {
          "text": "ああ。帰って少し横になってたら、そのまま寝ていたよ。",
          "choices": [
            {
              "text": "よかった。ちゃんと休めたんですね。",
              "next": "rest_reply",
              "affection": 0
            }
          ]
        },
        "rest_reply": {
          "text": "ああ。お前も昨日は気が張ってただろう。",
          "choices": [
            {
              "text": "家に帰ってから急に疲れてしまいました。",
              "next": "tired",
              "affection": 0
            },
            {
              "text": "帰ってからも、しばらく落ち着きませんでした。",
              "next": "unsettled",
              "affection": 0
            }
          ]
        },
        "tired": {
          "text": "そうだろうな。今日は少しゆっくりできたか？",
          "choices": [
            {
              "text": "はい。今日は家で過ごしていました。",
              "next": "calm",
              "affection": 0
            }
          ]
        },
        "unsettled": {
          "text": "そうか。無理に忘れようとしなくてもいい。",
          "choices": [
            {
              "text": "はい。今日は少し落ち着きました。",
              "next": "calm",
              "affection": 0
            }
          ]
        },
        "calm": {
          "text": "それならよかった。しばらくあの丘はやめておこう。",
          "choices": [
            {
              "text": "今度はもっとのんびりできる場所がいいですね。",
              "next": "relax",
              "affection": 0
            },
            {
              "text": "ユウスケさんの声を聞いて安心しました。",
              "next": "relieved",
              "affection": 0
            }
          ]
        },
        "relax": {
          "text": "そうだな。今度は気兼ねなく過ごせるところにしよう。",
          "choices": [
            {
              "text": "直接会ってお礼がしたいです。",
              "next": "invite",
              "affection": 0
            },
            {
              "text": "また会えますか？",
              "next": "invite2",
              "affection": 0
            }
          ]
        },
        "relieved": {
          "text": "そうか。俺もお前の声が聞けてよかった。",
          "choices": [
            {
              "text": "直接会ってお礼がしたいです。",
              "next": "invite",
              "affection": 0
            },
            {
              "text": "また会えますか？",
              "next": "invite2",
              "affection": 0
            }
          ]
        }
      },
      "resumeIntros": [
        "もしもし、聞こえるか？",
        "またつながったな。"
      ],
      "interruptionReactions": [
        {
          "message": "電話が切れたな。落ち着いたらまたかけてくれ。",
          "affection": 0
        }
      ]
    }
  },
  "detective": {
    "first_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "こちら黒岩。聞こえるかね？",
          "choices": [
            {
              "text": "聞こえてますよ。黒岩さん",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "よし、通信に問題はないようだ。",
          "choices": [
            {
              "text": "巡回は毎日ですか？",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "当然だ。雨の日も雪の日もね。",
          "end": true
        }
      }
    },
    "kozin_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "助手君、報告がある。",
          "choices": [
            {
              "text": "どんな報告？",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "昔、妹だと言ってぬいぐるみを探す男性がいてね。",
          "choices": [
            {
              "text": "見つかったんですか？",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "無事に返したよ。あれほど喜ばれるとは思わなかったな。",
          "end": true
        }
      }
    }
  },
  "shiori": {
    "first_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "こんばんは。お話できて嬉しいです。",
          "choices": [
            {
              "text": "今日は何をしていましたか？",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "夕飯を作っていました。",
          "choices": [
            {
              "text": "得意料理は？",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "オムライスでしょうか。いつか食べてくださいね。",
          "end": true
        }
      }
    },
    "kozin_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "今度、お家にいらっしゃいませんか？",
          "choices": [
            {
              "text": "いいんですか？",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "もちろんです。",
          "choices": [
            {
              "text": "楽しみです",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "ふふっ、何を作ろうかしら。",
          "end": true
        }
      }
    }
  },
  "moka": {
    "first_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "もしもーし！ 聞こえる？",
          "choices": [
            {
              "text": "聞こえるよ",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "よかった！ ウチ今めっちゃ暇でさ。",
          "choices": [
            {
              "text": "カラオケ行きたいね",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "それな！ 今度行こ！",
          "end": true
        }
      }
    },
    "kozin_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "今日もお疲れー！",
          "choices": [
            {
              "text": "バイトだったの？",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "うん、ちょっと身体使うやつ。",
          "choices": [
            {
              "text": "今度遊ぼう",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "いいよ！ ウチんち来る？",
          "end": true
        }
      }
    }
  }
};
[endscript]
[return]
