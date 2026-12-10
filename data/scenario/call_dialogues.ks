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
          "text": "ご連絡いただいて嬉しかったです。最近引っ越していらしたんでしたね。",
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
              "next": "town2"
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
          "text": "ところで、休日はどんなふうに過ごされるんですか？",
          "choices": [
            {
              "text": "{pronoun}は家でゆっくり過ごします。",
              "next": "home"
            },
            {
              "text": "{pronoun}は外に出かけることが多いです。",
              "next": "out"
            },
            {
              "text": "その日の気分次第ですね。",
              "next": "mood"
            }
          ]
        },
        "home": {
          "text": "家で過ごすのもいいですよね。私は家族と音楽を聴いたりします。",
          "choices": [
            {
              "text": "家族で音楽を聴くんですね。",
              "next": "family"
            }
          ]
        },
        "out": {
          "text": "この町なら散歩だけでも楽しいですよ。私もよく家族と出かけます。",
          "choices": [
            {
              "text": "ご家族と仲がいいんですね。",
              "next": "family"
            }
          ]
        },
        "mood": {
          "text": "それもいいですね。私は休日の予定は家族と相談して決めることが多いです。",
          "choices": [
            {
              "text": "どんなことを相談するんですか？",
              "next": "family"
            }
          ]
        },
        "family": {
          "text": "妹は外で遊ぶのが好きでしてね。父と母は家で過ごしたがることが多いんです。",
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
              "next": "parents"
            }
          ]
        },
        "sister": {
          "text": "ええ。あまり遠くへ行くと疲れてしまうので、近所が多いです。",
          "choices": [
            {
              "text": "いいですね。",
              "next": "endtalk"
            }
          ]
        },
        "parents": {
          "text": "皆の希望を叶えるのはなかなか難しいものです。でも、相談する時間も好きなんですよ。",
          "choices": [
            {
              "text": "楽しそうですね。",
              "next": "endtalk"
            }
          ]
        },
        "endtalk": {
          "text": "つい長くお話ししてしまいましたね。そろそろ失礼しましょうか。",
          "choices": [
            {
              "text": "お話しできて楽しかったです。",
              "next": "bye"
            },
            {
              "text": "またお話ししましょう。",
              "next": "bye"
            },
            {
              "text": "ありがとうございました。",
              "next": "bye"
            }
          ]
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
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "もしもし、聞こえてるか？",
          "choices": [
            {
              "text": "聞こえてます。今は大丈夫ですか？",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "ああ、今日は時間があるからな。",
          "choices": [
            {
              "text": "料理はよくしますか？",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "昔から料理をするのが好きなんだ。",
          "end": true
        }
      }
    },
    "kozin_call": {
      "start": "hello",
      "duration": 60,
      "nodes": {
        "hello": {
          "text": "最近はどうだ？ 街には慣れたか？",
          "choices": [
            {
              "text": "少しずつ",
              "next": "mid",
              "affection": 1
            }
          ]
        },
        "mid": {
          "text": "それならよかった。",
          "choices": [
            {
              "text": "また会いたいです",
              "next": "bye",
              "affection": 1
            }
          ]
        },
        "bye": {
          "text": "ああ。話したいこともあるんだ。",
          "end": true
        }
      }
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
