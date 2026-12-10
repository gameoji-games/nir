; NIR 共通通知管理
[iscript]
(function() {
    var kag = TYRANO.kag;
    if (kag.nirNotification) return;
    var bannerTimer = null;
    var banner = null;
    var bannerDismissing = null;

    // Shared notification sound. Audio is unlocked by a user gesture.
    var audioContext = null;
    function unlockSound() {
        if (!NIRAudio.enabled()) return;
        try {
            var Audio = window.AudioContext || window.webkitAudioContext;
            if (!Audio) return;
            if (!audioContext || audioContext.state === "closed") audioContext = new Audio();
            if (audioContext.state !== "running") {
                var result = audioContext.resume();
                if (result && result.catch) result.catch(function() {});
            }
        } catch(error) {}
    }
    document.addEventListener("touchend",unlockSound,true);
    document.addEventListener("click",unlockSound,true);
    document.addEventListener("keydown",unlockSound,true);
    function playNotification() {
        if (!NIRAudio.enabled() || !audioContext || audioContext.state !== "running") return;
        try {
            var now = audioContext.currentTime;
            [1046.50, 783.99].forEach(function(freq,i) {
                var start = now + i * 0.075;
                [1,2,3].forEach(function(harmonic) {
                    var osc = audioContext.createOscillator();
                    var gain = audioContext.createGain();
                    var duration = harmonic === 1 ? 0.16 : 0.065;
                    var peak = [0,0.095,0.016,0.004][harmonic] * (i === 1 ? 0.8 : 1);
                    osc.type = "sine";
                    osc.frequency.value = freq * harmonic;
                    gain.gain.setValueAtTime(0.0001,start);
                    gain.gain.exponentialRampToValueAtTime(peak,start+0.004);
                    gain.gain.exponentialRampToValueAtTime(peak*0.25,start+0.035);
                    gain.gain.exponentialRampToValueAtTime(0.0001,start+duration);
                    osc.connect(gain);
                    gain.connect(NIRAudio.notificationGain(audioContext));
                    osc.onended = function() { osc.disconnect(); gain.disconnect(); };
                    osc.start(start);
                    osc.stop(start+duration+0.01);
                });
            });
        } catch(error) { console.warn("NIR notification audio:",error); }
    }

    function clearBanner() {
        clearTimeout(bannerTimer);
        bannerTimer = null;
        if (banner) banner.remove();
        banner = null;
        bannerDismissing = null;
    }
    function restartBannerTimer(element) {
        if (!element || banner !== element || element.data("nirDismissing")) return;
        clearTimeout(bannerTimer);
        bannerTimer = null;
        if (element.data("nirHeld")) return;
        bannerTimer = setTimeout(function() { dismissBanner(element); },3000);
    }
    function dismissBanner(element, fadeOnly) {
        if (!element || banner !== element || element.data("nirDismissing")) return;
        element.data("nirDismissing",true);
        clearTimeout(bannerTimer);
        if (fadeOnly) {
            element.css({transition:"none",transform:"translateY(0)",opacity:0,pointerEvents:"none"});
        } else {
            element.css({transition:"transform 260ms ease-in, opacity 260ms ease-in",transform:"translateY(-150%)",opacity:0,pointerEvents:"none"});
        }
        bannerTimer = setTimeout(function() { if (banner === element) clearBanner(); },fadeOnly ? 0 : 280);
    }
    function bindBannerSwipe(element) {
        var node = element[0];
        var start = null;
        var suppressClick = false;
        var dismissing = false;
        function begin(x,y,id,kind) {
            if (banner !== element || start || dismissing || element.data("nirDismissing")) return;
            suppressClick = false;
            element.data("nirHeld",true);
            clearTimeout(bannerTimer);
            bannerTimer = null;
            start = {x:x,y:y,id:id,kind:kind,time:Date.now(),scale:node.getBoundingClientRect().width / 680 || 1};
            element.css("transition","none");
        }
        function move(x,y) {
            if (!start) return;
            var dy = y-start.y, dx = x-start.x;
            if (Math.abs(dy)>6 || Math.abs(dx)>6) suppressClick = true;
            if (start.dragging || (dy < -6 && Math.abs(dy)>Math.abs(dx))) {
                start.dragging = true;
                element.css("transform","translateY("+(Math.min(0,dy)/start.scale)+"px)");
            }
        }
        function finish(x,y,cancelled) {
            if (!start) return;
            var dy = y-start.y, dx = x-start.x;
            var elapsed = Math.max(1,Date.now()-start.time);
            start = null;
            element.data("nirHeld",false);
            if (!cancelled && Math.abs(dy)>Math.abs(dx) && (dy <= -75 || (dy <= -60 && -dy/elapsed >= 0.55))) {
                suppressClick = true;
                dismissing = true;
                dismissBanner(element);
            } else {
                if (cancelled || Math.abs(dy)>6 || Math.abs(dx)>6) suppressClick = true;
                if (!element.data("nirDismissing")) element.css({transition:"transform 140ms ease-out",transform:"translateY(0)"});
                restartBannerTimer(element);
            }
        }
        function touchById(list,id) {
            for (var i=0;i<list.length;i++) if (list[i].identifier === id) return list[i];
            return null;
        }
        element.css({touchAction:"none",userSelect:"none",webkitUserSelect:"none"});
        node.addEventListener("touchstart",function(e) {
            if ($(e.target).closest("[aria-label='通知を閉じる']").length || e.touches.length !== 1) return;
            var t=e.changedTouches[0];
            begin(t.clientX,t.clientY,t.identifier,"touch");
        },{passive:true});
        node.addEventListener("touchmove",function(e) {
            if (!start || start.kind !== "touch") return;
            var t=touchById(e.touches,start.id);
            if (!t) return;
            if (e.cancelable) e.preventDefault();
            move(t.clientX,t.clientY);
        },{passive:false});
        node.addEventListener("touchend",function(e) {
            if (!start || start.kind !== "touch") return;
            var t=touchById(e.changedTouches,start.id);
            if (!t) return;
            finish(t.clientX,t.clientY,false);
            if (suppressClick && e.cancelable) e.preventDefault();
        },{passive:false});
        node.addEventListener("touchcancel",function(e) {
            if (start && start.kind === "touch") finish(start.x,start.y,true);
        });
        element.on("pointerdown",function(e) {
            var p=e.originalEvent || e;
            if ($(e.target).closest("[aria-label='通知を閉じる']").length || p.pointerType === "touch" || p.isPrimary === false || (p.button != null && p.button !== 0)) return;
            begin(p.clientX,p.clientY,p.pointerId,"pointer");
        });
        element.on("pointermove",function(e) {
            var p=e.originalEvent || e;
            if (!start || start.kind !== "pointer" || start.id !== p.pointerId) return;
            if (Math.abs(p.clientY-start.y)>6 && node.setPointerCapture) {
                try { node.setPointerCapture(p.pointerId); } catch(error) {}
            }
            move(p.clientX,p.clientY);
        });
        element.on("pointerup pointercancel",function(e) {
            var p=e.originalEvent || e;
            if (!start || start.kind !== "pointer" || start.id !== p.pointerId) return;
            finish(p.clientX,p.clientY,e.type === "pointercancel");
        });
        element.on("pointerleave",function() {
            if (start && start.kind === "pointer" && (!node.hasPointerCapture || !node.hasPointerCapture(start.id))) finish(start.x,start.y,true);
        });
        node.addEventListener("click",function(e) {
            if (suppressClick || dismissing || element.data("nirDismissing")) { e.preventDefault(); e.stopImmediatePropagation(); }
        },true);
        return function() { return dismissing || element.data("nirDismissing"); };
    }
    function bannerRoot() {
        return $(".nir-home,.nir-explore,.nir-chat-page,.nir-notification-page,.nir-mypage,.nir-talk-page,.nir-profile-page").last();
    }
    function showBanner(id,message,type) {
        var root = bannerRoot();
        if (!root.length || !canReceive()) return;
        var f = state();
        var user = (f.characters || []).find(function(u) { return u.id === id; });
        if (!user) return;
        var kind = type || "dm";
        var same = banner && !(bannerDismissing && bannerDismissing()) && banner.closest("body").length && banner.parent()[0] === root[0] && banner.attr("data-sender") === id && banner.attr("data-kind") === kind;
        if (!same) {
            clearBanner();
            banner = $("<div>").addClass("nir-dm-banner").attr({"data-sender":id,"data-kind":kind}).css({
                position:"absolute",top:"18px",left:"20px",width:"680px",boxSizing:"border-box",zIndex:1000,
                background:"#293C54",border:"2px solid #466382",borderRadius:"22px",padding:"16px",color:"#EEEEEE",
                display:"flex",alignItems:"center",gap:"14px",pointerEvents:"auto",boxShadow:"0 6px 20px rgba(0,0,0,0.35)",fontFamily:"sans-serif"
            });
            var open = $("<button>").attr("type","button").css({display:"flex",alignItems:"center",gap:"14px",flex:1,minWidth:0,border:0,background:"transparent",color:"inherit",textAlign:"left",padding:0,cursor:"pointer",fontFamily:"inherit"});
            var avatar = $("<div>").css({width:"72px",height:"72px",borderRadius:"50%",overflow:"hidden",background:user.color || "#41516A",flexShrink:0});
            if (user.icon) avatar.append($("<img>").attr("src",user.icon).css({width:"100%",height:"100%",objectFit:"cover"}));
            else avatar.css({display:"flex",alignItems:"center",justifyContent:"center",fontSize:"30px"}).text(String(user.name || id).slice(0,1));
            var content = $("<div>").css({flex:1,minWidth:0});
            content.append($("<div>").css({fontSize:"18px",color:"#A5C7ED"}).text(kind === "dm" ? "新着メッセージ" : "新着通知"));
            content.append($("<div>").css({fontSize:"26px",fontWeight:"bold"}).text(user.name || id));
            content.append($("<div>").addClass("nir-dm-banner-text").css({fontSize:"23px",overflow:"hidden",textOverflow:"ellipsis",whiteSpace:"nowrap"}));
            open.append(avatar,content);
            open.on("click",function(e) {
                e.stopPropagation();
                if (!root.closest("body").length || !canReceive() || state() !== f) { clearBanner(); return; }
                if (kag.nirDM && !kag.nirDM.leaveForNotification()) return;
                clearBanner();
                if (kind === "dm") {
                    f.selected_user = id;
                    f.current_page = "chat";
                }
                kag.ftag.startTag("jump",{storage:kind === "dm" ? "talk.ks" : "notification.ks"});
            });
            var close = $("<button>").attr({type:"button","aria-label":"通知を閉じる"}).css({width:"44px",height:"44px",flexShrink:0,border:0,background:"transparent",color:"#A6B2C2",fontSize:"32px",cursor:"pointer"}).text("×");
            close.on("click",function(e) { e.preventDefault(); e.stopPropagation(); clearBanner(); });
            banner.append(open,close);
            root.append(banner);
            bannerDismissing = bindBannerSwipe(banner);
            banner.css({transform:"translateY(-110%)",opacity:0});
            var entering = banner;
            entering[0].getBoundingClientRect();
            requestAnimationFrame(function() {
                if (banner !== entering || (bannerDismissing && bannerDismissing())) return;
                entering.css({transition:"transform 260ms ease-out, opacity 260ms ease-out",transform:"translateY(0)",opacity:1});
            });
        }
        banner.find(".nir-dm-banner-text").text(message.text);
        restartBannerTimer(banner);
    }

    function state() { return kag.stat.f; }
    function canReceive() {
        return !!(state().game_started && ($(".nir-navigation,.nir-talk-page,.nir-profile-page").length > 0));
    }
    function isSocialNotification(n) {
        return !!n && !(n.type === "dm" || (/^felt_after_(first_call|meeting_(high|normal|low))_notification$/.test(String(n.id || "")) && /メッセージが届きました$/.test(String(n.body || ""))));
    }
    function refresh() {
        var count = (state().notifications || []).filter(function(n) { return isSocialNotification(n) && !n.read; }).length;
        var icon = $(".nir-navigation").last().find(".nir-nav-item[data-page='notification'] .nir-nav-icon");
        icon.find(".nir-unread-badge").remove();
        if (count) icon.css("position","relative").append($("<span>").addClass("nir-unread-badge").css({position:"absolute",top:"-4px",right:"8px",minWidth:"28px",height:"28px",padding:"0 6px",boxSizing:"border-box",borderRadius:"16px",background:"#D94747",color:"#FFFFFF",fontSize:"19px",fontWeight:"bold",lineHeight:"28px",textAlign:"center",pointerEvents:"none"}).text(count > 99 ? "99+" : String(count)));
    }
    function add(n) {
        if (!n || !n.id || !isSocialNotification(n)) return false;
        var f = state();
        if (!Array.isArray(f.notifications)) f.notifications = [];
        if (f.notifications.some(function(old) { return old.id === n.id; })) return false;
        f.notifications.push({id:n.id,user:n.user,body:n.body,time:n.time || "たった今",type:n.type || "social",read:false});
        refresh();
        var root = $(".nir-notification-page").last();
        var redraw = root.data("nirRefreshNotifications");
        if (typeof redraw === "function") redraw();
        if (canReceive()) {
            playNotification();
            showBanner(n.user,{text:n.body},"social");
        }
        return true;
    }
    // Pending deadlines live in the save state, not in a page closure.
    function scheduleFollowback(user) {
        if (!user || user.followbackEnabled !== true) return;
        if (!user.followed || user.followback) {
            delete user.followbackDue;
        } else if (!user.followbackDue) {
            user.followbackDue = Date.now() + 3000 + Math.floor(Math.random() * 5001);
        }
    }
    function processFollowbacks() {
        if (!canReceive()) return;
        var f = state();
        (f.characters || []).forEach(function(user) {
            if (f.kozin_user || !user.followbackDue) return;
            if (!user.followed || user.followback) {
                delete user.followbackDue;
                return;
            }
            if (Date.now() < user.followbackDue) return;
            delete user.followbackDue;
            user.followback = true;
            user.following = (Number(user.following) || 0) + 1;
            f.player_followers = f.characters.filter(function(u) { return u.followback === true; }).length;
            if (f.selected_user === user.id) {
                $(".nir-profile-page").last().find(".nir-following-count").text(user.following);
            }
            $(".nir-mypage").last().find(".nir-my-follower-count").text(f.player_followers);
            add({id:user.id+"_followback",user:user.id,body:user.name+"があなたをフォローしました",type:"social",time:"たった今"});
            if(kag.nirSave) kag.nirSave.autosave("follow");
        });
    }
    setInterval(processFollowbacks, 250);
    kag.nirNotification = {scheduleFollowback:scheduleFollowback,play:playNotification,unlock:unlockSound,clear:clearBanner,showDM:function(id,message) { showBanner(id,message,"dm"); },add:add,refresh:refresh,isSocial:isSocialNotification};
})();
[endscript]
[return]
