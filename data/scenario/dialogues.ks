[iscript]
TYRANO.kag.stat.f.dialogues = {
  "felt": {
    "start": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして。よろしくお願いします。",
          "replies": [
            "はじめまして。ご連絡ありがとうございます。"
          ],
          "next": "intro"
        },
        {
          "text": "少しお話ししませんか？",
          "replies": [
            "ええ、私でよろしければ。フェルトと申します。"
          ],
          "next": "intro"
        },
        {
          "text": "プロフィールを見て、気になって連絡しました。",
          "replies": [
            "そうでしたか。フェルトと申します。よろしくお願いします。"
          ],
          "next": "intro"
        }
      ]
    },
    "intro": {
      "messages": [],
      "choices": [
        {
          "text": "{pronoun}は最近この町に引っ越してきました。",
          "replies": [
            "そうだったんですね。まだ慣れないことも多いでしょう。"
          ],
          "next": "daily1"
        },
        {
          "text": "フェルトさんはこの町に長く住んでいるんですか？",
          "replies": [
            "ええ、長いこと住んでいます。こちらに来られたばかりですか？"
          ],
          "next": "felt_arrival"
        },
        {
          "text": "この町のことを教えていただけますか？",
          "replies": [
            "ええ、私に分かることでしたら。何かお探しですか？"
          ],
          "next": "felt_town"
        }
      ]
    },
    "invite": {
      "messages": [],
      "choices": [
        {
          "text": "よかったら今度、通話しませんか？",
          "replies": [
            "ええ、構いませんよ。少し緊張しますが。"
          ],
          "next": null,
          "event": "call_postponed"
        },
        {
          "text": "よかったら今度、電話でお話ししませんか？",
          "replies": [
            "私もそう思っていました。都合の良い時にお話ししましょう。"
          ],
          "next": null,
          "event": "call_postponed"
        },
        {
          "text": "都合のいい時に電話してもいいですか？",
          "replies": [
            "ええ、もちろんです。"
          ],
          "next": null,
          "event": "call_postponed"
        }
      ]
    },
    "after_call": {
      "messages": [],
      "choices": [
        {
          "text": "お話しできて楽しかったです。",
          "replies": [
            "私もです。普段は家族以外と長く話すことが少ないので。"
          ],
          "next": "felt_meet"
        },
        {
          "text": "電話だとまた違った感じがしますね。",
          "replies": [
            "ええ、文字だけでは伝わらないこともありますね。"
          ],
          "next": "felt_meet"
        },
        {
          "text": "またゆっくりお話ししたいです。",
          "replies": [
            "ええ、ぜひ。"
          ],
          "next": "felt_meet"
        }
      ]
    },
    "kozin_start": {
      "messages": [],
      "choices": [
        {
          "text": "またお会いできると嬉しいです。",
          "replies": [
            "私もです。この前はつい長居してしまいましたね。"
          ],
          "next": "felt_karaoke"
        },
        {
          "text": "今度はどこか遊びに行きませんか？",
          "replies": [
            "いいですね。何をしましょうか。"
          ],
          "next": "felt_karaoke"
        },
        {
          "text": "この前は楽しかったです。",
          "replies": [
            "私も楽しかったです。またぜひ。"
          ],
          "next": "felt_karaoke"
        }
      ]
    },
    "kozin_after_call": {
      "messages": [
        "妹のメルちゃんも楽しみにしています。"
      ],
      "choices": [
        {
          "text": "会いに行く",
          "replies": [],
          "next": null,
          "event": "kozin_meeting_ready"
        }
      ]
    },
    "kozin_after_meeting": {
      "messages": [
        "火事の前、家族会議で賛成してもらったんです。",
        "あなたが好きです。"
      ],
      "choices": [
        {
          "text": "付き合いたい",
          "replies": [],
          "next": null,
          "event": "good"
        },
        {
          "text": "友達でいたい",
          "replies": [],
          "next": null,
          "event": "normal"
        }
      ]
    },
    "daily1": {
      "messages": [
        "普段はどのように過ごされているんですか？"
      ],
      "choices": [
        {
          "text": "{pronoun}は家で音楽を聴くことが多いです。",
          "replies": [
            "音楽がお好きなんですね。"
          ],
          "next": "felt_music"
        },
        {
          "text": "料理をすることが多いです。",
          "replies": [
            "私も自炊しています。献立を考えるのはなかなか難しいですね。"
          ],
          "next": "daily2"
        },
        {
          "text": "フェルトさんは休日に何をされるんですか？",
          "replies": [
            "家で過ごすことが多いですね。家族と買い物に出かけることもあります。"
          ],
          "next": "felt_family"
        }
      ]
    },
    "daily2": {
      "messages": [],
      "choices": [
        {
          "text": "どんな料理を作るんですか？",
          "replies": [
            "煮物などが多いですね。家族の好みもありますから。"
          ],
          "next": "felt_family"
        },
        {
          "text": "献立を考えるのは大変ですよね。",
          "replies": [
            "ええ。家族に相談することも多いんです。"
          ],
          "next": "felt_family"
        },
        {
          "text": "音楽なども聴きますか？",
          "replies": [
            "ええ、よく聴きますよ。"
          ],
          "next": "felt_music"
        }
      ]
    },
    "route_01": {
      "messages": [],
      "choices": [
        {
          "text": "今度、カラオケに行きませんか？",
          "replies": [
            "いいですね。私の選曲は少し古いかもしれませんが。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        },
        {
          "text": "フェルトさんの歌を聴いてみたいです。",
          "replies": [
            "少し恥ずかしいですが、よろしければカラオケに行きましょうか。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        },
        {
          "text": "一緒に歌いに行きませんか？",
          "replies": [
            "ええ、ぜひ。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "route_02": {
      "messages": [
        "先日はありがとうございました。",
        "妹がぜひあなたに会いたいと言っていまして。"
      ],
      "choices": [
        {
          "text": "{pronoun}も会ってみたいです。",
          "replies": [
            "では、家でお昼にしましょう。両親にも伝えておきます。"
          ],
          "next": null,
          "event": "route_ready_route_02"
        },
        {
          "text": "お邪魔しても大丈夫ですか？",
          "replies": [
            "もちろんです。家族も楽しみにしています。"
          ],
          "next": null,
          "event": "route_ready_route_02"
        },
        {
          "text": "ご家族にご挨拶したいです。",
          "replies": [
            "ありがとうございます。皆に伝えておきますね。"
          ],
          "next": null,
          "event": "route_ready_route_02"
        }
      ]
    },
    "route_03": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_03"
        }
      ]
    },
    "route_04": {
      "messages": [
        "そろそろメルちゃんを迎えた日の記念日なんです。"
      ],
      "choices": [
        {
          "text": "何かお祝いをしましょうか。",
          "replies": [
            "ええ。ケーキを一緒に選んでいただけますか？"
          ],
          "next": null,
          "event": "route_ready_route_04"
        },
        {
          "text": "メルちゃんに会いに行きたいです。",
          "replies": [
            "喜ぶと思います。よろしければケーキを買いに行きましょう。"
          ],
          "next": null,
          "event": "route_ready_route_04"
        },
        {
          "text": "メルちゃんの好きなケーキを探しましょう。",
          "replies": [
            "ええ、一緒に選んでいただけると嬉しいです。"
          ],
          "next": null,
          "event": "route_ready_route_04"
        }
      ]
    },
    "route_05": {
      "messages": [],
      "choices": [
        {
          "text": "先日はありがとうございました。また皆さんにお会いしたいです。",
          "replies": [
            "そう言っていただけて嬉しいです。また家にいらしてください。"
          ],
          "next": null,
          "event": "route_ready_route_05"
        },
        {
          "text": "先日は楽しかったです。またお会いしませんか。",
          "replies": [
            "よければ、また家でゆっくりお話ししませんか。"
          ],
          "next": null,
          "event": "route_ready_route_05"
        },
        {
          "text": "今度またお茶でもご一緒しませんか。",
          "replies": [
            "それでは、家にいらしてください。"
          ],
          "next": null,
          "event": "route_ready_route_05"
        }
      ]
    },
    "route_06": {
      "messages": [
        "少し外を歩きませんか？ 夕方なら涼しいですし。"
      ],
      "choices": [
        {
          "text": "海の方まで歩きましょうか。",
          "replies": [
            "いいですね。日が沈む前に出ましょう。"
          ],
          "next": null,
          "event": "route_ready_route_06"
        },
        {
          "text": "のんびり散歩したいです。",
          "replies": [
            "ええ、無理のない範囲で参りましょう。"
          ],
          "next": null,
          "event": "route_ready_route_06"
        },
        {
          "text": "夕方に待ち合わせましょう。",
          "replies": [
            "ええ、海沿いを歩きましょうか。"
          ],
          "next": null,
          "event": "route_ready_route_06"
        }
      ]
    },
    "route_07": {
      "messages": [
        "先日は本当にお世話になりました。",
        "少し、直接お話ししたいことがあります。"
      ],
      "choices": [
        {
          "text": "わかりました。お話ししましょう。",
          "replies": [
            "ありがとうございます。"
          ],
          "next": null,
          "event": "route_ready_route_07"
        },
        {
          "text": "ゆっくり聞きますよ。",
          "replies": [
            "ありがとうございます。"
          ],
          "next": null,
          "event": "route_ready_route_07"
        },
        {
          "text": "もちろんです。お待ちしています。",
          "replies": [
            "それでは、伺いますね。"
          ],
          "next": null,
          "event": "route_ready_route_07"
        }
      ]
    },
    "incoming": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして。メッセージありがとうございます。",
          "replies": [
            "こちらこそ、お返事ありがとうございます。"
          ],
          "next": "intro"
        },
        {
          "text": "投稿を見てくださったんですね。",
          "replies": [
            "ええ、気になりまして。フェルトと申します。"
          ],
          "next": "intro"
        }
      ]
    },
    "felt_family": {
      "messages": [],
      "choices": [
        {
          "text": "ご家族は何がお好きなんですか？",
          "replies": [
            "皆、甘いものが好きですね。特に妹はお菓子が好きなので、お土産を選ぶ時はつい妹の好みを優先してしまいます。"
          ],
          "next": "felt_music"
        },
        {
          "text": "家族で過ごす時間っていいですね。",
          "replies": [
            "ええ。私にとっては一日の楽しみです。"
          ],
          "next": "felt_music"
        },
        {
          "text": "ご家族でよく出かけるんですか？",
          "replies": [
            "ええ。妹とは近所の公園によく行きます。両親と一緒に出かけることもありますよ。"
          ],
          "next": "felt_music"
        }
      ]
    },
    "felt_music": {
      "messages": [
        "食事の後はよく音楽を聴くんです。昔の歌が好きでして。"
      ],
      "choices": [
        {
          "text": "昔の歌もいいですよね。",
          "replies": [
            "そう言っていただけると嬉しいです。何度聴いても良い曲がありますからね。"
          ],
          "next": "invite"
        },
        {
          "text": "どんな歌を聴くんですか？",
          "replies": [
            "昭和の歌謡曲が多いですね。それと、妹が好きな歌も覚えました。"
          ],
          "next": "invite"
        },
        {
          "text": "歌うこともお好きですか？",
          "replies": [
            "ええ、家で時々歌います。"
          ],
          "next": "invite"
        }
      ]
    },
    "felt_meet": {
      "messages": [],
      "choices": [
        {
          "text": "今度、直接会いませんか？",
          "replies": [
            "では、ファミレスはいかがですか。海が見える席もあるんですよ。"
          ],
          "next": "felt_meet_confirm"
        },
        {
          "text": "よかったら一緒に食事でも。",
          "replies": [
            "それでしたら、近くにファミレスがあります。そちらでいかがでしょう。"
          ],
          "next": "felt_meet_confirm"
        },
        {
          "text": "お会いしてお話ししたいです。",
          "replies": [
            "では、海の見えるファミレスはいかがでしょう。"
          ],
          "next": "felt_meet_confirm"
        }
      ]
    },
    "felt_karaoke": {
      "messages": [],
      "choices": [
        {
          "text": "今度、カラオケに行きませんか？",
          "replies": [
            "いいですね。私の選曲は少し古いかもしれませんが。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        },
        {
          "text": "フェルトさんの歌を聴いてみたいです。",
          "replies": [
            "少し恥ずかしいですが、よろしければカラオケに行きましょうか。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        },
        {
          "text": "一緒に歌いに行きませんか？",
          "replies": [
            "ええ、ぜひ。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "felt_arrival": {
      "messages": [],
      "choices": [
        {
          "text": "最近引っ越してきました。",
          "replies": [
            "そうだったんですね。"
          ],
          "next": "daily1"
        }
      ]
    },
    "felt_town": {
      "messages": [],
      "choices": [
        {
          "text": "買い物にはどこが便利ですか？",
          "replies": [
            "駅の近くにスーパーがありますよ。日用品もそこで揃えられます。"
          ],
          "next": "daily1"
        },
        {
          "text": "食事ができるお店を知りたいです。",
          "replies": [
            "海沿いにファミレスがあります。私も時々利用するんです。"
          ],
          "next": "daily1"
        },
        {
          "text": "まだ町のことがよく分からなくて。",
          "replies": [
            "少しずつ慣れていけるといいですね。"
          ],
          "next": "daily1"
        }
      ]
    },
    "felt_meet_confirm": {
      "messages": [],
      "choices": [
        {
          "text": "いいですね。そこでお会いしましょう。",
          "replies": [
            "ありがとうございます。お昼頃はいかがですか。"
          ],
          "next": null,
          "event": "meeting_accepted"
        },
        {
          "text": "ぜひお願いします。",
          "replies": [
            "では、お店でお会いしましょう。"
          ],
          "next": null,
          "event": "meeting_accepted"
        },
        {
          "text": "海が見える席が楽しみです。",
          "replies": [
            "ええ、私も楽しみにしています。"
          ],
          "next": null,
          "event": "meeting_accepted"
        }
      ]
    },
    "incoming_oldmusic": {
      "messages": [],
      "choices": [
        {
          "text": "フェルトさんも昔の歌がお好きなんですか？",
          "replies": [
            "ええ。昔の歌を聴くと落ち着くんです。フェルトと申します。"
          ],
          "next": "intro"
        },
        {
          "text": "どんな曲をよく聴くんですか？",
          "replies": [
            "昭和の歌謡曲をよく聴きます。申し遅れました、フェルトです。"
          ],
          "next": "intro"
        },
        {
          "text": "はじめまして。メッセージありがとうございます。",
          "replies": [
            "こちらこそ。フェルトと申します。"
          ],
          "next": "intro"
        }
      ]
    },
    "incoming_karaoke": {
      "messages": [],
      "choices": [
        {
          "text": "フェルトさんもカラオケに行くんですか？",
          "replies": [
            "最近はあまり行っていませんが、歌うのは好きですよ。フェルトと申します。"
          ],
          "next": "intro"
        },
        {
          "text": "どんな歌がお好きですか？",
          "replies": [
            "昔の歌謡曲が好きです。申し遅れました、フェルトです。"
          ],
          "next": "intro"
        },
        {
          "text": "はじめまして。メッセージありがとうございます。",
          "replies": [
            "こちらこそ。フェルトと申します。"
          ],
          "next": "intro"
        }
      ]
    },
    "incoming_park": {
      "messages": [],
      "choices": [
        {
          "text": "公園の散歩は気持ちがいいですよね。",
          "replies": [
            "ええ。妹も外で過ごすのが好きなんです。フェルトと申します。"
          ],
          "next": "intro"
        },
        {
          "text": "おすすめの公園はありますか？",
          "replies": [
            "近所の公園は静かで落ち着きますよ。申し遅れました、フェルトです。"
          ],
          "next": "intro"
        },
        {
          "text": "はじめまして。メッセージありがとうございます。",
          "replies": [
            "こちらこそ。フェルトと申します。"
          ],
          "next": "intro"
        }
      ]
    },
    "incoming_cooking": {
      "messages": [],
      "choices": [
        {
          "text": "フェルトさんも自炊するんですね。",
          "replies": [
            "ええ。なるべく家で食べるようにしているんです。フェルトと申します。"
          ],
          "next": "intro"
        },
        {
          "text": "献立を考えるのは大変ですよね。",
          "replies": [
            "ええ。家族の好みもありますからね。申し遅れました、フェルトです。"
          ],
          "next": "intro"
        },
        {
          "text": "はじめまして。メッセージありがとうございます。",
          "replies": [
            "こちらこそ。フェルトと申します。"
          ],
          "next": "intro"
        }
      ]
    }
  },
  "zex": {
    "start": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "我はゼクスだ。"
          ],
          "next": "intro"
        }
      ]
    },
    "intro": {
      "messages": [],
      "choices": [
        {
          "text": "よろしくお願いします",
          "replies": [
            "うむ。よろしく頼む。"
          ],
          "next": "daily1"
        }
      ]
    },
    "invite": {
      "messages": [],
      "choices": [
        {
          "text": "通話しませんか？",
          "replies": [
            "通信なら問題ないぞ。"
          ],
          "next": null,
          "event": "call_postponed"
        }
      ]
    },
    "after_call": {
      "messages": [
        "今度、ファミレスで会わないか？"
      ],
      "choices": [
        {
          "text": "会う約束をする",
          "replies": [
            "では、当日を楽しみにしているぞ。"
          ],
          "next": null,
          "event": "meeting_accepted"
        }
      ]
    },
    "kozin_start": {
      "messages": [
        "町を守る結界を張りに行くぞ！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "kozin_after_call": {
      "messages": [
        "バッジを落とした。いや、敵対組織の妨害工作だ！"
      ],
      "choices": [
        {
          "text": "会いに行く",
          "replies": [],
          "next": null,
          "event": "kozin_meeting_ready"
        }
      ]
    },
    "kozin_after_meeting": {
      "messages": [
        "さっきはうまく言えなくて……。",
        "僕は、あなたのことが好きです！"
      ],
      "choices": [
        {
          "text": "付き合いたい",
          "replies": [],
          "next": null,
          "event": "good"
        },
        {
          "text": "友達でいたい",
          "replies": [],
          "next": null,
          "event": "normal"
        }
      ]
    },
    "daily1": {
      "messages": [],
      "choices": [
        {
          "text": "対龍禍の組織って？",
          "replies": [
            "龍の復活に備える組織だ。現在、構成員を募集している。"
          ],
          "next": "daily2"
        }
      ]
    },
    "daily2": {
      "messages": [],
      "choices": [
        {
          "text": "どんな活動をするんですか？",
          "replies": [
            "魔石の探索と封印の維持だ。興味があるのか？"
          ],
          "next": "invite"
        }
      ]
    },
    "route_01": {
      "messages": [
        "町を守る結界を張りに行くぞ！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "route_02": {
      "messages": [],
      "choices": [
        {
          "text": "モールに行こう",
          "replies": [
            "うむ、いいだろう。"
          ],
          "next": null,
          "event": "route_ready_route_02"
        }
      ]
    },
    "route_03": {
      "messages": [
        "我の拠点に来るがいい。"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_03"
        }
      ]
    },
    "route_04": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_04"
        }
      ]
    },
    "route_05": {
      "messages": [
        "龍の解放が近い。神社へ向かうぞ！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_05"
        }
      ]
    },
    "route_06": {
      "messages": [
        "結界の様子を確認しよう。"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_06"
        }
      ]
    },
    "route_07": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_07"
        }
      ]
    },
    "route_08": {
      "messages": [
        "大切な話がある。"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_08"
        }
      ]
    },
    "incoming": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "我はゼクスだ。"
          ],
          "next": "intro"
        }
      ]
    }
  },
  "yusuke": {
    "start": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして。よろしくお願いします。",
          "replies": [
            "ああ、よろしく。"
          ],
          "next": "intro"
        },
        {
          "text": "少しお話ししませんか？",
          "replies": [
            "いいぞ。今なら時間がある。"
          ],
          "next": "intro"
        },
        {
          "text": "プロフィールを見て、少しお話ししてみたくなりました。",
          "replies": [
            "そうか。わざわざありがとう。"
          ],
          "next": "intro"
        }
      ]
    },
    "intro": {
      "messages": [],
      "choices": [
        {
          "text": "最近この町に引っ越してきました。",
          "replies": [
            "そうか。もう町には慣れたか？"
          ],
          "next": "arrival"
        },
        {
          "text": "この町に長く住んでいるんですか？",
          "replies": [
            "ああ。昔からこの町に住んでいる。"
          ],
          "next": "daily1"
        },
        {
          "text": "この町のことを教えてもらえますか？",
          "replies": [
            "俺に分かることならな。"
          ],
          "next": "daily1"
        }
      ]
    },
    "invite": {
      "messages": [],
      "choices": [
        {
          "text": "今、少し通話してもいいですか？",
          "replies": [
            "ああ、今なら大丈夫だ。"
          ],
          "next": null,
          "event": "call_postponed"
        },
        {
          "text": "電話でもお話ししてみたいです。",
          "replies": [
            "いいぞ。今なら時間がある。"
          ],
          "next": null,
          "event": "call_postponed"
        }
      ]
    },
    "after_call": {
      "messages": [
        "明日の昼、時間があったら会わないか。",
        "海沿いにカフェがある。13時ごろでどうだ？"
      ],
      "choices": [
        {
          "text": "ぜひ。明日の13時ですね。",
          "replies": [
            "ああ。店の場所を送っておく。"
          ],
          "next": null,
          "event": "meeting_accepted"
        },
        {
          "text": "明日なら大丈夫です。楽しみにしています。",
          "replies": [
            "じゃあ、明日の13時に。場所は送っておく。"
          ],
          "next": null,
          "event": "meeting_accepted"
        }
      ]
    },
    "kozin_start": {
      "messages": [
        "この前はありがとう。途中で帰ることになって悪かったな。",
        "また時間が合ったら会おう。"
      ],
      "choices": [
        {
          "text": "数日後へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "kozin_after_call": {
      "messages": [
        "話したいことがあるんだ。"
      ],
      "choices": [
        {
          "text": "会いに行く",
          "replies": [],
          "next": null,
          "event": "kozin_meeting_ready"
        }
      ]
    },
    "kozin_after_meeting": {
      "messages": [
        "これからも一緒にいたい。好きなんだ。"
      ],
      "choices": [
        {
          "text": "付き合いたい",
          "replies": [],
          "next": null,
          "event": "good"
        },
        {
          "text": "友達でいたい",
          "replies": [],
          "next": null,
          "event": "normal"
        }
      ]
    },
    "daily1": {
      "messages": [],
      "choices": [
        {
          "text": "休みの日は何をしているんですか？",
          "replies": [
            "時間があれば散歩に出たりするな。"
          ],
          "next": "daily2"
        },
        {
          "text": "この町は昔からこんなに静かなんですか？",
          "replies": [
            "ああ。昔からのんびりした町だな。"
          ],
          "next": "daily2"
        },
        {
          "text": "この町でおすすめの場所はありますか？",
          "replies": [
            "海沿いか、丘の上だな。景色がいいぞ。"
          ],
          "next": "daily2"
        }
      ]
    },
    "daily2": {
      "messages": [],
      "choices": [
        {
          "text": "今度、町を少し歩いてみようと思います。",
          "replies": [
            "ああ。のんびり回ってみるといい。"
          ],
          "next": "invite"
        },
        {
          "text": "静かな町で過ごしやすそうですね。",
          "replies": [
            "俺もこのくらいの町が落ち着く。"
          ],
          "next": "invite"
        },
        {
          "text": "色々教えてくださってありがとうございます。",
          "replies": [
            "ああ、気にするな。"
          ],
          "next": "invite"
        }
      ]
    },
    "route_01": {
      "messages": [],
      "choices": [
        {
          "text": "外出する",
          "replies": [],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "route_02": {
      "messages": [],
      "choices": [
        {
          "text": "この前のゲームセンター、行きませんか？",
          "replies": [
            "ああ、いいな。今日なら昼過ぎに時間がある。",
            "13時に店の前で会おう。"
          ],
          "next": null,
          "event": "route_ready_route_02"
        },
        {
          "text": "今度、一緒に遊びに行きませんか？",
          "replies": [
            "ああ。前に話したゲームセンターはどうだ？",
            "今日の13時なら空いてる。商店街の近くの店で会おう。"
          ],
          "next": null,
          "event": "route_ready_route_02"
        }
      ]
    },
    "route_03": {
      "messages": [
        "今日の夕方、少し時間が取れそうだ。",
        "海でも見に行かないか？"
      ],
      "choices": [
        {
          "text": "ぜひ。夕方なら空いています。",
          "replies": [
            "ああ。じゃあ、17時に堤防のところで会おう。"
          ],
          "next": null,
          "event": "route_ready_route_03"
        },
        {
          "text": "いいですね。どこで待ち合わせますか？",
          "replies": [
            "夕日がよく見える堤防がある。17時にそこで会おう。"
          ],
          "next": null,
          "event": "route_ready_route_03"
        }
      ]
    },
    "route_04": {
      "messages": [
        "今日、昼飯でもどうだ？",
        "お前に食べてもらいたいものがあるんだ。"
      ],
      "choices": [
        {
          "text": "ぜひ。ユウスケさんのおすすめのお店ですか？",
          "replies": [
            "ああ。俺がやってるイタリアンの店だ。",
            "12時ごろ来てくれ。場所は送っておく。"
          ],
          "next": null,
          "event": "route_ready_route_04"
        },
        {
          "text": "気になります。何か特別な料理ですか？",
          "replies": [
            "新しいパスタだ。俺がやってるイタリアンの店で出しているんだ。",
            "12時ごろ来てくれ。場所は送っておく。"
          ],
          "next": null,
          "event": "route_ready_route_04"
        }
      ]
    },
    "route_05": {
      "messages": [],
      "choices": [
        {
          "text": "町を見渡せる場所はありますか？",
          "replies": [
            "丘の上なら町を見渡せるぞ。今日の17時なら案内できる。"
          ],
          "next": null,
          "event": "route_ready_route_05"
        },
        {
          "text": "夕方、一緒に散歩しませんか？",
          "replies": [
            "ああ。今日の17時なら空いてる。丘の上まで行くか。"
          ],
          "next": null,
          "event": "route_ready_route_05"
        }
      ]
    },
    "route_06": {
      "messages": [
        "その後、体は大丈夫か？",
        "俺はもう大丈夫だ。"
      ],
      "choices": [
        {
          "text": "はい。直接会ってお礼を言いたいです。",
          "replies": [
            "分かった。今日の13時ごろ、うちに来るか。場所を送っておく。"
          ],
          "next": null,
          "event": "route_ready_route_06"
        },
        {
          "text": "はい。でも茂のことが気になっています。",
          "replies": [
            "気にするな。今日の13時ごろ、うちで話そう。場所を送っておく。"
          ],
          "next": null,
          "event": "route_ready_route_06"
        }
      ]
    },
    "route_07": {
      "messages": [
        "今日の夕方、少し付き合ってくれないか。"
      ],
      "choices": [
        {
          "text": "もちろんです。",
          "replies": [
            "ありがとう。16時に、昔よく行った駄菓子屋の前で会おう。場所は送っておく。"
          ],
          "next": null,
          "event": "route_ready_route_07"
        },
        {
          "text": "どこに行くんですか？",
          "replies": [
            "昔よく行った駄菓子屋に寄りたくてな。16時にその店の前で会おう。場所は送っておく。"
          ],
          "next": null,
          "event": "route_ready_route_07"
        }
      ]
    },
    "incoming": {
      "messages": [],
      "choices": [
        {
          "text": "メッセージありがとうございます。",
          "replies": [
            "ああ。よろしくな。"
          ],
          "next": "intro"
        },
        {
          "text": "はじめまして。よろしくお願いします。",
          "replies": [
            "ああ、よろしく。"
          ],
          "next": "intro"
        }
      ]
    },
    "arrival": {
      "messages": [],
      "choices": [
        {
          "text": "まだ慣れていません。",
          "replies": [
            "そのうち慣れるさ。"
          ],
          "next": "daily1"
        },
        {
          "text": "少しずつ慣れてきました。",
          "replies": [
            "それならよかった。"
          ],
          "next": "daily1"
        }
      ]
    },
    "rescue_call": {
      "time": {
        "relativeNext": true,
        "hour": 20,
        "minute": 30
      },
      "messages": [
        "昨日はよく眠れたか？ 体は大丈夫か？"
      ],
      "choices": [
        {
          "text": "はい。少し電話してもいいですか？",
          "replies": [
            "ああ、構わないぞ。"
          ],
          "next": null,
          "event": "kozin_call_ready"
        }
      ]
    },
    "route_06_after_call": {
      "time": {
        "relativeNext": true,
        "hour": 11,
        "minute": 6
      },
      "messages": [
        "昨日の話だが、今日13時ごろうちに来てくれ。",
        "場所は送っておく。"
      ],
      "choices": [
        {
          "text": "ありがとうございます。13時に伺いますね。",
          "replies": [
            "ああ。気をつけて来いよ。"
          ],
          "next": null,
          "event": "route_ready_route_06"
        }
      ]
    }
  },
  "detective": {
    "start": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "ふむ、助手志望かね？"
          ],
          "next": "intro"
        }
      ]
    },
    "intro": {
      "messages": [],
      "choices": [
        {
          "text": "よろしくお願いします",
          "replies": [
            "よろしく頼むぞ。"
          ],
          "next": "daily1"
        }
      ]
    },
    "invite": {
      "messages": [],
      "choices": [
        {
          "text": "通話しませんか？",
          "replies": [
            "うむ、構わないぞ。"
          ],
          "next": null,
          "event": "call_postponed"
        }
      ]
    },
    "after_call": {
      "messages": [
        "今度、ファミレスで落ち合わないかね？"
      ],
      "choices": [
        {
          "text": "会う約束をする",
          "replies": [
            "では、当日を楽しみにしているぞ。"
          ],
          "next": null,
          "event": "meeting_accepted"
        }
      ]
    },
    "kozin_start": {
      "messages": [
        "助手君、砂浜の魔法陣を調査するぞ！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "kozin_after_call": {
      "messages": [
        "昔、妹だと言ってぬいぐるみを探す男性がいてね。無事に返したよ。"
      ],
      "choices": [
        {
          "text": "会いに行く",
          "replies": [],
          "next": null,
          "event": "kozin_meeting_ready"
        }
      ]
    },
    "kozin_after_meeting": {
      "messages": [
        "君には助手でいてもらわないと困る。……恋人としても。"
      ],
      "choices": [
        {
          "text": "付き合いたい",
          "replies": [],
          "next": null,
          "event": "good"
        },
        {
          "text": "友達でいたい",
          "replies": [],
          "next": null,
          "event": "normal"
        }
      ]
    },
    "daily1": {
      "messages": [],
      "choices": [
        {
          "text": "助手を募集しているんですか？",
          "replies": [
            "その通りだ。街にはまだ解明されていない謎が多い。"
          ],
          "next": "daily2"
        }
      ]
    },
    "daily2": {
      "messages": [],
      "choices": [
        {
          "text": "どんな謎ですか？",
          "replies": [
            "例えば最近増えたクラゲの看板だ。調査の価値がある。"
          ],
          "next": "invite"
        }
      ]
    },
    "route_01": {
      "messages": [
        "助手君、砂浜の魔法陣を調査するぞ！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "route_02": {
      "messages": [],
      "choices": [
        {
          "text": "ゲームセンターに行こう",
          "replies": [
            "いいだろう。"
          ],
          "next": null,
          "event": "route_ready_route_02"
        }
      ]
    },
    "route_03": {
      "messages": [
        "飼い猫の捜索依頼が来たぞ、助手君！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_03"
        }
      ]
    },
    "route_04": {
      "messages": [
        "助手君、最近UMAが出るらしい。この名探偵黒岩様が正体を暴いてみせる！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_04"
        }
      ]
    },
    "route_05": {
      "messages": [
        "巡回に行くぞ、助手君！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_05"
        }
      ]
    },
    "route_06": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_06"
        }
      ]
    },
    "route_07": {
      "messages": [
        "少し話したいことがあります。"
      ],
      "choices": [
        {
          "text": "会う約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_07"
        }
      ]
    },
    "incoming": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "ふむ、助手志望かね？"
          ],
          "next": "intro"
        }
      ]
    }
  },
  "shiori": {
    "start": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "ふふっ、よろしくお願いします。"
          ],
          "next": "intro"
        }
      ]
    },
    "intro": {
      "messages": [],
      "choices": [
        {
          "text": "よろしくお願いします",
          "replies": [
            "こちらこそ、よろしくお願いします。"
          ],
          "next": "daily1"
        }
      ]
    },
    "invite": {
      "messages": [],
      "choices": [
        {
          "text": "通話しませんか？",
          "replies": [
            "いいですよ。"
          ],
          "next": null,
          "event": "call_postponed"
        }
      ]
    },
    "after_call": {
      "messages": [
        "今度、ファミレスで会いませんか？"
      ],
      "choices": [
        {
          "text": "会う約束をする",
          "replies": [
            "楽しみにしています。"
          ],
          "next": null,
          "event": "meeting_accepted"
        }
      ]
    },
    "kozin_start": {
      "messages": [],
      "choices": [
        {
          "text": "カラオケに行きませんか？",
          "replies": [
            "いいですね。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "kozin_after_call": {
      "messages": [
        "今日は特別な日なんですよ。"
      ],
      "choices": [
        {
          "text": "会いに行く",
          "replies": [],
          "next": null,
          "event": "kozin_meeting_ready"
        }
      ]
    },
    "kozin_after_meeting": {
      "messages": [
        "あなたは運命の人です。ずっと一緒にいてくれますか？"
      ],
      "choices": [
        {
          "text": "信仰から離れて、二人で付き合おう",
          "replies": [],
          "next": null,
          "event": "good"
        },
        {
          "text": "信仰も一緒に大切にしたい",
          "replies": [],
          "next": null,
          "event": "normal"
        },
        {
          "text": "告白を断る",
          "replies": [],
          "next": null,
          "event": "bad"
        }
      ]
    },
    "daily1": {
      "messages": [],
      "choices": [
        {
          "text": "料理がお好きなんですね",
          "replies": [
            "はい。誰かに食べてもらうのも好きなんです。"
          ],
          "next": "daily2"
        }
      ]
    },
    "daily2": {
      "messages": [],
      "choices": [
        {
          "text": "最近この街に来ました",
          "replies": [
            "まあ、そうなんですね。出会えて嬉しいです。"
          ],
          "next": "invite"
        }
      ]
    },
    "route_01": {
      "messages": [],
      "choices": [
        {
          "text": "カラオケに行きませんか？",
          "replies": [
            "いいですね。"
          ],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "route_02": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_02"
        }
      ]
    },
    "route_03": {
      "messages": [
        "特別な日なので、うちに来てください。"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_03"
        }
      ]
    },
    "route_04": {
      "messages": [
        "お弁当を作ったので公園で食べませんか？"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_04"
        }
      ]
    },
    "route_05": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_05"
        }
      ]
    },
    "route_06": {
      "messages": [
        "少し話したいことがあります。"
      ],
      "choices": [
        {
          "text": "会う約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_06"
        }
      ]
    },
    "incoming": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "ふふっ、よろしくお願いします。"
          ],
          "next": "intro"
        }
      ]
    }
  },
  "moka": {
    "start": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "よろしく〜！"
          ],
          "next": "intro"
        }
      ]
    },
    "intro": {
      "messages": [],
      "choices": [
        {
          "text": "よろしくお願いします",
          "replies": [
            "こちらこそ！ よろしくね〜"
          ],
          "next": "daily1"
        }
      ]
    },
    "invite": {
      "messages": [],
      "choices": [
        {
          "text": "通話しませんか？",
          "replies": [
            "いいよ！"
          ],
          "next": null,
          "event": "call_postponed"
        }
      ]
    },
    "after_call": {
      "messages": [
        "今度ファミレスで会わない？"
      ],
      "choices": [
        {
          "text": "会う約束をする",
          "replies": [
            "楽しみにしてるね！"
          ],
          "next": null,
          "event": "meeting_accepted"
        }
      ]
    },
    "kozin_start": {
      "messages": [],
      "choices": [
        {
          "text": "カラオケ行こう！",
          "replies": [
            "いいね！"
          ],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "kozin_after_call": {
      "messages": [
        "今度遊びに来ない？"
      ],
      "choices": [
        {
          "text": "会いに行く",
          "replies": [],
          "next": null,
          "event": "kozin_meeting_ready"
        }
      ]
    },
    "kozin_after_meeting": {
      "messages": [
        "ねえ、ニコグリーン。これからもウチの相棒でいてくんない？",
        "違うって！ 恋人として！",
        "……ウチ、あなたのことマジで好きなんだよね。"
      ],
      "choices": [
        {
          "text": "付き合いたい",
          "replies": [],
          "next": null,
          "event": "good"
        },
        {
          "text": "友達でいたい",
          "replies": [],
          "next": null,
          "event": "normal"
        }
      ]
    },
    "incoming": {
      "messages": [],
      "choices": [
        {
          "text": "はじめまして",
          "replies": [
            "よろしく〜！"
          ],
          "next": "intro"
        }
      ]
    },
    "daily1": {
      "messages": [],
      "choices": [
        {
          "text": "カラオケ好きなんですか？",
          "replies": [
            "めっちゃ好き！ ストレス発散になるし！"
          ],
          "next": "daily2"
        }
      ]
    },
    "daily2": {
      "messages": [],
      "choices": [
        {
          "text": "最近この街に来たんです",
          "replies": [
            "え、そうなの？ いい店いっぱいあるよ！"
          ],
          "next": "invite"
        }
      ]
    },
    "route_01": {
      "messages": [],
      "choices": [
        {
          "text": "カラオケ行こう！",
          "replies": [
            "いいね！"
          ],
          "next": null,
          "event": "route_ready_route_01"
        }
      ]
    },
    "route_02": {
      "messages": [
        "ウチに遊びに来ない？"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_02"
        }
      ]
    },
    "route_03": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_03"
        }
      ]
    },
    "route_04": {
      "messages": [
        "ニコグリーンの代役お願いできない？"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_04"
        }
      ]
    },
    "route_05": {
      "messages": [
        "バイト代でイカスミパスタ食べよ！"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_05"
        }
      ]
    },
    "route_06": {
      "messages": [
        "景色がいいとこ案内するね。"
      ],
      "choices": [
        {
          "text": "行く約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_06"
        }
      ]
    },
    "route_07": {
      "messages": [],
      "choices": [
        {
          "text": "次の場面へ進む",
          "replies": [],
          "next": null,
          "event": "route_ready_route_07"
        }
      ]
    },
    "route_08": {
      "messages": [
        "ねえ、ちょっと会えない？ 話したいことあんだ。"
      ],
      "choices": [
        {
          "text": "会う約束をする",
          "replies": [],
          "next": null,
          "event": "route_ready_route_08"
        }
      ]
    }
  }
};
[endscript]
[return]
