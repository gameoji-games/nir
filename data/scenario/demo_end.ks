
; NIR デモ版終了画面
; 正式版のエンディングとは独立した終了処理
; 既存のセーブデータは変更しない

[clearfix]
[cm]
[layopt layer="message" visible=false]

[html left="0" top="0"]

<style>

.nir-demo-end-page {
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

.nir-demo-end-logo {
    position:absolute;
    top:calc(230px + var(--nir-extra-height,0px) / 2);
    left:0;
    width:720px;
    text-align:center;
    font-family:Arial,sans-serif;
    font-size:108px;
    font-weight:900;
    letter-spacing:4px;
    color:#FFFFFF;
}

.nir-demo-end-version {
    position:absolute;
    top:calc(365px + var(--nir-extra-height,0px) / 2);
    left:0;
    width:720px;
    text-align:center;
    font-size:23px;
    letter-spacing:6px;
    color:#8D9BAE;
}

.nir-demo-end-divider {
    position:absolute;
    top:calc(445px + var(--nir-extra-height,0px) / 2);
    left:140px;
    width:440px;
    height:2px;
    background:#344D75;
}

.nir-demo-end-heading {
    position:absolute;
    top:calc(525px + var(--nir-extra-height,0px) / 2);
    left:0;
    width:720px;
    text-align:center;
    font-family:Arial,sans-serif;
    font-size:48px;
    font-weight:normal;
    letter-spacing:1px;
    color:#EEEEEE;
}

.nir-demo-end-message {
    position:absolute;
    top:calc(635px + var(--nir-extra-height,0px) / 2);
    left:40px;
    width:640px;
    text-align:center;
    font-size:27px;
    line-height:1.9;
    color:#B5C2D5;
}

.nir-demo-end-footer {
    position:absolute;
    bottom:70px;
    left:0;
    width:720px;
    text-align:center;
    font-size:18px;
    letter-spacing:3px;
    color:#8D9BAE;
}

.nir-demo-end-return {
    box-sizing:border-box !important;
    width:600px !important;
    height:82px !important;
    top:calc(920px + var(--nir-extra-height,0px)) !important;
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
    background:#344D75 !important;
    color:#EEEEEE !important;
    border:2px solid #526681 !important;
    box-shadow:none !important;
}

</style>

<div class="nir-demo-end-page">

    <div class="nir-demo-end-logo">
        NIR
    </div>

    <div class="nir-demo-end-version">
        DEMO VERSION
    </div>

    <div class="nir-demo-end-divider"></div>

    <div class="nir-demo-end-heading">
        To be continued...
    </div>

    <div class="nir-demo-end-message">

        <div>
            体験版をプレイしていただき
        </div>

        <div>
            ありがとうございました。
        </div>

    </div>

    <div class="nir-demo-end-footer">
        NIR — DEMO
    </div>

</div>

[endhtml]

[glink text="タイトルへ戻る" x="60" y="920" width="600" height="82" size="29" color="transparent" name="nir-demo-end-return" target="*return_title"]

[s]

*return_title

[clearfix]
[cm]

[jump storage="title.ks"]

[s]
