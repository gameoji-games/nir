; KOZIN direct conversation entry (legacy entry point retained)
[if exp="f.kozin_user"]
[eval exp="f.selected_user = f.kozin_user"]
[jump storage="talk.ks"]
[else]
[jump storage="home.ks"]
[endif]
[s]
