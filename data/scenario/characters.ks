; NIR 人物定義と保存状態の同期
[call storage="character_data.ks"]
[iscript]
(function() {
    var state = TYRANO.kag.stat.f;
    var definitions = TYRANO.kag.nirCharacterData.definitions;
    var initialPosts = TYRANO.kag.nirCharacterData.posts;
    // Moka is on hold; keep her seed data above for later reactivation.
    var retired = ["sora", "shiro", "yuu", "mizu", "kuro"];
    function inactive(id) { return retired.indexOf(id) !== -1; }
    definitions = definitions.filter(function(user) { return !inactive(user.id); });
    initialPosts = initialPosts.filter(function(post) { return !inactive(post.user); });
    if (Array.isArray(state.characters)) state.characters = state.characters.filter(function(user) { return !inactive(user.id); });
    var removedPosts = [];
    if (Array.isArray(state.posts)) state.posts = state.posts.filter(function(post) {
        if (!inactive(post.user)) return true;
        removedPosts.push(post.id); return false;
    });
    if (state.likes) removedPosts.forEach(function(id) { delete state.likes[id]; });
    if (Array.isArray(state.notifications)) state.notifications = state.notifications.filter(function(n) { return !inactive(n.user); });
    function cleanKeys(map) {
        if (!map) return;
        Object.keys(map).forEach(function(key) {
            if (retired.some(function(id) { return key === id || key.indexOf(id + "_") === 0; })) delete map[key];
        });
    }
    cleanKeys(state.conversations);
    cleanKeys(state.call_progress);
    cleanKeys(state.realworld_progress);
    if (state.story) { cleanKeys(state.story.routes); cleanKeys(state.story.completedEvents); }
    if (inactive(state.selected_user)) state.selected_user = "felt";
    var hadPosts = Array.isArray(state.posts);
    if (!Array.isArray(state.characters)) state.characters = [];
    if (!hadPosts) state.posts = [];
    var added = Object.create(null);
    definitions.forEach(function(def) {
        var user = state.characters.find(function(c) { return c.id === def.id; });
        if (!user) {
            user = Object.assign({}, def);
            state.characters.push(user);
            added[def.id] = true;
        } else {
            Object.keys(def).forEach(function(key) {
                if (["followed", "affection", "progress", "following", "followers"].indexOf(key) !== -1) {
                    if (typeof user[key] === "undefined") user[key] = def[key];
                } else {
                    user[key] = def[key];
                }
            });
        }
    });
    state.player_followers = state.characters.filter(function(user) { return user.followback === true; }).length;
    initialPosts.forEach(function(post) {
        if ((!hadPosts || added[post.user] || post.id === "zex_enemy_invite") && !state.posts.some(function(p) { return p.id === post.id; })) {
            state.posts.push(Object.assign({}, post));
        }
    });
    initialPosts.forEach(function(seed){var post=state.posts.find(function(p){return p.id===seed.id;});if(post){post.baseComments=seed.baseComments;post.baseLikes=seed.baseLikes;if(seed.id==="felt_post2"||seed.id==="yusuke_post1")post.body=seed.body;}});
    if (!state.conversations) state.conversations = {};
})();
[endscript]
[return]
