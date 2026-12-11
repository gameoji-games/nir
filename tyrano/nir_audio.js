(function(){
var key='nir.audio.v1', prefs={}, tracks=new Map(), gains=new Map();
try{prefs=JSON.parse(localStorage.getItem(key)||'{}')||{};}catch(e){}
function state(){return window.TYRANO && TYRANO.kag && TYRANO.kag.stat.f;}
function enabled(){return typeof prefs.enabled==='boolean'?prefs.enabled:!(state()&&state().notification_sound_enabled===false);}
function operationEnabled(){return prefs.operation!==false;}
function bgmEnabled(){return prefs.bgm!==false;}
function volume(){return typeof prefs.volume==='number'?Math.max(0,Math.min(1,prefs.volume)):1;}
function apply(){if(window.Howler)Howler.volume(volume());tracks.forEach(function(t,a){a.volume=Math.min(1,t.base*volume());if(a===titleAudio&&!bgmEnabled())a.pause();if(t.ring&&!enabled()){a.pause();a.currentTime=0;}});gains.forEach(function(g){g.gain.value=enabled()?volume()*1.3:0;});}
function save(){try{localStorage.setItem(key,JSON.stringify(prefs));}catch(e){}if(state())state().notification_sound_enabled=enabled();apply();}
function track(a,base,ring){tracks.set(a,{base:base,ring:ring});a.volume=base*volume();a.addEventListener('ended',function(){tracks.delete(a);},{once:true});}
function notificationGain(ctx){if(!gains.has(ctx)){var g=ctx.createGain();g.connect(ctx.destination);gains.set(ctx,g);}var g=gains.get(ctx);g.gain.value=enabled()?volume()*1.3:0;return g;}
var titleAudio=null,titleWanted=false,fadeTimer=null;
function play(a){var p=a.play();if(p&&p.catch)p.catch(function(){});}
function effect(name){if(!operationEnabled())return;var a=new Audio('./data/sound/nir_'+name+'.mp3');track(a,name==='start'?.78:.845,false);var promise=a.play();if(promise&&promise.catch)promise.catch(function(){tracks.delete(a);});}
function title(){titleWanted=true;if(fadeTimer){clearInterval(fadeTimer);fadeTimer=null;}if(!titleAudio){titleAudio=new Audio('./data/sound/nir_title_bgm.mp3');titleAudio.loop=true;track(titleAudio,.44,false);}tracks.get(titleAudio).base=.44;apply();if(bgmEnabled())play(titleAudio);}
function stopTitle(){titleWanted=false;if(!titleAudio)return;clearInterval(fadeTimer);var a=titleAudio,t=tracks.get(a),start=Date.now(),base=t.base;fadeTimer=setInterval(function(){var f=Math.max(0,1-(Date.now()-start)/650);t.base=base*f;apply();if(!f){clearInterval(fadeTimer);fadeTimer=null;a.pause();a.currentTime=0;}},30);}
['pointerup','touchend','keydown','click'].forEach(function(ev){document.addEventListener(ev,function(){if(bgmEnabled()&&titleWanted&&titleAudio&&titleAudio.paused)play(titleAudio);},true);});
function open(done, theme){
 if(document.getElementById('nir-audio-settings'))return;effect('select');
 var root=document.createElement('div');root.id='nir-audio-settings';
 root.style.cssText='position:fixed;inset:0;z-index:2147483647;background:#0009;display:flex;align-items:center;justify-content:center;pointer-events:auto;font:16px sans-serif;color:white;touch-action:none;user-select:none';
 var shadow=root.attachShadow({mode:'open'});
 shadow.innerHTML='<style>button{font:inherit;color:white;background:#405875;border:1px solid #8496ac;border-radius:8px;padding:12px;cursor:pointer}button:focus-visible,[role=slider]:focus-visible{outline:2px solid white}</style><section role="dialog" aria-modal="true" aria-label="音声設定" style="width:min(85vw,380px);background:#233044;padding:24px;border-radius:16px;box-sizing:border-box"><h2>音声設定</h2><div>全体音量 <span id="nir-vol-label"></span></div><div id="nir-vol" role="slider" tabindex="0" aria-label="全体音量" aria-valuemin="0" aria-valuemax="100" style="height:44px;display:flex;align-items:center;touch-action:none;cursor:pointer"><div style="position:relative;width:100%;height:8px;background:#66778b;border-radius:8px"><div id="fill" style="height:100%;background:#80b8ff;border-radius:8px"></div><div id="thumb" style="position:absolute;top:50%;width:20px;height:20px;border-radius:50%;background:white;transform:translate(-50%,-50%)"></div></div></div><p><button id="nir-bgm" type="button" style="width:100%"></button></p><p><button id="nir-notify" type="button" style="width:100%"></button></p><p><button id="nir-operation" type="button" style="width:100%"></button></p><button id="nir-audio-close" type="button" style="width:100%">閉じる</button></section>';
 if(theme==='title'){var style=document.createElement('style');style.textContent='section{background:#281e20 !important;border:1px solid #ffffff80;border-radius:5px !important;font-family:serif}button{background:#38292b !important;border-color:#ffffff80 !important;border-radius:4px !important}#fill{background:#e7d5c8 !important}';shadow.appendChild(style);}

 var prior=document.activeElement, blocked=[];
 Array.from(document.body.children).forEach(function(el){if(!el.inert){el.inert=true;blocked.push(el);}});
 document.body.appendChild(root);
 var v=shadow.querySelector('#nir-vol'),n=shadow.querySelector('#nir-notify'),b=shadow.querySelector('#nir-bgm'),o=shadow.querySelector('#nir-operation'),l=shadow.querySelector('#nir-vol-label'),close=shadow.querySelector('#nir-audio-close'),active=null;
 function render(){var p=Math.round(volume()*100);l.textContent=p+'%';v.setAttribute('aria-valuenow',p);shadow.querySelector('#fill').style.width=p+'%';shadow.querySelector('#thumb').style.left=p+'%';b.textContent='BGM '+(bgmEnabled()?'ON':'OFF');b.setAttribute('aria-pressed',String(bgmEnabled()));n.textContent='通知音・着信音 '+(enabled()?'ON':'OFF');n.setAttribute('aria-pressed',String(enabled()));o.textContent='操作音 '+(operationEnabled()?'ON':'OFF');o.setAttribute('aria-pressed',String(operationEnabled()));}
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
 b.addEventListener('click',function(){stop();prefs.bgm=!bgmEnabled();save();if(bgmEnabled()&&titleWanted)title();render();effect('select');});
 n.addEventListener('click',function(){stop();prefs.enabled=!enabled();save();render();effect('select');});
 o.addEventListener('click',function(){stop();prefs.operation=!operationEnabled();save();render();effect('select');});
 function dismiss(){effect('select');stop();window.removeEventListener('blur',blur);document.removeEventListener('visibilitychange',visibility);root.remove();blocked.forEach(function(el){el.inert=false;});if(prior&&prior.isConnected)prior.focus();if(done)done();}
 close.addEventListener('click',dismiss);root.addEventListener('keydown',function(e){if(e.key==='Escape')dismiss();});render();close.focus();
}
window.NIRAudio={title:title,stopTitle:stopTitle,select:function(){effect("select");},start:function(){effect("start");},enabled:enabled,bgmEnabled:bgmEnabled,operationEnabled:operationEnabled,volume:volume,track:track,release:function(a){tracks.delete(a);},notificationGain:notificationGain,open:open};apply();
})();