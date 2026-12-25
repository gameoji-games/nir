; NIR ユウスケ専用・オリジナル格闘ミニゲーム
[iscript]
TYRANO.kag.nirYusukeFight = function(page, onFinish, onSave) {
    var root=document.createElement('div');
    root.className='nir-yusuke-fight';
    root.style.cssText='position:absolute;inset:0;z-index:210;background:#14191f;display:flex;flex-direction:column;align-items:center;justify-content:center;gap:15px;padding:112px 30px calc(52px + env(safe-area-inset-bottom,0px));box-sizing:border-box;color:#f8ead3;touch-action:manipulation;-webkit-user-select:none;user-select:none;-webkit-touch-callout:none;overflow:hidden;font-family:monospace';
    root.innerHTML='<div style="font-size:34px;letter-spacing:5px;font-weight:bold;color:#f9ba65">COASTAL CLASH</div><div style="display:flex;justify-content:space-between;width:100%;font-size:23px"><span>1P <b data-f="scoreP">0</b></span><span data-f="round">ROUND 1</span><span>2P <b data-f="scoreE">0</b></span></div><div style="font-size:25px" data-f="clock">45</div><div style="display:flex;gap:10px;width:100%"><div style="width:50%;background:#38252c;border:2px solid #9d8460;height:20px"><div data-f="pbar" style="height:100%;background:#f5c764;width:100%"></div></div><div style="width:50%;background:#38252c;border:2px solid #9d8460;height:20px"><div data-f="ebar" style="height:100%;background:#ed765d;width:100%;float:right"></div></div></div><div style="position:relative;width:100%;max-width:660px;flex-shrink:0"><canvas width="320" height="176" style="display:block;width:100%;height:auto;box-sizing:border-box;image-rendering:pixelated;border:3px solid #9d8460;background:#2b3442"></canvas><button data-f="start" type="button" style="position:absolute;left:50%;top:50%;transform:translate(-50%,-50%);background:#147a58;color:#fff;border:3px solid #b1efc6;box-shadow:0 5px 0 #0b4737,0 9px 20px #0009;padding:26px 12px;width:68%;font-size:34px;font-weight:bold;border-radius:10px"><span>スタートボタン</span></button></div><div data-f="message" style="text-align:center;height:66px;flex-shrink:0;box-sizing:border-box;padding-top:5px;font-size:24px;line-height:1.4;width:100%">左右で移動／停止。ジャンプは移動方向へ。<br>空中でキックするとジャンプキック。</div><div data-f="keys" style="display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1fr) 18px minmax(0,1fr) minmax(0,1fr);grid-template-rows:108px 128px;gap:12px;width:100%;flex-shrink:0"></div><div style="position:absolute;top:24px;right:30px;display:flex;gap:10px;justify-content:flex-end;align-items:center"><button data-f="save" type="button" style="border:1px solid #746d64;background:#262b35;color:#eee;padding:12px 18px;font-size:22px;border-radius:6px">セーブ・ロード</button><button data-f="audio" type="button" style="border:1px solid #746d64;background:#262b35;color:#eee;padding:12px 18px;font-size:22px;border-radius:6px">音声設定</button></div>';
    root.querySelectorAll("*").forEach(function(el){el.style.webkitUserSelect="none";el.style.userSelect="none";el.style.webkitTouchCallout="none";});
    ["contextmenu","selectstart","dragstart"].forEach(function(type){root.addEventListener(type,function(e){e.preventDefault();});});
    page.appendChild(root);
    var q=function(key){return root.querySelector('[data-f="'+key+'"]');};
    var canvas=root.querySelector('canvas'), ctx=canvas.getContext('2d');
    ctx.imageSmoothingEnabled=false;
    var buttons={}, keys=q('keys');
    [['left','◀'],['guard','ガード'],['right','▶'],['jump','ジャンプ'],['punch','パンチ'],['kick','キック']].forEach(function(spec){
        var b=document.createElement('button');b.type='button';b.textContent=spec[1];b.style.cssText='min-height:0;min-width:0;padding:0 4px;box-sizing:border-box;background:#313d4d;color:#fff;border:2px solid #9d8460;font-size:29px;font-weight:bold;border-radius:8px;touch-action:none;-webkit-user-select:none;user-select:none;-webkit-touch-callout:none;-webkit-tap-highlight-color:transparent';b.disabled=true;
        var placement={jump:['1 / 3','1'],left:['1','2'],right:['2','2'],guard:['4 / 6','1'],punch:['4','2'],kick:['5','2']}[spec[0]];
        b.style.gridColumn=placement[0];b.style.gridRow=placement[1];
        if(spec[0]==='left'||spec[0]==='right')b.style.fontSize='38px';
        b.addEventListener('pointerdown',function(){if(!b.disabled)b.style.filter='brightness(1.4)';});
        ['pointerup','pointercancel','pointerleave','lostpointercapture'].forEach(function(event){b.addEventListener(event,function(){b.style.filter='';});});
        if(spec[0]==='left'||spec[0]==='right'){
            b.style.touchAction='none';
            b.addEventListener('pointerdown',function(e){
                if(b.disabled||e.button!==0)return;
                e.preventDefault();e.stopPropagation();
                startMove(spec[0]);
            });
            b.addEventListener('contextmenu',function(e){e.preventDefault();});
            // Pointerdown toggles the direction; keyboard/AT activation uses the same toggle.
            b.addEventListener('click',function(e){e.stopPropagation();if(e.detail===0&&!b.disabled)action(spec[0]);});
        }else if(spec[0]==='guard'){
            b.addEventListener('pointerdown',function(e){if(!b.disabled&&e.button===0){e.preventDefault();e.stopPropagation();action('guard');}});
            b.addEventListener('click',function(e){e.stopPropagation();if(e.detail===0&&!b.disabled)action('guard');});
        }else {
            b.addEventListener('pointerdown',function(e){if(!b.disabled&&e.button===0){e.preventDefault();e.stopPropagation();action(spec[0]);}});
            b.addEventListener('click',function(e){e.stopPropagation();if(e.detail===0&&!b.disabled)action(spec[0]);});
        }
        keys.appendChild(b);buttons[spec[0]]=b;
    });
    var fighter=function(x,color){return {x:x,hp:100,color:color,face:1,cd:0,stun:0,pose:'idle',poseTime:0,guard:false,guardPending:false,velocity:0,walkPhase:0,stepRemaining:0,stepDir:0,airborne:false,height:0,vy:0,jumpDir:0,airKick:0,airHit:false,aiKick:false};};
    var a=fighter(70,'#58b8cc'), b=fighter(250,'#c95b48');b.face=-1;
    var mode='ready',time=45,ai=.5,raf=0,prev=0,ko=0,result='',strike=null,flash=0,disposed=false,round=1,scoreP=0,scoreE=0,roundResult='',transition=0,moveInput=null,keyboard=function(e){
        if(mode!=='play'||root.querySelector('button:focus')&&e.key===' ')return;
        var k={ArrowLeft:'left',ArrowRight:'right',z:'punch',x:'kick',c:'guard',ArrowUp:'jump'}[e.key];
        if(!k)return;
        e.preventDefault();e.stopPropagation();
        if(e.repeat)return;
        if(k==='left'||k==='right')startMove(k);
        else action(k);
    };
    function cancelInput(){stopMove();}
    document.addEventListener('keydown',keyboard,true);
    document.addEventListener('visibilitychange',cancelInput);
    window.addEventListener('blur',cancelInput);
    var clamp=function(v,l,h){return Math.max(l,Math.min(h,v));};
    function sfx(name){if(window.NIRAudio)NIRAudio.world(name,'operation');}
    function setControls(on){if(!on)stopMove();Object.keys(buttons).forEach(function(k){buttons[k].disabled=!on;buttons[k].style.filter='';});}
    function show(text){q('message').textContent=text;}
    function resetFacing(){a.face=b.x>=a.x?1:-1;b.face=-a.face;}
    function jump(f,dir){
        if(f.airborne||f.stun>0||f.cd>.35||mode!=='play')return false;
        f.airborne=true;f.height=0;f.vy=185;f.jumpDir=dir;
        f.guard=false;f.guardPending=false;f.stepRemaining=0;
        f.airKick=0;f.airHit=false;f.aiKick=false;f.pose='jump';f.poseTime=0;
        return true;
    }
    function advanceJump(f,target,dt){
        if(!f.airborne||dt<=0)return;
        var next=clamp(f.x+f.jumpDir*105*dt,48,272);
        if(f.x<target.x)next=Math.min(next,target.x-29);
        else next=Math.max(next,target.x+29);
        f.x=clamp(next,48,272);
        f.height+=f.vy*dt-235*dt*dt;f.vy-=470*dt;
        if(f.height<=0&&f.vy<0){
            f.height=0;f.vy=0;f.airborne=false;f.jumpDir=0;f.airKick=0;f.aiKick=false;
            if(f.pose!=='fall'&&f.pose!=='hit'){f.pose='idle';f.poseTime=0;}
        }
    }
    function attack(attacker,target,kind) {
        if(attacker.cd>0||attacker.stun>0)return;
        if(attacker.airborne){
            if(kind!=='kick'||attacker.airHit||attacker.airKick>0)return;
            attacker.airKick=.38;attacker.cd=.95;attacker.airHit=false;
            attacker.pose='jumpkick';attacker.poseTime=.38;
            sfx('fight_swing');
            tryAirHit(attacker,target);return;
        }
        attacker.guard=false;attacker.guardPending=false;attacker.pose=kind;attacker.poseTime=kind==='kick'?.36:.22;
        attacker.cd=kind==='kick'?.95:.50;
        var reach=kind==='kick'?58:43;
        if(Math.abs(attacker.x-target.x)>reach||Math.abs(attacker.height-target.height)>23){sfx('fight_swing');return;}
        applyHit(attacker,target,kind);
    }
    function tryAirHit(attacker,target){
        if(!attacker.airborne||attacker.airKick<=0||attacker.height<5||attacker.airHit||attacker.stun>0||mode!=='play')return;
        if(Math.abs(attacker.x-target.x)>60||Math.abs(attacker.height-target.height)>34)return;
        attacker.airHit=true;applyHit(attacker,target,'kick');
    }
    function applyHit(attacker,target,kind){
        var blocked=target.guard, amount=kind==='kick'?22:12;
        target.hp=Math.max(0,target.hp-(blocked?Math.ceil(amount*.25):amount));
        target.guard=target===a&&blocked;target.pose=blocked?'guard':'hit';target.poseTime=blocked?.20:.30;
        target.stepRemaining=0;target.airKick=0;target.aiKick=false;target.jumpDir=0;target.stun=blocked?.10:.28;target.x=clamp(target.x+attacker.face*(blocked?4:11),48,272);flash=.10;
        sfx(blocked?'fight_block':kind==='kick'?'fight_kick':'fight_punch');
        if(target.hp===0){
            mode='ko';ko=1.15;result=target===b?'win':'lose';target.pose='fall';target.poseTime=2;target.velocity=attacker.face*95;
            strike=null;setControls(false);sfx('fight_ko');
        }
    }
    function canGuard(){return !a.airborne&&a.stun<=0&&!(a.poseTime>0&&(a.pose==='punch'||a.pose==='kick'));}
    function activateGuard(){a.guardPending=false;a.guard=true;a.pose='guard';a.poseTime=0;}
    function stopMove(){
        if(moveInput){buttons[moveInput.direction].style.filter='';moveInput=null;}
        if(a.pose==='walk'){a.pose='idle';a.poseTime=0;}
    }
    // Advance the stride by actual distance moved, not render time. A blocked
    // fighter stands still, and walking backwards runs the cycle in reverse.
    function walkTo(f,next){
        var delta=next-f.x;
        if(Math.abs(delta)<=.001){if(f.pose==='walk'){f.pose='idle';f.poseTime=0;}return 0;}
        f.x=next;
        f.walkPhase=(f.walkPhase+delta*f.face*Math.PI/16)%(Math.PI*2);
        f.pose='walk';f.poseTime=.16;
        return Math.abs(delta);
    }
    function moveBy(direction,distance){
        if(mode!=='play'||a.airborne||a.stun>0||a.cd>.35||distance<=0)return;
        a.guard=false;a.guardPending=false;
        var desired=clamp(a.x+(direction==='left'?-distance:distance),48,272);
        if((a.x<b.x&&desired>b.x-29)||(a.x>b.x&&desired<b.x+29))desired=b.x+(a.x<b.x?-29:29);
        var next=clamp(desired,48,272);
        walkTo(a,next);
        resetFacing();
    }
    function startMove(direction){
        if(mode!=='play')return;
        // Same direction toggles off, opposite direction switches immediately.
        var same=moveInput&&moveInput.direction===direction;
        stopMove();
        if(same){render();return;}
        moveInput={direction:direction};
        buttons[direction].style.filter='brightness(1.4)';
        moveBy(direction,10);
        render();
    }
    function action(which){
        if(mode!=='play')return;
        if(which==='left'||which==='right'){startMove(which);return;}
        if(which==='jump'){
            jump(a,moveInput?(moveInput.direction==='left'?-1:1):0);render();return;
        }
        stopMove();
        if(which==='guard'){
            if(a.guard||a.guardPending){a.guard=false;a.guardPending=false;if(a.pose==='guard'&&a.stun<=0)a.pose='idle';}
            else if(canGuard())activateGuard();
            else a.guardPending=true;
            render();return;
        }
        if(a.stun>0)return;
        attack(a,b,which);
        resetFacing();render();
    }
    function beginRound(){
        stopMove();
        a=fighter(70,'#58b8cc');b=fighter(250,'#c95b48');b.face=-1;
        time=45;ai=.5;ko=0;strike=null;flash=0;result='';roundResult='';
        mode='play';show('ROUND '+round+' — FIGHT!');setControls(true);
    }
    function finishRound(r){
        if(mode!=='play'&&mode!=='ko')return;
        roundResult=r;
        if(r==='win')scoreP++;
        if(r==='lose')scoreE++;
        mode='round_end';transition=1.6;setControls(false);strike=null;
        show(r==='win'?'ROUND WIN':r==='lose'?'ROUND LOSE':'ROUND DRAW');
    }
    function finishMatch(){
        result=scoreP===scoreE?'draw':scoreP>scoreE?'win':'lose';
        mode='match_end';transition=2.0;setControls(false);
        show(result==='win'?'YOU WIN!':result==='lose'?'YOU LOSE':'DRAW');
    }
    function cleanup(){
        if(disposed)return;disposed=true;stopMove();cancelAnimationFrame(raf);
        document.removeEventListener('keydown',keyboard,true);
        document.removeEventListener('visibilitychange',cancelInput);
        window.removeEventListener('blur',cancelInput);
        root.remove();NIRAudio.scene(null,null,null);NIRAudio.stopOperations();
    }
    if(typeof onSave!=='function')q('save').style.display='none';
    q('save').addEventListener('click',function(e){
        e.stopPropagation();
        if(mode!=='ready'||disposed||typeof onSave!=='function')return;
        NIRAudio.short('tap');cleanup();onSave();
    });
    q('audio').addEventListener('click',function(e){e.stopPropagation();stopMove();NIRAudio.open();});
    q('start').addEventListener('click',function(e){
        e.stopPropagation();
        if(mode==='ready'){prev=0;q('start').style.opacity='1';q('start').style.display='none';q('save').style.display='none';beginRound();NIRAudio.scene(page,'arcade_fight',[]);}
    });
    function rect(x,y,w,h,color){ctx.fillStyle=color;ctx.fillRect(Math.round(x),Math.round(y),Math.round(w),Math.round(h));}
    function walkLeg(hip,foot,lift,bob,dark,outline){
        var toeY=-2+bob-lift;
        var knee=Math.round((hip+foot)/2);
        // Pixel stair-step joints: hip -> knee -> ankle, with a single shoe.
        var kneeY=Math.min(-5+bob, toeY-3);
        rect(Math.min(hip,knee)-3,-10,Math.abs(hip-knee)+6,kneeY+11,dark);
        rect(Math.min(knee,foot)-3,kneeY-1,Math.abs(knee-foot)+6,Math.max(2,toeY-kneeY+2),dark);
        rect(foot-4,toeY,10,4,outline);
    }
    function drawFighter(f){
        var x=Math.round(f.x), y=136-Math.round(f.height), facing=f.face;
        ctx.save();ctx.translate(x,y);
        if(f.pose==='fall'){ctx.translate(0,-8);ctx.rotate(facing<0?Math.PI/2:-Math.PI/2);}
        ctx.scale(facing,1);
        var walking=f.pose==='walk', airborne=f.airborne&&f.pose!=='fall';
        var swing=walking?Math.sin(f.walkPhase):0,bob=walking?Math.round(Math.abs(swing)*2):0;
        if(bob)ctx.translate(0,-bob);
        var skin='#f0be93',outline='#1b2028', body=f.color,mid='#203444';
        if(f.pose==='hit'&&flash>0)body='#f9f0cd';
        // Pixel silhouette, blocky hand-painted original fighters.
        rect(-9,-45,18,17,outline);rect(-7,-44,14,13,skin);rect(-8,-47,16,5,outline);rect(2,-40,3,2,outline);
        rect(-10,-30,20,22,outline);rect(-8,-29,16,19,body);
        // The forward leg supports the fighter. During a kick the rear leg is
        // drawn in its striking position INSTEAD of its standing position.
        if(airborne){
            // Airborne silhouette: one bent support leg, one tucked or extended leg.
            // Both shoes use the same dark outline as the standing sprite.
            rect(-8,-11,10,8,mid);rect(-11,-7,8,8,mid);rect(-14,-1,10,4,outline);
            if(f.pose==='jumpkick'&&f.airKick>.12){
                rect(0,-12,14,9,outline);rect(1,-11,12,7,mid);
                rect(11,-16,23,8,outline);rect(12,-15,20,6,mid);rect(30,-17,8,10,outline);
            }else{
                rect(1,-11,12,7,mid);rect(8,-6,7,8,mid);rect(8,0,10,4,outline);
            }
        }else if(walking){
            // Opposite stride phases, one supporting foot at ground level.
            walkLeg(-5,-6+Math.round(swing*7),Math.round(Math.max(0,swing)*4),bob,'#192a37',outline);
            walkLeg(5,6-Math.round(swing*7),Math.round(Math.max(0,-swing)*4),bob,mid,outline);
        }else{
            rect(2,-9,8,9,mid);rect(2,-2,11,4,outline);
        }
        if(!airborne&&f.pose==='kick'){
            if(f.poseTime>.13){
                // Rear hip swings forward: bent thigh leads into extended shin.
                rect(-9,-12,15,8,outline);rect(-7,-11,13,6,mid);
                rect(3,-16,26,9,outline);rect(4,-15,24,7,mid);rect(25,-17,8,10,outline);
            }else{
                // Retract the same rear leg before restoring the normal stance.
                rect(-9,-12,14,8,outline);rect(-7,-11,12,6,mid);
                rect(0,-10,8,7,outline);rect(1,-9,6,5,mid);rect(-3,-6,9,4,outline);
            }
        }else if(!walking&&!airborne){
            rect(-9,-9,8,9,mid);rect(-11,-2,10,4,outline);
        }
        if(airborne){
            if(f.pose==='jumpkick'){rect(-17,-29,10,8,outline);rect(-16,-28,8,6,skin);rect(8,-30,9,12,outline);rect(10,-29,6,8,skin);}
            else {rect(-13,-34,8,13,outline);rect(-12,-33,6,8,skin);rect(8,-35,8,16,outline);rect(9,-34,6,11,skin);}
        }else if(walking){
            // Arms counter the opposite leg with a small retro pixel swing.
            var arm=Math.round(swing*4);
            rect(-14-arm,-27,8,13,outline);rect(-13-arm,-25,6,9,skin);
            rect(8+arm,-26,11,8,outline);rect(10+arm,-25,7,6,skin);
        }else if(f.pose==='kick'){rect(-12,-27,8,10,skin);}
        else if(f.pose==='punch'){rect(5,-29,27,8,outline);rect(6,-27,24,5,body);rect(27,-29,8,8,skin);rect(-14,-25,8,10,skin);}
        else if(f.guard||f.pose==='guard'){
            // Two bare forearms, the farther one slightly lower. No shirt-coloured patch.
            rect(11,-33,9,16,outline);rect(12,-32,7,13,skin);
            rect(5,-39,10,21,outline);rect(6,-37,8,17,skin);
        }
        else {rect(-14,-27,8,13,outline);rect(-13,-25,6,9,skin);rect(8,-26,14,8,outline);rect(11,-25,8,6,skin);}
        if(strike&&strike.actor===f){rect(-13,-51,27,2,'#f8a64c');}
        ctx.restore();
    }
    function render(){
        var g=ctx.createLinearGradient(0,0,0,176);g.addColorStop(0,'#172638');g.addColorStop(.8,'#657081');ctx.fillStyle=g;ctx.fillRect(0,0,320,176);
        for(var i=0;i<10;i++){var x=i*37;rect(x,60+i%3*9,34,60-i%3*9,'#303e4c');for(var j=0;j<3;j++)rect(x+5+j*9,78+i%3*7,4,7,i%2?'#e2b16c':'#758797');}
        rect(0,123,320,6,'#986b57');rect(0,129,320,47,'#595763');rect(0,139,320,3,'#a18b77');
        for(var k=0;k<320;k+=24)rect(k,161,19,2,'#46434c');
        drawFighter(a);drawFighter(b);
        if(mode==='ko'||mode==='round_end'||mode==='match_end'){var r=mode==='round_end'?roundResult:result;ctx.fillStyle='#f4d6a0';ctx.font='bold 23px monospace';ctx.textAlign='center';ctx.fillText(mode==='ko'?'K.O.':r==='win'?'WIN':r==='lose'?'LOSE':'DRAW',160,28);}
        q('clock').textContent=Math.ceil(time);q('round').textContent='ROUND '+round;q('scoreP').textContent=scoreP;q('scoreE').textContent=scoreE;
        q('pbar').style.width=a.hp+'%';q('ebar').style.width=b.hp+'%';
        buttons.left.style.background=moveInput&&moveInput.direction==='left'?'#735833':'#313d4d';
        buttons.right.style.background=moveInput&&moveInput.direction==='right'?'#735833':'#313d4d';
        buttons.guard.style.background=a.guard?'#967338':a.guardPending?'#735833':'#313d4d';
        buttons.guard.textContent=a.guardPending?'ガード予約':'ガード';
        buttons.punch.style.background=a.pose==='punch'&&a.poseTime>0?'#735833':'#313d4d';
        buttons.jump.style.background=a.airborne?'#735833':'#313d4d';
        buttons.kick.style.background=(a.pose==='kick'||a.pose==='jumpkick')&&a.poseTime>0?'#735833':'#313d4d';
        var waiting=mode==='play'&&(a.cd>0||a.stun>0);
        buttons.punch.style.opacity=a.pose==='punch'&&a.poseTime>0?'1':waiting?'.65':'';
        buttons.kick.style.opacity=(a.pose==='kick'||a.pose==='jumpkick')&&a.poseTime>0?'1':waiting?'.65':'';
        // Receive other button presses during cooldown so automatic movement can be cancelled.
        // attack() still rejects attacks during cooldown or stun.
        if(mode==='play'){buttons.punch.disabled=false;buttons.kick.disabled=false;buttons.guard.disabled=false;}
    }
    function tick(ts){
        if(disposed)return;
        if(!root.isConnected){cleanup();return;}
        var dt=prev?Math.min(.05,(ts-prev)/1000):0;prev=ts;
        if(document.hidden||document.querySelector('#nir-audio-settings')){stopMove();dt=0;}
        // Animate the whole start button via the existing game loop, independent of Web Animations support.
        // 2-second cycle, steadily dimming and brightening; the hit target remains available.
        if(mode==='ready'){
            q('start').style.opacity=String(.22+.78*(.5+.5*Math.cos(ts*Math.PI/1000)));
        }
        if(mode==='play'){
            time=Math.max(0,time-dt);flash=Math.max(0,flash-dt);
            [a,b].forEach(function(f){f.cd=Math.max(0,f.cd-dt);f.stun=Math.max(0,f.stun-dt);f.poseTime=Math.max(0,f.poseTime-dt);if(!f.poseTime)f.pose=f.airborne?'jump':'idle';});
            advanceJump(a,b,dt);advanceJump(b,a,dt);
            if(a.airKick>0){tryAirHit(a,b);a.airKick=Math.max(0,a.airKick-dt);}
            if(b.airKick>0){tryAirHit(b,a);b.airKick=Math.max(0,b.airKick-dt);}
            if(mode!=='play'){render();raf=requestAnimationFrame(tick);return;}
            if(b.airborne&&b.aiKick&&b.height>12&&Math.abs(a.x-b.x)<65){b.aiKick=false;attack(b,a,'kick');}
            if(a.guardPending&&canGuard())activateGuard();
            if(moveInput&&dt>0)moveBy(moveInput.direction,110*dt);
            if(!b.airborne&&b.stepRemaining>0&&dt>0){
                if(b.stun>0||b.cd>0){b.stepRemaining=0;}
                else{
                    var amount=Math.min(b.stepRemaining,(15/.18)*dt);
                    var allowed=Math.max(0,(a.x-b.x)*b.stepDir-29);
                    var moved=walkTo(b,clamp(b.x+b.stepDir*Math.min(amount,allowed),48,272));
                    b.stepRemaining=Math.max(0,b.stepRemaining-moved);
                    if(moved+.001<amount||b.stepRemaining<.001){b.stepRemaining=0;if(b.pose==='walk'){b.pose='idle';b.poseTime=0;}}
                }
            }
            if(strike){strike.wait-=dt;if(strike.wait<=0){var k=strike.kind;strike=null;attack(b,a,k);ai=.45;}}
            else if(!b.airborne&&b.stun<=0&&b.cd<=0){
                ai-=dt;
                if(ai<=0){
                    var gap=Math.abs(a.x-b.x);
                    if(gap>47&&gap<85&&Math.random()<.18&&jump(b,b.face)){b.aiKick=true;ai=.45;}
                    else if(gap>47){b.stepDir=b.face;b.stepRemaining=Math.min(15,gap-32);ai=.23;}
                    else if(Math.random()<.16){b.guard=true;b.pose='guard';ai=.45;}
                    else {b.guard=false;strike={actor:b,kind:Math.random()<.45?'kick':'punch',wait:.35};b.pose='guard';b.poseTime=.35;show('相手が攻撃を構えた！');}
                }
            }
            resetFacing();
            if(time===0&&mode==='play')finishRound(a.hp===b.hp?'draw':a.hp>b.hp?'win':'lose');
        }else if(mode==='ko'){
            ko-=dt;var fallen=result==='win'?b:a;
            var standing=fallen===a?b:a;
            advanceJump(standing,fallen,dt);advanceJump(fallen,standing,dt);
            standing.poseTime=Math.max(0,standing.poseTime-dt);
            if(!standing.poseTime)standing.pose=standing.airborne?'jump':'idle';
            fallen.x=clamp(fallen.x+fallen.velocity*dt,48,272);
            fallen.velocity*=Math.pow(.38,dt);if(ko<=0)finishRound(result);
        }else if(mode==='round_end'){
            advanceJump(a,b,dt);advanceJump(b,a,dt);
            [a,b].forEach(function(f){if(f.pose!=='fall'){f.poseTime=Math.max(0,f.poseTime-dt);if(!f.poseTime)f.pose=f.airborne?'jump':'idle';}});
            transition-=dt;
            if(transition<=0){if(scoreP>=2||scoreE>=2||round>=3)finishMatch();else{round++;beginRound();}}
        }else if(mode==='match_end'){
            transition-=dt;
            if(transition<=0){var finalResult=result;cleanup();onFinish(finalResult);return;}
        }
        render();raf=requestAnimationFrame(tick);
    }
    render();raf=requestAnimationFrame(tick);
};
[endscript]
[return]
