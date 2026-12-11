; NIR タイトル画面

[clearfix]
[cm]
[layopt layer="message" visible=false]

[html left="0" top="0"]

<style>

.nir-title-page {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:var(--nir-height,1280px);
    background:#141C29;
    color:#EEEEEE;
    font-family:sans-serif;
    pointer-events:none;
}

.nir-title-art {
    position:absolute;
    left:0;
    top:0;
    width:720px;
    height:100%;
    background-image:linear-gradient(to bottom,transparent 55%,rgba(18,12,15,.48) 100%),url('./data/nir_light/bgimage/title.webp?v=13');
    background-position:center center;
    background-size:cover;
    background-repeat:no-repeat;
}

.nir-title-logo {position:absolute;top:260px;left:80px;width:560px;height:230px;object-fit:contain;}
.nir-title-audio {position:absolute;right:24px;top:30px;pointer-events:auto;background:rgba(25,17,20,.65);color:white;border:1px solid #ffffff80;border-radius:4px;padding:12px 20px;font:24px serif;z-index:5;}
.nir-title-message {
    position:absolute;
    bottom:500px;
    left:40px;
    width:640px;
    text-align:center;
    font-size:30px;
    font-weight:normal;
    letter-spacing:2px;
    color:#FFFFFF;
}

.nir-title-footer {
    position:absolute;
    top:calc(1165px + var(--nir-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    font-size:19px;
    color:#FFFFFF;
}

.nir-title-version {
    position:absolute;
    top:calc(1205px + var(--nir-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    font-size:17px;
    color:#FFFFFF;
}

.nir-title-register,
.nir-title-login,
.nir-title-gallery {
    box-sizing:border-box !important;
    width:600px !important;
    height:82px !important;
    padding:0 !important;
    margin:0 !important;
    border-radius:4px !important;
    display:flex !important;
    align-items:center !important;
    justify-content:center !important;
    text-align:center !important;
    font-size:29px !important;
    font-weight:normal !important;
    font-family:serif !important;
    box-shadow:none !important;
}

.nir-title-register {
    top:calc(810px + var(--nir-extra-height,0px)) !important;
    background:rgba(25,17,20,.65) !important;
    color:#FFFFFF !important;
    border:1px solid #ffffff80 !important;
}

.nir-title-login {
    top:calc(910px + var(--nir-extra-height,0px)) !important;
    background:rgba(25,17,20,.65) !important;
    color:#EEEEEE !important;
    border:1px solid #ffffff80 !important;
}

.nir-title-gallery {
    top:calc(1010px + var(--nir-extra-height,0px)) !important;
    background:rgba(25,17,20,.65) !important;
    color:#EEEEEE !important;
    border:1px solid #ffffff80 !important;
}
</style>

<div class="nir-title-page">

    <div class="nir-title-art"></div>
    <button type="button" class="nir-title-audio" onclick="NIRAudio.open(null, 'title')">音声設定</button>
    <img class="nir-title-logo" src="./data/nir_light/bgimage/title_logo.webp?v=13" alt="NIR — Normal Isn't Real">

    <div class="nir-title-message" style="top:calc(720px + var(--nir-extra-height,0px));bottom:auto;">
        あなたの日常に、新しい出会いを。
    </div>

    <div class="nir-title-footer">
        NIR — Fictional Social Network
    </div>

    <div class="nir-title-version">
        Version 1.0
    </div>

</div>

[endhtml]
[iscript]
NIRAudio.title();
[endscript]

[glink text="はじめから" x="60" y="810" width="600" height="82" size="29" color="white" name="nir-title-register" target="*register"]

[glink text="つづきから" x="60" y="910" width="600" height="82" size="29" color="transparent" name="nir-title-login" target="*login"]

[glink text="エンディング記録" x="60" y="1010" width="600" height="82" size="29" color="transparent" name="nir-title-gallery" target="*gallery"]

[s]

*gallery
[clearfix]
[cm]
[iscript]
NIRAudio.select();TYRANO.kag.nirGalleryOrigin="title";
[endscript]
[jump storage="ending_gallery.ks"]

*register

[clearfix]
[cm]

[iscript]
NIRAudio.start();NIRAudio.stopTitle();
[endscript]
[jump storage="register.ks"]

*login

[clearfix]
[cm]

[iscript]

NIRAudio.select();TYRANO.kag.nirSaveOrigin = "title";

[endscript]

[jump storage="save.ks"]