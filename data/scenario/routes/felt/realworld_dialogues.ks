
; NIR フェルト専用現実世界シナリオ・日時連携
; 初回デート・ワッフル店・背景画像・立ち絵・イベントCG
; DM・通話との話題重複を解消
; 既存セーブ互換性のため内部ノード名を維持
; 内部識別子：felt

[iscript]

TYRANO.kag.stat.f.realworld_dialogues.felt = {

    first_meeting:{

        start:"arrival",

        startTime:{
            day:4,
            hour:13,
            minute:0
        },

        endTime:{
            day:4,
            hour:17,
            minute:30
        },

        returnTime:{
            day:4,
            hour:18,
            minute:30
        },

        nodes:{

            // 待ち合わせ

            arrival:{

                location:"駅前",
                background:"station.png",
                character:null,

                speaker:"",
                text:"待ち合わせ当日。約束の時間に駅へ向かった。",
                next:"appearance"

            },

            appearance:{

                location:"駅前",
                background:"station.png",
                character:"felt_normal.png",

                speaker:"",
                text:"少し離れたところに、茶色のカーディガンを着た細身の男性が立っている。眼鏡もかけている。恐らくフェルトだろう。",
                next:"approach"

            },

            approach:{

                character:"felt_normal.png",

                speaker:"",
                text:"男性に近づき、声をかけた。",
                next:"greeting"

            },

            greeting:{

                character:"felt_shy.png",

                speaker:"felt",
                text:"……あ、どうも。",

                choices:[

                    {
                        text:"フェルトさん、こんにちは！",
                        affection:2,
                        next:"relief"
                    },

                    {
                        text:"フェルトさんで合ってる？",
                        affection:1,
                        next:"identity"
                    },

                    {
                        text:"思ってたより細いね",
                        affection:-1,
                        next:"volume"
                    }

                ]

            },

            relief:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"あ、はい。こんにちは。",
                next:"awkward"

            },

            identity:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"そうですけど……。",
                next:"awkward"

            },

            volume:{

                character:"felt_annoyed.png",

                speaker:"felt",
                text:"いや、会って最初に言うことがそれですか。",
                next:"awkward"

            },

            awkward:{

                character:"felt_normal.png",

                speaker:"",
                text:"少しの間、沈黙が続いた。",
                next:"nervous"

            },

            nervous:{

                character:"felt_shy.png",

                speaker:"felt",
                text:"……。",

                choices:[

                    {
                        text:"フェルトさん、緊張してる？",
                        affection:1,
                        next:"nervous_reply"
                    },

                    {
                        text:"なんか不思議な感じだね",
                        affection:2,
                        next:"strange"
                    },

                    {
                        text:"早くお店行こうか",
                        affection:1,
                        next:"invitation"
                    }

                ]

            },

            nervous_reply:{

                character:"felt_shy.png",

                speaker:"felt",
                text:"まあ、そりゃ多少は。初対面ですし。",
                next:"invitation"

            },

            strange:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"そうですね。実際に会うのは初めてですからね。",
                next:"invitation"

            },

            invitation:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"とりあえず行きますか。店、こっちなんで。",
                next:"walking"

            },

            walking:{

                location:"駅周辺",
                background:"street.png",
                character:"felt_normal.png",

                speaker:"",
                text:"フェルトについて、駅から少し離れた通りを歩いた。",
                next:"cafe"

            },

            // ワッフル店

            cafe:{

                time:{
                    day:4,
                    hour:13,
                    minute:30
                },

                location:"ワッフル店",
                background:"cafe.png",
                character:null,

                speaker:"",
                text:"目的の店に到着した。店内には甘い香りが漂っている。",
                next:"seat"

            },

            seat:{

                character:"felt_normal.png",

                speaker:"",
                text:"案内された席に座り、メニューを開いた。",
                next:"menu"

            },

            menu:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"あー、どれにしようかな……。",

                choices:[

                    {
                        text:"フェルトさんは何が食べたい？",
                        affection:2,
                        next:"menu_interest"
                    },

                    {
                        text:"チョコのやつ美味しそう",
                        affection:1,
                        next:"menu_chocolate"
                    },

                    {
                        text:"フェルトさんと同じのにしようかな",
                        affection:0,
                        next:"menu_same"
                    }

                ]

            },

            menu_interest:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"このプレーンのやつが気になってるんですよね。",
                next:"order"

            },

            menu_chocolate:{

                character:"felt_smile.png",

                speaker:"felt",
                text:"あー、それも美味しそうですね。",
                next:"order"

            },

            menu_same:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"え、別に好きなの頼めばいいじゃないですか。",
                next:"order"

            },

            order:{

                character:"felt_normal.png",

                speaker:"",
                text:"それぞれ食べたいワッフルと飲み物を注文した。",
                next:"waiting"

            },

            waiting:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"……。",

                choices:[

                    {
                        text:"こういうお店よく来るの？",
                        affection:2,
                        next:"cafe_frequency"
                    },

                    {
                        text:"このお店どうやって見つけたの？",
                        affection:2,
                        next:"holiday"
                    },

                    {
                        text:"フェルトさんって意外と静かだね",
                        affection:0,
                        next:"quiet"
                    }

                ]

            },

            cafe_frequency:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"いや、あんまり。一人だとわざわざ来ないですね。",
                next:"food_arrival"

            },

            holiday:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"たまたまネットで見つけたんですよ。写真が美味しそうだったので。",
                next:"food_arrival"

            },

            quiet:{

                character:"felt_shy.png",

                speaker:"felt",
                text:"いや、何話せばいいか分からないんですよ。",
                next:"food_arrival"

            },

            // 食事

            food_arrival:{

                time:{
                    day:4,
                    hour:14,
                    minute:0
                },

                character:"felt_normal.png",

                speaker:"",
                text:"しばらくすると、焼きたてのワッフルが運ばれてきた。",
                next:"food_reaction"

            },

            food_reaction:{

                character:"felt_smile.png",

                speaker:"felt",
                text:"おー……。美味しそう。",
                next:"eating"

            },

            // イベント一枚絵

            eating:{

                background:"felt_waffle.png",
                character:null,

                speaker:"",
                text:"フェルトはワッフルを一口食べた。",
                next:"taste"

            },

            taste:{

                background:"cafe.png",
                character:"felt_smile.png",

                speaker:"felt",
                text:"あ、これ美味しいですね。",

                choices:[

                    {
                        text:"本当だ、美味しいね！",
                        affection:3,
                        next:"taste_agree"
                    },

                    {
                        text:"一口交換しない？",
                        affection:0,
                        next:"taste_exchange"
                    },

                    {
                        text:"フェルトさん、幸せそうだね",
                        affection:1,
                        next:"taste_tease"
                    }

                ]

            },

            taste_agree:{

                character:"felt_smile.png",

                speaker:"felt",
                text:"ですよね。思ってたより美味しい。",
                next:"music_topic"

            },

            taste_exchange:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"え、いや……。大丈夫です。",
                next:"music_topic"

            },

            taste_tease:{

                character:"felt_annoyed.png",

                speaker:"felt",
                text:"いや、普通に食べてるだけですけど。",
                next:"music_topic"

            },

            // 食べ物の好み
            // 旧ノード名はセーブ互換性のため維持

            music_topic:{

                character:"felt_normal.png",

                speaker:"",
                text:"食べ始めてから、フェルトの表情が少し柔らかくなった。",
                next:"music"

            },

            music:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"甘いものって結構好きなんですよね。",

                choices:[

                    {
                        text:"{pronoun}も好き！ 甘いものっていいよね",
                        affection:4,
                        next:"music_agree"
                    },

                    {
                        text:"{pronoun}はしょっぱいもののほうが好きかな",
                        affection:2,
                        next:"music_lyrics"
                    },

                    {
                        text:"意外だね、甘いもの好きなんだ",
                        affection:1,
                        next:"music_question"
                    }

                ]

            },

            music_agree:{

                character:"felt_smile.png",

                speaker:"felt",
                text:"いいですよね。たまに無性に食べたくなるんですよ。",
                next:"music_detail"

            },

            music_lyrics:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"あー、まあそれも分かります。甘いものばっかり食べたいわけでもないので。",
                next:"music_detail"

            },

            music_question:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"意外って何ですか。普通に食べますけど。",
                next:"music_detail"

            },

            // 外食や店選びについて

            music_detail:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"こういう店、気になっても行かないままになってることが多いんですよね。",

                choices:[

                    {
                        text:"分かる、調べるだけで満足しちゃう",
                        affection:3,
                        next:"music_repeat"
                    },

                    {
                        text:"気になったら行ってみればいいのに",
                        affection:1,
                        next:"music_bored"
                    },

                    {
                        text:"フェルトさんらしいね",
                        affection:1,
                        next:"music_personality"
                    }

                ]

            },

            music_repeat:{

                character:"felt_smile.png",

                speaker:"felt",
                text:"そうなんですよ。店の情報だけ保存して、そのまま忘れるんですよね。",
                next:"passage"

            },

            music_bored:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"まあ、わざわざ出かけるほどでもないかなと思っちゃうんですよ。",
                next:"passage"

            },

            music_personality:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"何ですか、それ。",
                next:"passage"

            },

            // 徐々に打ち解ける

            passage:{

                time:{
                    day:4,
                    hour:15,
                    minute:0
                },

                character:"felt_normal.png",

                speaker:"",
                text:"最初はぎこちなかった会話も、少しずつ途切れなくなってきた。",
                next:"conversation"

            },

            // 実際に会ってみた感想

            conversation:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"なんか、実際に会って話すのって変な感じですね。",

                choices:[

                    {
                        text:"でも思ってたより自然に話せてるね",
                        affection:3,
                        next:"daily_agree"
                    },

                    {
                        text:"やっぱり通話のほうが楽？",
                        affection:0,
                        next:"daily_hobby"
                    },

                    {
                        text:"まだ緊張してるんじゃない？笑",
                        affection:1,
                        next:"daily_tease"
                    }

                ]

            },

            daily_agree:{

                character:"felt_smile.png",

                speaker:"felt",
                text:"まあ、そうですね。会う前はもうちょっと気まずくなるかと思ってました。",
                next:"distance"

            },

            daily_hobby:{

                character:"felt_annoyed.png",

                speaker:"felt",
                text:"いや、別に今が嫌だって言ってるわけじゃないですけど。",
                next:"distance"

            },

            daily_tease:{

                character:"felt_annoyed.png",

                speaker:"felt",
                text:"もうそんなに緊張してないですけど！？",
                next:"distance"

            },

            distance:{

                character:"felt_normal.png",

                speaker:"",
                text:"最初に会ったときよりも、フェルトの声が少し大きくなっている。表情の変化も分かるようになってきた。",
                next:"impression"

            },

            impression:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"……何ですか？",

                choices:[

                    {
                        text:"フェルトさんと話すの楽しいなと思って",
                        affection:3,
                        next:"impression_happy"
                    },

                    {
                        text:"最初より声大きくなったね",
                        affection:1,
                        next:"impression_voice"
                    },

                    {
                        text:"フェルトさん、かわいいね",
                        affection:-3,
                        next:"impression_boundary"
                    }

                ]

            },

            impression_happy:{

                character:"felt_shy.png",

                speaker:"felt",
                text:"……ああ、そうですか。",
                next:"impression_after"

            },

            impression_voice:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"え、そうですか？ 自分では分からないですけど。",
                next:"impression_after"

            },

            impression_boundary:{

                character:"felt_annoyed.png",

                speaker:"felt",
                text:"気持ち悪い。",

                choices:[

                    {
                        text:"ごめんごめん",
                        affection:1,
                        next:"boundary_apology"
                    },

                    {
                        text:"冗談だよ",
                        affection:0,
                        next:"impression_after"
                    },

                    {
                        text:"でも本当にかわいいよ",
                        affection:-3,
                        next:"boundary_anger"
                    }

                ]

            },

            boundary_apology:{

                character:"felt_annoyed.png",

                speaker:"felt",
                text:"やめてくださいよ、そういうの。",
                next:"impression_after"

            },

            boundary_anger:{

                character:"felt_angry.png",

                speaker:"felt",
                text:"死ねっ！",
                next:"impression_after"

            },

            impression_after:{

                character:"felt_normal.png",

                speaker:"",
                text:"その後も、取り留めのない話を続けた。",
                next:"time_notice"

            },

            // 店を出る

            time_notice:{

                time:{
                    day:4,
                    hour:16,
                    minute:30
                },

                character:"felt_confused.png",

                speaker:"felt",
                text:"え、もうこんな時間なんですか。",

                choices:[

                    {
                        text:"結構長く話してたね",
                        affection:2,
                        next:"time_agree"
                    },

                    {
                        text:"そろそろ出ようか",
                        affection:1,
                        next:"leaving"
                    },

                    {
                        text:"まだ話し足りないな",
                        affection:0,
                        next:"time_more"
                    }

                ]

            },

            time_agree:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"そうですね。全然時間見てなかったです。",
                next:"leaving"

            },

            time_more:{

                character:"felt_annoyed.png",

                speaker:"felt",
                text:"いや、さすがにそろそろ出ましょうよ。",
                next:"leaving"

            },

            leaving:{

                location:"駅周辺",
                background:"street_evening.png",
                character:null,

                speaker:"",
                text:"会計を済ませ、店を出た。",
                next:"return_walk"

            },

            return_walk:{

                location:"駅周辺",
                background:"street_evening.png",
                character:"felt_normal.png",

                speaker:"",
                text:"日が傾き始めた通りを、駅に向かって歩いた。",
                next:"return_conversation"

            },

            return_conversation:{

                character:"felt_smile.png",

                speaker:"felt",
                text:"あの店、結構良かったですね。",

                choices:[

                    {
                        text:"また一緒に行こうよ",
                        affection:2,
                        next:"return_again"
                    },

                    {
                        text:"フェルトさんが選んだ店で正解だったね",
                        affection:3,
                        next:"return_praise"
                    },

                    {
                        text:"今度は別のお店も行ってみたいね",
                        affection:1,
                        next:"return_other"
                    }

                ]

            },

            return_again:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"まあ、機会があれば。",
                next:"station"

            },

            return_praise:{

                character:"felt_shy.png",

                speaker:"felt",
                text:"たまたま見つけただけですけどね。",
                next:"station"

            },

            return_other:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"あー、他にも気になってる店はありますね。",
                next:"station"

            },

            // 解散

            station:{

                location:"駅前",
                background:"station_evening.png",
                character:"felt_normal.png",

                speaker:"",
                text:"待ち合わせをした駅に戻ってきた。",
                next:"farewell"

            },

            farewell:{

                time:{
                    day:4,
                    hour:17,
                    minute:30
                },

                character:"felt_normal.png",

                speaker:"felt",
                text:"じゃあ、自分こっちなんで。",

                choices:[

                    {
                        text:"今日は楽しかったよ、またね！",
                        affection:3,
                        next:"farewell_happy"
                    },

                    {
                        text:"フェルトさん、お疲れ様！",
                        affection:2,
                        next:"farewell_normal"
                    },

                    {
                        text:"もう帰っちゃうの？",
                        affection:-1,
                        next:"farewell_more"
                    }

                ]

            },

            farewell_happy:{

                character:"felt_shy.png",

                speaker:"felt",
                text:"あ、はい。お疲れ様です。",
                next:"ending"

            },

            farewell_normal:{

                character:"felt_normal.png",

                speaker:"felt",
                text:"はい、お疲れ様です。",
                next:"ending"

            },

            farewell_more:{

                character:"felt_confused.png",

                speaker:"felt",
                text:"え、帰りますよ。",
                next:"ending"

            },

            ending:{

                background:"station_evening.png",
                character:null,

                speaker:"",
                text:"フェルトと別れ、帰路についた。",
                end:true

            }

        }

    }

};

[endscript]

[return]
