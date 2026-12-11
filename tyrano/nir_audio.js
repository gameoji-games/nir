(function(){
var key='nir.audio.v1', prefs={}, tracks=new Map(), gains=new Map();
try{prefs=JSON.parse(localStorage.getItem(key)||'{}')||{};}catch(e){}

function makeAudio(url){
 if(!window.Howl||!window.Howler||!Howler.usingWebAudio)return new Audio(url);
 var h=null,id=null,paused=true,dead=false,base=1,loop=false,seek=0,events=[];
 var a={_nirHowl:true,addEventListener:function(name,fn){if(name==='ended')events.push(fn);},
 play:function(){if(dead||!paused)return Promise.resolve();paused=false;
 if(!h){h=new Howl({src:[url],html5:false,loop:loop,volume:base,preload:true,
 onend:function(){if(loop||dead)return;paused=true;events.slice().forEach(function(fn){fn();});},
 onloaderror:function(){paused=true;},onplayerror:function(){paused=true;}});}
 if(id===null){id=h.play();if(seek)h.seek(seek,id);}else h.play(id);return Promise.resolve();},
 pause:function(){paused=true;if(h&&id!==null)h.pause(id);},
 dispose:function(){dead=true;paused=true;if(h)h.unload();h=null;id=null;}};
 Object.defineProperties(a,{paused:{get:function(){return paused;}},loop:{get:function(){return loop;},set:function(v){loop=!!v;if(h)h.loop(loop);}},volume:{get:function(){return base;},set:function(v){base=v;if(h)h.volume(v);}},currentTime:{get:function(){return h&&id!==null?h.seek(id):seek;},set:function(v){seek=v;if(h&&id!==null)h.seek(v,id);}}});return a;
}
function drop(a){tracks.delete(a);if(a&&a.dispose)a.dispose();}
function unlock(){if(window.Howler&&Howler.ctx&&Howler.ctx.state!=='running'){var p=Howler.ctx.resume();if(p&&p.catch)p.catch(function(){});}}
['touchend','pointerup','click','keydown'].forEach(function(ev){document.addEventListener(ev,unlock,true);});

function state(){return window.TYRANO && TYRANO.kag && TYRANO.kag.stat.f;}
function enabled(){return typeof prefs.enabled==='boolean'?prefs.enabled:!(state()&&state().notification_sound_enabled===false);}
function operationEnabled(){return prefs.operation!==false;}
function bgmEnabled(){return prefs.bgm!==false;}
function volume(){return typeof prefs.volume==='number'?Math.max(0,Math.min(1,prefs.volume)):1;}
function apply(){if(window.Howler)Howler.volume(volume());tracks.forEach(function(t,a){a.volume=Math.min(1,t.base*(a._nirHowl?1:volume()));if((a===titleAudio||t.kind==='music')&&!bgmEnabled())a.pause();if(t.kind==='ambient'&&!ambientEnabled())a.pause();if(t.ring&&!enabled()){a.pause();a.currentTime=0;}});gains.forEach(function(g){g.gain.value=enabled()?volume()*1.69:0;});}
function ambientEnabled(){return prefs.ambient!==false;}
function save(){try{localStorage.setItem(key,JSON.stringify(prefs));}catch(e){}if(state())state().notification_sound_enabled=enabled();apply();syncScene();}
function track(a,base,ring){tracks.set(a,{base:base,ring:ring});a.volume=base*(a._nirHowl?1:volume());a.addEventListener('ended',function(){drop(a);},{once:true});}
function notificationGain(ctx){if(!gains.has(ctx)){var g=ctx.createGain();g.connect(ctx.destination);gains.set(ctx,g);}var g=gains.get(ctx);g.gain.value=enabled()?volume()*1.69:0;return g;}
var titleAudio=null,titleWanted=false,fadeTimer=null;
function play(a){var p=a.play();if(p&&p.catch)p.catch(function(){});}
function effect(name){if(!operationEnabled())return;var a=makeAudio('./data/sound/nir_'+name+'.mp3');track(a,name==='start'?.78:.845,false);tracks.get(a).kind='operation';var promise=a.play();if(promise&&promise.catch)promise.catch(function(){drop(a);});}
function title(){scene(null,null,null);titleWanted=true;if(fadeTimer){clearInterval(fadeTimer);fadeTimer=null;}if(!titleAudio){titleAudio=makeAudio('./data/sound/nir_title_bgm.mp3');titleAudio.loop=true;track(titleAudio,.44,false);}tracks.get(titleAudio).base=.44;apply();if(bgmEnabled())play(titleAudio);}
function stopTitle(){titleWanted=false;if(!titleAudio)return;clearInterval(fadeTimer);var a=titleAudio,t=tracks.get(a),start=Date.now(),base=t.base;fadeTimer=setInterval(function(){var f=Math.max(0,1-(Date.now()-start)/650);t.base=base*f;apply();if(!f){clearInterval(fadeTimer);fadeTimer=null;a.pause();a.currentTime=0;}},30);}
['pointerup','touchend','keydown','click'].forEach(function(ev){document.addEventListener(ev,function(){if(bgmEnabled()&&titleWanted&&titleAudio&&titleAudio.paused)play(titleAudio);},true);});
var channels={music:null,ambient:null,ambient2:null,ambient3:null}, owner=null, worldTracks=new Set();
function dispose(c){if(!c)return;clearInterval(c.timer);c.audio.pause();drop(c.audio);}
function syncScene(){Object.keys(channels).forEach(function(k){var c=channels[k];if(!c)return;var on=k==='music'?bgmEnabled():ambientEnabled();if(!on)c.audio.pause();else if(c.audio.paused)play(c.audio);});}
function stopWorld(){worldTracks.forEach(function(a){a.pause();a.currentTime=0;drop(a);});worldTracks.clear();}
function stopOperations(){tracks.forEach(function(t,a){if(t.kind==='operation'){a.pause();a.currentTime=0;drop(a);}});}
function scene(page,music,ambient,ambientScale){ambientScale=ambientScale||1;if(music){ambient=[];stopWorld();}if(owner!==page||!page)stopWorld();owner=page;var list=Array.isArray(ambient)?ambient:[ambient];var wanted={music:music,ambient:list[0],ambient2:list[1],ambient3:list[2]};Object.keys(channels).forEach(function(k){var old=channels[k],name=wanted[k];if(old&&old.name===name&&old.scale===(k==='music'?1:ambientScale))return;channels[k]=null;if(old)dispose(old);if(!name)return;var a=makeAudio('./data/sound/nir_'+name+'.mp3');a.loop=true;track(a,0,false);tracks.get(a).kind=k==='music'?'music':'ambient';var c={audio:a,name:name,timer:null,scale:k==='music'?1:ambientScale};channels[k]=c;var start=Date.now(),target=k==='music'?.44:(name==='restaurant'?.175:name==='sea_indoor'?.24:name==='sea'?.20:name==='higurashi'&&list[0]==='sea'?.065:/_indoor$/.test(name)?(k==='ambient'?.156:.078):(k==='ambient'?.25:.12));target=Math.min(1,target*c.scale);c.timer=setInterval(function(){var f=Math.min(1,(Date.now()-start)/450),t=tracks.get(a);if(t)t.base=target*f;apply();if(f===1)clearInterval(c.timer);},25);});syncScene();}
new MutationObserver(function(){if(owner&&!owner.isConnected)scene(null,null,null);}).observe(document.documentElement,{childList:true,subtree:true});
['pointerup','touchend','keydown'].forEach(function(ev){document.addEventListener(ev,syncScene,true);});
function worldSound(name,kind){if(/^reaction_/.test(name))return;if(kind==='operation'?!operationEnabled():!ambientEnabled())return;var a=makeAudio('./data/sound/nir_'+name+'.mp3');track(a,kind==='operation'?.72:.42,false);tracks.get(a).kind=kind==='operation'?'operation':'ambient';if(kind!=='operation'){worldTracks.add(a);a.addEventListener('ended',function(){worldTracks.delete(a);},{once:true});}var q=a.play();if(q&&q.catch)q.catch(function(){drop(a);worldTracks.delete(a);});}
function shortSound(name){if(!operationEnabled())return;var a=makeAudio('./data/sound/nir_'+name+'.wav');track(a,name==='tap'?.48:name==='choice'?.65:.72,false);tracks.get(a).kind='operation';var p=a.play();if(p&&p.catch)p.catch(function(){drop(a);});}
document.addEventListener('click',function(e){var t=e.target;if(!t||!t.closest||t.closest('#nir-audio-settings,.nir-talk-choice,.nir-talk-advance,.nir-talk-meeting,.nir-talk-ending,.nir-talk-demo-end,.nir-my-sound-toggle,.nir-call-page,.nir-audio-explicit,.nir-talk-modal,.nir-talk-call'))return;var scope=t.closest('.nir-home,.nir-chat-page,.nir-profile-page,.nir-mypage,.nir-notification-page,.nir-talk-page,.nir-navigation');if(!scope)return;var b=t.closest('button,[role=button],.nir-nav-item,.nir-open-profile,.nir-like,.nir-chat-card,.nir-profile-tab,.nir-profile-like,.nir-notification-tab,.nir-notification-card,.nir-notification-read-all,.nir-my-title-cancel,.nir-my-title-confirm');if(b&&!b.disabled){var label=(b.textContent||'').trim();if(/^(戻る|閉じる|キャンセル|タイトルに戻る)$/.test(label))effect('select');else shortSound('tap');}},true);
function open(done, theme){
 if(document.getElementById('nir-audio-settings'))return;shortSound('tap');
 var root=document.createElement('div');root.id='nir-audio-settings';
 root.style.cssText='position:fixed;inset:0;z-index:2147483647;background:#0009;display:flex;align-items:center;justify-content:center;pointer-events:auto;font:16px sans-serif;color:white;touch-action:none;user-select:none';
 var shadow=root.attachShadow({mode:'open'});
 shadow.innerHTML='<style>button{font:inherit;color:white;background:#405875;border:1px solid #8496ac;border-radius:8px;padding:12px;cursor:pointer}button:focus-visible,[role=slider]:focus-visible{outline:2px solid white}</style><section role="dialog" aria-modal="true" aria-label="音声設定" style="width:min(85vw,380px);max-height:90vh;overflow-y:auto;background:#233044;padding:24px;border-radius:16px;box-sizing:border-box"><h2>音声設定</h2><div>全体音量 <span id="nir-vol-label"></span></div><div id="nir-vol" role="slider" tabindex="0" aria-label="全体音量" aria-valuemin="0" aria-valuemax="100" style="height:44px;display:flex;align-items:center;touch-action:none;cursor:pointer"><div style="position:relative;width:100%;height:8px;background:#66778b;border-radius:8px"><div id="fill" style="height:100%;background:#80b8ff;border-radius:8px"></div><div id="thumb" style="position:absolute;top:50%;width:20px;height:20px;border-radius:50%;background:white;transform:translate(-50%,-50%)"></div></div></div><p><button id="nir-bgm" type="button" style="width:100%"></button></p><p><button id="nir-notify" type="button" style="width:100%"></button></p><p><button id="nir-ambient" type="button" style="width:100%"></button></p><p><button id="nir-operation" type="button" style="width:100%"></button></p><button id="nir-audio-close" type="button" style="width:100%">閉じる</button></section>';
 if(theme==='title'){var style=document.createElement('style');style.textContent='section{background:#281e20 !important;border:1px solid #ffffff80;border-radius:5px !important;font-family:serif}button{background:#38292b !important;border-color:#ffffff80 !important;border-radius:4px !important}#fill{background:#e7d5c8 !important}';shadow.appendChild(style);}

 var prior=document.activeElement, blocked=[];
 Array.from(document.body.children).forEach(function(el){if(!el.inert){el.inert=true;blocked.push(el);}});
 document.body.appendChild(root);
 var v=shadow.querySelector('#nir-vol'),n=shadow.querySelector('#nir-notify'),b=shadow.querySelector('#nir-bgm'),o=shadow.querySelector('#nir-operation'),amb=shadow.querySelector('#nir-ambient'),l=shadow.querySelector('#nir-vol-label'),close=shadow.querySelector('#nir-audio-close'),active=null;
 function render(){var p=Math.round(volume()*100);l.textContent=p+'%';v.setAttribute('aria-valuenow',p);shadow.querySelector('#fill').style.width=p+'%';shadow.querySelector('#thumb').style.left=p+'%';b.textContent='BGM '+(bgmEnabled()?'ON':'OFF');b.setAttribute('aria-pressed',String(bgmEnabled()));n.textContent='通知音・着信音 '+(enabled()?'ON':'OFF');n.setAttribute('aria-pressed',String(enabled()));amb.textContent='環境音 '+(ambientEnabled()?'ON':'OFF');amb.setAttribute('aria-pressed',String(ambientEnabled()));o.textContent='操作音 '+(operationEnabled()?'ON':'OFF');o.setAttribute('aria-pressed',String(operationEnabled()));}
 function set(p){prefs.volume=Math.max(0,Math.min(100,Math.round(p/5)*5))/100;save();render();}
 function position(e){var r=v.getBoundingClientRect();set((e.clientX-r.left)/r.width*100);}
 function stop(){var id=active;active=null;if(id!==null&&v.hasPointerCapture(id))v.releasePointerCapture(id);}
 v.addEventListener('pointerdown',function(e){if(active!==null||e.button!==0)return;e.preventDefault();active=e.pointerId;v.setPointerCapture(active);position(e);});
 v.addEventListener('pointermove',function(e){if(e.pointerId!==active)return;if(e.pointerType==='mouse'&&!(e.buttons&1)){stop();return;}position(e);});
 v.addEventListener('pointerup',function(e){if(e.pointerId===active){position(e);stop();}});
 ['pointercancel','lostpointercapture'].forEach(function(t){v.addEventListener(t,function(e){if(e.pointerId===active)stop();});});
 v.addEventListener('keydown',function(e){var p=volume()*100;if(e.key==='ArrowRight'||e.key==='ArrowUp')p+=5;else if(e.key==='ArrowLeft'||e.key==='ArrowDown')p-=5;else if(e.key==='Home')p=0;else if(e.key==='End')p=100;else return;e.preventDefault();set(p);});
 function blur(){stop();}window.addEventListener('blur',blur);
 function visibility(){if(document.hidden)stop();}document.addEventListener('visibilitychange',visibility);
 ['pointerdown','pointerup','pointermove','pointercancel','mousedown','mouseup','mousemove','touchstart','touchmove','touchend','touchcancel','click','dblclick','contextmenu','wheel','keydown','keyup'].forEach(function(t){root.addEventListener(t,function(e){e.stopImmediatePropagation();});});
 b.addEventListener('click',function(){stop();prefs.bgm=!bgmEnabled();save();if(bgmEnabled()&&titleWanted)title();render();shortSound('tap');});
 n.addEventListener('click',function(){stop();prefs.enabled=!enabled();save();render();shortSound('tap');});
 amb.addEventListener('click',function(){stop();prefs.ambient=!ambientEnabled();save();render();shortSound('tap');});
 o.addEventListener('click',function(){stop();prefs.operation=!operationEnabled();save();render();shortSound('tap');});
 function dismiss(){effect('select');stop();window.removeEventListener('blur',blur);document.removeEventListener('visibilitychange',visibility);root.remove();blocked.forEach(function(el){el.inert=false;});if(prior&&prior.isConnected)prior.focus();if(done)done();}
 close.addEventListener('click',dismiss);root.addEventListener('keydown',function(e){if(e.key==='Escape')dismiss();});render();close.focus();
}
window.NIRAudio={createAudio:makeAudio,scene:scene,stopWorld:stopWorld,stopOperations:stopOperations,world:worldSound,short:shortSound,ambientEnabled:ambientEnabled,title:title,stopTitle:stopTitle,select:function(){effect("select");},start:function(){effect("start");},enabled:enabled,bgmEnabled:bgmEnabled,operationEnabled:operationEnabled,volume:volume,track:track,release:drop,notificationGain:notificationGain,open:open};apply();
})();