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
    background-image:linear-gradient(to bottom,rgba(20,28,41,0.08) 0%,rgba(20,28,41,0.05) 35%,rgba(20,28,41,0.65) 60%,#141C29 80%),url('./data/nir_light/bgimage/title.webp?v=7');
    background-position:center center;
    background-size:cover;
    background-repeat:no-repeat;
}

.nir-title-logo {
    position:absolute;
    top:150px;
    left:0;
    width:720px;
    text-align:center;
    font-family:Arial,sans-serif;
    font-size:108px;
    font-weight:900;
    letter-spacing:4px;
    color:#FFFFFF;
    text-shadow:0 4px 25px rgba(0,0,0,0.35);
}

.nir-title-catchcopy {
    position:absolute;
    top:290px;
    left:0;
    width:720px;
    text-align:center;
    font-size:24px;
    font-weight:normal;
    letter-spacing:3px;
    color:#FFFFFF;
    text-shadow:0 2px 10px rgba(0,0,0,0.6);
}

.nir-title-message {
    position:absolute;
    bottom:500px;
    left:40px;
    width:640px;
    text-align:center;
    font-size:30px;
    font-weight:normal;
    letter-spacing:2px;
    color:#DCE5F5;
}

.nir-title-footer {
    position:absolute;
    top:calc(1165px + var(--nir-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    font-size:19px;
    color:#8D9BAE;
}

.nir-title-version {
    position:absolute;
    top:calc(1205px + var(--nir-extra-height,0px));
    left:0;
    width:720px;
    text-align:center;
    font-size:17px;
    color:#8D9BAE;
}

.nir-title-register,
.nir-title-login,
.nir-title-gallery {
    box-sizing:border-box !important;
    width:600px !important;
    height:82px !important;
    padding:0 !important;
    margin:0 !important;
    border-radius:20px !important;
    display:flex !important;
    align-items:center !important;
    justify-content:center !important;
    text-align:center !important;
    font-size:29px !important;
    font-weight:bold !important;
    font-family:sans-serif !important;
    box-shadow:none !important;
}

.nir-title-register {
    top:calc(810px + var(--nir-extra-height,0px)) !important;
    background:#78A9FF !important;
    color:#141C29 !important;
    border:2px solid #78A9FF !important;
}

.nir-title-login {
    top:calc(910px + var(--nir-extra-height,0px)) !important;
    background:#202D40 !important;
    color:#EEEEEE !important;
    border:2px solid #526681 !important;
}

.nir-title-gallery {
    top:calc(1010px + var(--nir-extra-height,0px)) !important;
    background:#202D40 !important;
    color:#EEEEEE !important;
    border:2px solid #526681 !important;
}
</style>

<div class="nir-title-page">

    <div class="nir-title-art"></div>
    <button type="button" onclick="NIRAudio.open()" style="position:absolute;right:24px;top:30px;pointer-events:auto;background:#233044;color:white;border:1px solid #77889a;border-radius:12px;padding:12px 20px;font-size:24px;z-index:5">音声設定</button>

    <div class="nir-title-logo">NIR</div>

    <div class="nir-title-catchcopy">
        ここから、誰かとつながる。
    </div>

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

[glink text="はじめる" x="60" y="810" width="600" height="82" size="29" color="white" name="nir-title-register" target="*register"]

[glink text="つづきから" x="60" y="910" width="600" height="82" size="29" color="transparent" name="nir-title-login" target="*login"]

[glink text="エンディング記録" x="60" y="1010" width="600" height="82" size="29" color="transparent" name="nir-title-gallery" target="*gallery"]

[s]

*gallery
[clearfix]
[cm]
[iscript]
TYRANO.kag.nirGalleryOrigin="title";
[endscript]
[jump storage="ending_gallery.ks"]

*register

[clearfix]
[cm]

[jump storage="register.ks"]

*login

[clearfix]
[cm]

[iscript]

TYRANO.kag.nirSaveOrigin = "title";

[endscript]

[jump storage="save.ks"]