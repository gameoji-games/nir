(function(){
var key='nir.audio.v1', prefs={}, tracks=new Map(), gains=new Map();
try{prefs=JSON.parse(localStorage.getItem(key)||'{}')||{};}catch(e){}
function state(){return window.TYRANO && TYRANO.kag && TYRANO.kag.stat.f;}
function enabled(){return typeof prefs.enabled==='boolean'?prefs.enabled:!(state()&&state().notification_sound_enabled===false);}
function volume(){return typeof prefs.volume==='number'?Math.max(0,Math.min(1,prefs.volume)):1;}
function apply(){if(window.Howler)Howler.volume(volume());tracks.forEach(function(t,a){a.volume=t.base*volume();if(t.ring&&!enabled()){a.pause();a.currentTime=0;}});gains.forEach(function(g){g.gain.value=enabled()?volume():0;});}
function save(){try{localStorage.setItem(key,JSON.stringify(prefs));}catch(e){}if(state())state().notification_sound_enabled=enabled();apply();}
function track(a,base,ring){tracks.set(a,{base:base,ring:ring});a.volume=base*volume();a.addEventListener('ended',function(){tracks.delete(a);},{once:true});}
function notificationGain(ctx){if(!gains.has(ctx)){var g=ctx.createGain();g.connect(ctx.destination);gains.set(ctx,g);}var g=gains.get(ctx);g.gain.value=enabled()?volume():0;return g;}
function open(done){
 if(document.getElementById('nir-audio-settings'))return;
 var root=document.createElement('div');root.id='nir-audio-settings';
 root.style.cssText='position:fixed;inset:0;z-index:2147483647;background:#0009;display:flex;align-items:center;justify-content:center;pointer-events:auto;font:16px sans-serif;color:white;touch-action:none;user-select:none';
 var shadow=root.attachShadow({mode:'open'});
 shadow.innerHTML='<style>button{font:inherit;color:white;background:#405875;border:1px solid #8496ac;border-radius:8px;padding:12px;cursor:pointer}button:focus-visible,[role=slider]:focus-visible{outline:2px solid white}</style><section role="dialog" aria-modal="true" aria-label="音声設定" style="width:min(85vw,380px);background:#233044;padding:24px;border-radius:16px;box-sizing:border-box"><h2>音声設定</h2><div>全体音量 <span id="nir-vol-label"></span></div><div id="nir-vol" role="slider" tabindex="0" aria-label="全体音量" aria-valuemin="0" aria-valuemax="100" style="height:44px;display:flex;align-items:center;touch-action:none;cursor:pointer"><div style="position:relative;width:100%;height:8px;background:#66778b;border-radius:8px"><div id="fill" style="height:100%;background:#80b8ff;border-radius:8px"></div><div id="thumb" style="position:absolute;top:50%;width:20px;height:20px;border-radius:50%;background:white;transform:translate(-50%,-50%)"></div></div></div><p><button id="nir-notify" type="button" style="width:100%"></button></p><button id="nir-audio-close" type="button" style="width:100%">閉じる</button></section>';
 var prior=document.activeElement, blocked=[];
 Array.from(document.body.children).forEach(function(el){if(!el.inert){el.inert=true;blocked.push(el);}});
 document.body.appendChild(root);
 var v=shadow.querySelector('#nir-vol'),n=shadow.querySelector('#nir-notify'),l=shadow.querySelector('#nir-vol-label'),close=shadow.querySelector('#nir-audio-close'),active=null;
 function render(){var p=Math.round(volume()*100);l.textContent=p+'%';v.setAttribute('aria-valuenow',p);shadow.querySelector('#fill').style.width=p+'%';shadow.querySelector('#thumb').style.left=p+'%';n.textContent='通知音・着信音 '+(enabled()?'ON':'OFF');n.setAttribute('aria-pressed',String(enabled()));}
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
 n.addEventListener('click',function(){stop();prefs.enabled=!enabled();save();render();});
 function dismiss(){stop();window.removeEventListener('blur',blur);document.removeEventListener('visibilitychange',visibility);root.remove();blocked.forEach(function(el){el.inert=false;});if(prior&&prior.isConnected)prior.focus();if(done)done();}
 close.addEventListener('click',dismiss);root.addEventListener('keydown',function(e){if(e.key==='Escape')dismiss();});render();close.focus();
}
window.NIRAudio={enabled:enabled,volume:volume,track:track,release:function(a){tracks.delete(a);},notificationGain:notificationGain,open:open};apply();
})();