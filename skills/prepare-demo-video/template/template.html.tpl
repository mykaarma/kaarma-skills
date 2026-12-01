<!doctype html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1920, height=1080" />
<script src="https://cdn.jsdelivr.net/npm/gsap@3.14.2/dist/gsap.min.js"></script>
<style>
/* fonts are local files: never load from Google at render time (fallback to Times New Roman) */
/* cyrillic-ext */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/982bf4a95e.woff2) format('woff2');
  unicode-range: U+0460-052F, U+1C80-1C8A, U+20B4, U+2DE0-2DFF, U+A640-A69F, U+FE2E-FE2F;
}
/* cyrillic */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/ffa6bbabb7.woff2) format('woff2');
  unicode-range: U+0301, U+0400-045F, U+0490-0491, U+04B0-04B1, U+2116;
}
/* greek */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/9cb20f35ff.woff2) format('woff2');
  unicode-range: U+0370-0377, U+037A-037F, U+0384-038A, U+038C, U+038E-03A1, U+03A3-03FF;
}
/* vietnamese */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/8ea5e19410.woff2) format('woff2');
  unicode-range: U+0102-0103, U+0110-0111, U+0128-0129, U+0168-0169, U+01A0-01A1, U+01AF-01B0, U+0300-0301, U+0303-0304, U+0308-0309, U+0323, U+0329, U+1EA0-1EF9, U+20AB;
}
/* latin-ext */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/76306ee877.woff2) format('woff2');
  unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C4, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/1cd702cd25.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* cyrillic-ext */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 600;
  font-display: block;
  src: url(assets/fonts/982bf4a95e.woff2) format('woff2');
  unicode-range: U+0460-052F, U+1C80-1C8A, U+20B4, U+2DE0-2DFF, U+A640-A69F, U+FE2E-FE2F;
}
/* cyrillic */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 600;
  font-display: block;
  src: url(assets/fonts/ffa6bbabb7.woff2) format('woff2');
  unicode-range: U+0301, U+0400-045F, U+0490-0491, U+04B0-04B1, U+2116;
}
/* greek */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 600;
  font-display: block;
  src: url(assets/fonts/9cb20f35ff.woff2) format('woff2');
  unicode-range: U+0370-0377, U+037A-037F, U+0384-038A, U+038C, U+038E-03A1, U+03A3-03FF;
}
/* vietnamese */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 600;
  font-display: block;
  src: url(assets/fonts/8ea5e19410.woff2) format('woff2');
  unicode-range: U+0102-0103, U+0110-0111, U+0128-0129, U+0168-0169, U+01A0-01A1, U+01AF-01B0, U+0300-0301, U+0303-0304, U+0308-0309, U+0323, U+0329, U+1EA0-1EF9, U+20AB;
}
/* latin-ext */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 600;
  font-display: block;
  src: url(assets/fonts/76306ee877.woff2) format('woff2');
  unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C4, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'JetBrains Mono';
  font-style: normal;
  font-weight: 600;
  font-display: block;
  src: url(assets/fonts/1cd702cd25.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* latin-ext */
@font-face {
  font-family: 'Lato';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/ecdb6a36a0.woff2) format('woff2');
  unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C4, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Lato';
  font-style: normal;
  font-weight: 400;
  font-display: block;
  src: url(assets/fonts/d5b18a30a4.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* latin-ext */
@font-face {
  font-family: 'Lato';
  font-style: normal;
  font-weight: 700;
  font-display: block;
  src: url(assets/fonts/4340fe8e5f.woff2) format('woff2');
  unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C4, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Lato';
  font-style: normal;
  font-weight: 700;
  font-display: block;
  src: url(assets/fonts/a658a6a6ab.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* latin-ext */
@font-face {
  font-family: 'Lato';
  font-style: normal;
  font-weight: 900;
  font-display: block;
  src: url(assets/fonts/ab36673581.woff2) format('woff2');
  unicode-range: U+0100-02BA, U+02BD-02C5, U+02C7-02CC, U+02CE-02D7, U+02DD-02FF, U+0304, U+0308, U+0329, U+1D00-1DBF, U+1E00-1E9F, U+1EF2-1EFF, U+2020, U+20A0-20AB, U+20AD-20C4, U+2113, U+2C60-2C7F, U+A720-A7FF;
}
/* latin */
@font-face {
  font-family: 'Lato';
  font-style: normal;
  font-weight: 900;
  font-display: block;
  src: url(assets/fonts/adf4f9e2a8.woff2) format('woff2');
  unicode-range: U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+0304, U+0308, U+0329, U+2000-206F, U+20AC, U+2122, U+2191, U+2193, U+2212, U+2215, U+FEFF, U+FFFD;
}
/* fallback */
@font-face {
  font-family: 'Material Symbols Rounded';
  font-style: normal;
  font-weight: 500;
  font-display: block;
  src: url(assets/fonts/2880eda799.woff2) format('woff2');
}

.material-symbols-rounded {
  font-family: 'Material Symbols Rounded';
  font-weight: normal;
  font-style: normal;
  font-size: 24px;
  line-height: 1;
  letter-spacing: normal;
  text-transform: none;
  display: inline-block;
  white-space: nowrap;
  word-wrap: normal;
  direction: ltr;
  -webkit-font-feature-settings: 'liga';
  -webkit-font-smoothing: antialiased;
}

/* ===== myKaarma video theme (keep unless the brief says otherwise) ===== */
:root{--blue:#0377B3;--blue2:#D3E4F1;--grey:#535862;--orange:#ED6D22;--ink:#14213D;--line:#E3E7EB;--ok:#2E9E44;--failc:#A61B1B;--cauc:#F2C14E;--passc:#3E9B2F}
*{margin:0;padding:0;box-sizing:border-box}
html,body{width:1920px;height:1080px;overflow:hidden;background:#FFF8F2}
/* every text element inherits Lato from #root; never set font-family without a fallback */
#root{position:relative;width:1920px;height:1080px;overflow:hidden;font-family:Lato,sans-serif;color:var(--ink);background:#FFF8F2}
button,input,select,textarea{font-family:inherit}
.ms{font-family:'Material Symbols Rounded';font-weight:normal;font-style:normal;line-height:1;display:inline-block;white-space:nowrap;-webkit-font-feature-settings:'liga'}
.mono{font-family:'JetBrains Mono',monospace}
/* background: ONE solid colour per scene, wiped in at each scene change (SBG in the script).
   No blurred orbs / bokeh / grid: users found them boring and muddy. Keep colours soft pastels; one bold
   accent scene (e.g. the summary) is fine. */
#bg{position:absolute;inset:0;background:#FFF8F2}
.sbg{position:absolute;inset:0;clip-path:inset(0 100% 0 0)}
#sweep{position:absolute;top:-300px;left:0;width:600px;height:1700px;transform:rotate(20deg);opacity:0;background:linear-gradient(90deg,rgba(255,255,255,0) 0%,rgba(255,255,255,.55) 48%,rgba(255,255,255,.85) 50%,rgba(255,255,255,.55) 52%,rgba(255,255,255,0) 100%);mix-blend-mode:soft-light}
#flash{position:absolute;inset:0;background:radial-gradient(circle at 50% 50%,#fff 0%,rgba(255,255,255,0) 70%);opacity:0}
/* scenes + camera: each scene has a .cam you can pan/zoom with cam()/camSet() */
.scene{position:absolute;inset:0;opacity:0}
.cam{position:absolute;inset:0;transform-origin:960px 540px}
/* headline: kicker + title CENTRED, no capsule/background (a frosted box top-left read as a white patch over
   the UI). They live OUTSIDE the .cam so zooms never crop them; in app scenes fade them (headOff) before the camera leans in. */
.kicker{position:absolute;left:0;right:0;top:56px;display:flex;justify-content:center;align-items:center;gap:12px;font-size:21px;font-weight:900;letter-spacing:.18em;text-transform:uppercase;color:var(--orange);opacity:0;z-index:30}
.kicker i{width:12px;height:12px;border-radius:50%;background:var(--orange);box-shadow:0 0 0 6px rgba(237,109,34,.18);display:block}
.ttl{position:absolute;left:0;right:0;top:92px;text-align:center;font-size:62px;font-weight:900;letter-spacing:-.025em;line-height:1.04;white-space:nowrap;z-index:30}
.m{display:inline-block;overflow:hidden;vertical-align:top;padding-bottom:8px}
.m>span{display:inline-block;transform:translateY(110%)}
.b{color:var(--blue)}.o{color:var(--orange)}
/* glass card + tag chips */
.card{position:absolute;border-radius:20px;box-shadow:0 30px 80px rgba(20,33,61,.15),0 4px 14px rgba(20,33,61,.06);border:1px solid var(--line);background:rgba(255,255,255,.82);backdrop-filter:blur(18px) saturate(1.4)}
.card::before,.node::before{content:"";position:absolute;inset:0;border-radius:inherit;padding:1.5px;background:linear-gradient(135deg,rgba(255,255,255,.95),rgba(3,119,179,.25) 40%,rgba(237,109,34,.25) 70%,rgba(255,255,255,.9));-webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude;pointer-events:none}
.card.solid{background:#fff;backdrop-filter:none}
.sheen{position:absolute;top:0;bottom:0;left:0;width:45%;background:linear-gradient(100deg,rgba(255,255,255,0),rgba(255,255,255,.65),rgba(255,255,255,0));opacity:0;pointer-events:none;z-index:20;mix-blend-mode:screen}
.tag{position:absolute;z-index:40;display:flex;align-items:center;gap:12px;padding:14px 22px;border-radius:16px;background:rgba(255,255,255,.9);box-shadow:0 18px 40px rgba(20,33,61,.14);font-size:24px;font-weight:900;opacity:0;white-space:nowrap}
.tag .ms{font-size:30px}.tag.ok{color:var(--ok)}.tag.blue{color:var(--blue)}.tag.or{color:var(--orange)}
/* cursor (Figma-style arrow, brand fill, white outline), ghost trail, click ripple. No outline "glow" boxes:
   they drift off their targets after zooms; focus() points with the cursor and leans the camera in instead. */
.cursor{position:absolute;left:0;top:0;width:46px;height:46px;opacity:0;z-index:60;filter:drop-shadow(0 8px 12px rgba(0,0,0,.28))}
.ghost{position:absolute;left:0;top:0;width:40px;height:40px;opacity:0;z-index:58;pointer-events:none}
.ripple{position:absolute;left:0;top:0;width:76px;height:76px;margin:-38px 0 0 -38px;border-radius:50%;background:rgba(3,119,179,.25);border:3px solid var(--blue);opacity:0;z-index:59}
/* browser window frame for real screenshots (img.shot at 2x, shown at 1x) */
.win{position:absolute;border-radius:20px;overflow:hidden;background:#fff;box-shadow:0 40px 90px rgba(20,33,61,.18);opacity:0}
.win .bar{height:44px;background:#F6F8FA;border-bottom:1px solid var(--line);display:flex;align-items:center;gap:9px;padding:0 18px}
.win .bar i{width:13px;height:13px;border-radius:50%;display:block}.win .bar i:nth-child(1){background:#FF6159}.win .bar i:nth-child(2){background:#FFBD2E}.win .bar i:nth-child(3){background:#28C941}
.win .bar span{margin-left:18px;height:28px;flex:1;max-width:520px;border-radius:8px;background:#fff;border:1px solid var(--line);font-size:15px;color:#7A8594;display:flex;align-items:center;gap:8px;padding:0 12px}
.win img.shot{display:block;width:100%}
/* flow nodes + wires + travelling packet */
.node{position:absolute;z-index:6;top:420px;width:300px;height:250px;padding:28px 26px;border-radius:24px;background:rgba(255,255,255,.85);backdrop-filter:blur(18px);box-shadow:0 26px 60px rgba(20,33,61,.13);opacity:0}
.node .ic{width:76px;height:76px;border-radius:20px;display:flex;align-items:center;justify-content:center;background:linear-gradient(135deg,#E3F1FA,#CFE6F5);color:var(--blue)}
.node .ic .ms{font-size:42px}
.node .t{margin-top:22px;font-size:28px;font-weight:900;line-height:1.12}
.node .s{margin-top:10px;font-size:19px;color:var(--grey);line-height:1.35}
.wire{position:absolute;top:543px;height:5px;width:90px;border-radius:5px;background:#DCE4EC;overflow:hidden}
.wire i{position:absolute;inset:0;background:linear-gradient(90deg,#ED6D22,#0377B3);transform-origin:left;display:block}
#pkt{position:absolute;left:0;top:532px;width:26px;height:26px;border-radius:50%;background:#ED6D22;box-shadow:0 0 0 10px rgba(237,109,34,.2),0 0 30px rgba(237,109,34,.6);opacity:0;z-index:5}
/* UI replica primitives (look-and-feel of the product, not a pixel copy) */
.lab{position:absolute;font-size:14px;letter-spacing:.06em;color:#333}
.inp{position:absolute;width:150px;height:46px;border:1.5px solid #8A8F96;border-radius:6px;background:#fff;font-size:21px;display:flex;align-items:center;padding-left:12px}
.hb{position:absolute;width:118px;height:46px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-size:18px;background:#fff}
.hb.f{border:1.5px solid #B23A3A}.hb.c{border:1.5px solid #E7C35A}.hb.p{border:1.5px solid #3E8E2E}.hb.n{border:1.5px solid #8A8F96;color:#333}
.hb .fill{position:absolute;inset:-1.5px;border-radius:6px;display:flex;align-items:center;justify-content:center;opacity:0}
.hb.f .fill{background:var(--failc);color:#fff}.hb.c .fill{background:var(--cauc);color:#1b1b1b}.hb.p .fill{background:var(--passc);color:#fff}
.pill{display:inline-block;padding:3px 10px;border-radius:4px;font-size:13px;font-weight:900;color:#fff}
.pl-p{background:var(--passc)}.pl-c{background:var(--cauc);color:#1b1b1b}.pl-f{background:var(--failc)}
.btn{position:absolute;height:46px;display:flex;align-items:center;justify-content:center;gap:8px;border-radius:8px;font-size:16px;font-weight:700;letter-spacing:.04em;white-space:nowrap}
.btn.pri{background:var(--blue);color:#fff}.btn.ter{border:1.5px solid #8FB6D3;color:var(--blue);background:#fff}
/* phone + SMS */
.phone{position:absolute;width:404px;height:840px;border-radius:62px;background:#0F1117;padding:16px;box-shadow:0 50px 100px rgba(20,33,61,.3);opacity:0}
.phone .scr{position:relative;width:100%;height:100%;border-radius:48px;overflow:hidden;background:#fff}
.phone .notch{position:absolute;left:50%;top:10px;width:120px;height:32px;margin-left:-60px;border-radius:20px;background:#0F1117;z-index:5}
.sms .hdr{height:128px;background:#F7F8FA;border-bottom:1px solid var(--line);display:flex;flex-direction:column;align-items:center;justify-content:flex-end;padding-bottom:12px}
.sms .av{width:50px;height:50px;border-radius:50%;background:linear-gradient(135deg,#0377B3,#3BA3DB);color:#fff;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:19px}
.sms .hdr b{font-size:15px;margin-top:6px}
.bub{position:absolute;left:16px;top:160px;width:300px;padding:16px 18px;border-radius:22px 22px 22px 6px;background:#E9EDF1;font-size:17px;line-height:1.42;opacity:0}
.bub a{color:var(--blue);font-weight:900;text-decoration:underline}
.typing{position:absolute;left:16px;top:160px;padding:16px 20px;border-radius:22px;background:#E9EDF1;display:flex;gap:6px;opacity:0}
.typing i{width:10px;height:10px;border-radius:50%;background:#98A3AE;display:block}
/* cold open, ending, corner lock-up */
#cold{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;gap:46px;font-size:170px;font-weight:900;letter-spacing:-.05em}
#cold .cw{display:inline-block;opacity:0}
#endT{position:absolute;left:0;right:0;top:300px;text-align:center;font-size:120px;font-weight:900;letter-spacing:-.045em;line-height:1.05}
#endLock{position:absolute;left:0;right:0;top:720px;display:flex;justify-content:center;align-items:center;gap:40px;opacity:0}
#endLock .k{height:64px}#endLock .x{font-size:44px;color:#B8C2CC}#endLock .p{font-size:58px;font-weight:900;color:var(--blue);letter-spacing:-.02em}
.bug{position:absolute;right:70px;top:52px;display:flex;align-items:center;gap:14px;padding:10px 18px;border-radius:999px;background:rgba(255,255,255,.78);box-shadow:0 8px 24px rgba(20,33,61,.08);opacity:0}
.bug .k{height:22px}.bug .x{color:#B8C2CC;font-size:18px}.bug .p{font-size:20px;font-weight:900;color:var(--blue)}
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-duration="{{TOTAL}}" data-width="1920" data-height="1080">
  <div id="bgWrap" class="clip" data-start="0" data-duration="{{TOTAL}}" data-track-index="0" style="position:absolute;inset:0">
    <div id="bg"></div><div id="sbgs"></div><div id="sweep"></div>
  </div>
  <audio id="mix" src="assets/final-mix.wav" data-start="0" data-duration="{{TOTAL}}" data-track-index="9"></audio>

  <!-- s1: cold open (3 hits) -> hook line over a product visual -> title lock-up -->
  <div id="s1" class="scene clip" data-start="{{s1_S}}" data-duration="{{s1_D}}" data-track-index="1"><div class="cam">
    <div id="cold"><span class="cw">Scan.</span><span class="cw">Fill.</span><span class="cw b">Send.</span></div>
    <div class="card" id="h_card" style="left:560px;top:250px;width:800px;padding:30px 34px;opacity:0">
      <div style="display:flex;justify-content:space-between;align-items:center"><div style="font-size:26px;font-weight:900">Multi-Point Inspection</div><span class="pill pl-p" style="font-size:16px">READY</span></div>
      <div id="h_rows" style="margin-top:16px;font-size:22px"></div>
    </div>
    <div class="tag ok" id="h_done" style="left:610px;top:760px"><span class="ms">task_alt</span>Filled before the technician starts</div>
    <div id="h_title" style="position:absolute;left:0;right:0;top:360px;text-align:center;font-size:88px;font-weight:900;letter-spacing:-.04em;line-height:1.1">
      <span class="m"><span>Let's</span></span> <span class="m"><span>see</span></span> <span class="m"><span>how</span></span> <span class="m"><span class="b">Smart</span></span> <span class="m"><span class="b">Inspect</span></span><br/>
      <span class="m"><span>works</span></span> <span class="m"><span>with</span></span> <span class="m"><span><img src="assets/logos/mykaarma-logo-dark.png" style="height:70px;vertical-align:-14px" alt="myKaarma" /></span></span></div>
    <div id="h_sub" style="position:absolute;left:0;right:0;top:640px;text-align:center;font-size:30px;font-weight:700;color:var(--grey);opacity:0">Inspections, made easy with <b style="color:var(--blue)">Service Cart</b></div>
  </div></div>

  <!-- s2: how it flows (nodes + wires + packet) -->
  <div id="s2" class="scene clip" data-start="{{s2_S}}" data-duration="{{s2_D}}" data-track-index="1">
    <div class="kicker" id="k2"><i></i>How it flows</div>
    <div class="ttl" id="t2"><span class="m"><span>From</span></span> <span class="m"><span class="o">scan</span></span> <span class="m"><span>to</span></span> <span class="m"><span class="b">inspection.</span></span></div>
    <div class="cam">
      <div class="node" id="n1" style="left:150px"><div class="ic"><span class="ms">document_scanner</span></div><div class="t">A scan arrives</div><div class="s">From the scan lane</div></div>
      <div class="wire" style="left:460px"><i></i></div>
      <div class="node" id="n2" style="left:560px"><div class="ic"><span class="ms">storefront</span></div><div class="t">Right dealership</div><div class="s">Linked once at onboarding</div></div>
      <div class="wire" style="left:870px"><i></i></div>
      <div class="node" id="n3" style="left:970px"><div class="ic"><span class="ms">directions_car</span></div><div class="t">Right car</div><div class="s">Matched by VIN</div></div>
      <div class="wire" style="left:1280px"><i></i></div>
      <div class="node" id="n4" style="left:1380px"><div class="ic" style="background:linear-gradient(135deg,#FFE7D6,#FFC9A6);color:#C2410C"><span class="ms">fact_check</span></div><div class="t">Into the inspection</div><div class="s">Readings, photos, report</div></div>
      <div id="pkt"></div>
    </div>
  </div>

  <!-- s3: real product UI in a browser frame, cursor clicks a row -->
  <div id="s3" class="scene clip" data-start="{{s3_S}}" data-duration="{{s3_D}}" data-track-index="1">
    <div class="kicker" id="k3"><i></i>Route sheet</div>
    <div class="ttl" id="t3"><span class="m"><span>Scanned</span></span> <span class="m"><span>cars</span></span> <span class="m"><span class="b">light up.</span></span></div>
    <div class="cam">
      <div class="win" id="w3" style="left:200px;top:240px;width:1520px">
        <div class="bar"><i></i><i></i><i></i><span><span class="ms" style="font-size:16px">lock</span>app.mykaarma.com/service-cart</span></div>
        <!-- real capture: <img class="shot" src="assets/ui/routesheet.png" alt="" />  (sanitized, 2x) -->
        <div id="rs" style="height:600px;position:relative;background:#fff"></div>
      </div>
      <svg class="cursor" id="cur3" viewBox="0 0 24 24"><path d="M4 2l16 9.5-7 1.6-3.6 6.9z" fill="#ED6D22" stroke="#fff" stroke-width="1.8" stroke-linejoin="round"/></svg>
      <div class="ripple" id="rp3"></div>
    </div>
    <!-- tags/chips live OUTSIDE the .cam: camera zooms would push them off-frame -->
    <div class="tag blue" id="tag3" style="left:1250px;top:960px"><span class="ms">bolt</span>Data imported from scan</div>
  </div>

  <!-- s4: product replica fills itself, then the technician overrides one value -->
  <div id="s4" class="scene clip" data-start="{{s4_S}}" data-duration="{{s4_D}}" data-track-index="1">
    <div class="kicker" id="k4"><i></i>Inspection</div>
    <div class="ttl" id="t4"><span class="m"><span>It</span></span> <span class="m"><span class="b">fills</span></span> <span class="m"><span class="b">itself.</span></span></div>
    <div class="cam">
      <div class="card solid" id="sec4" style="left:260px;top:260px;width:1400px;height:560px"><div id="sec4in" style="position:absolute;inset:0"></div></div>
      <svg class="cursor" id="cur4" viewBox="0 0 24 24"><path d="M4 2l16 9.5-7 1.6-3.6 6.9z" fill="#ED6D22" stroke="#fff" stroke-width="1.8" stroke-linejoin="round"/></svg>
      <div class="ripple" id="rp4"></div>
    </div>
    <div class="tag blue" id="tag4" style="left:900px;top:960px"><span class="ms">edit</span>Technician edits · their value wins</div>
  </div>

  <!-- s5: customer phone -->
  <div id="s5" class="scene clip" data-start="{{s5_S}}" data-duration="{{s5_D}}" data-track-index="1">
    <div class="kicker" id="k5"><i></i>Customer</div>
    <div class="ttl" id="t5"><span class="m"><span>Straight</span></span> <span class="m"><span>to</span></span> <span class="m"><span class="o">their pocket.</span></span></div>
    <div class="cam">
      <div class="phone" id="ph5" style="left:1180px;top:150px"><div class="scr"><div class="notch"></div>
        <div class="sms" style="position:absolute;inset:0"><div class="hdr"><div class="av">DM</div><b>Demo Motors of Springfield</b></div>
          <div class="typing" id="ty5"><i></i><i></i><i></i></div>
          <div class="bub" id="bub5">Hi Jordan, your BMW X5 inspection is ready. View your report: <a>mkr.ly/r-8Fq2</a></div></div></div></div>
      <div class="tag blue" id="f5a" style="left:220px;top:420px"><span class="ms">sms</span>Text or email, their preferred channel</div>
      <div class="tag blue" id="f5b" style="left:220px;top:540px"><span class="ms">link</span>One tap opens the report</div>
    </div>
  </div>

  <!-- s6: ending -->
  <div id="s6" class="scene clip" data-start="{{s6_S}}" data-duration="{{s6_D}}" data-track-index="1"><div class="cam">
    <div id="endT"><span class="m"><span>Scan</span></span> <span class="m"><span>once.</span></span><br/><span class="m"><span class="b">See</span></span> <span class="m"><span class="b">it</span></span> <span class="m"><span class="b">everywhere.</span></span></div>
    <div id="endLock"><span class="p">Smart Inspect</span><span class="x">×</span><img class="k" src="assets/logos/mykaarma-logo-dark.png" alt="myKaarma" /></div>
  </div></div>

  <div id="bugWrap" class="clip" data-start="{{BUG_S}}" data-duration="{{BUG_D}}" data-track-index="2" style="position:absolute;inset:0;pointer-events:none"><div class="bug" id="bug"><span class="p">Smart Inspect</span><span class="x">×</span><img class="k" src="assets/logos/mykaarma-logo-dark.png" alt="" /></div></div>
  <div id="flashWrap" class="clip" data-start="0" data-duration="{{TOTAL}}" data-track-index="3" style="position:absolute;inset:0;pointer-events:none"><div id="flash"></div></div>
</div>

<script>
  const T = {{T}}, D = {{D}}, TOTAL = {{TOTAL}};
  const SC = {{SCENES}};                         // {s1:{s,e,first}, ...} from build.py
  const W = (i, f = 0) => T[i] + D[i] * f;       // time at fraction f of voiceover line i: sync every beat to words

  // ---------- deterministic DOM builders (no Math.random, no Date) ----------
  const READ = [['Front Left', '7.0', 'p'], ['Front Right', '6.0', 'p'], ['Rear Left', '4.0', 'c'], ['Rear Right', '2.0', 'f']];
  const PL = { p: 'PASS', c: 'CAUTION', f: 'FAIL' }, BT = { f: 'Fail', c: 'Caution', p: 'Pass' };
  document.getElementById('h_rows').innerHTML = READ.map(([n, v, s]) => `<div style="display:grid;grid-template-columns:1fr 120px 130px;align-items:center;padding:12px 0;border-top:1px solid #EEF0F2"><span>${n}</span><span class="hv" style="opacity:0;font-weight:900;text-align:right">${v}/32"</span><span style="text-align:right"><span class="hv pill pl-${s}" style="opacity:0">${PL[s]}</span></span></div>`).join('');
  document.getElementById('rs').innerHTML = ['Jordan Lee · BMW X5', 'Maya Chen · Audi Q5', 'Ethan Brooks · Ford F-150', 'Priya Shah · Honda CR-V', 'Chris Moore · Toyota Camry', 'Olivia Grant · Kia Telluride', 'Evan Ross · Mazda CX-5', 'Dana White · Tesla Model Y'].map((n, i) => `<div style="height:64px;display:flex;align-items:center;gap:24px;padding:0 28px;border-bottom:1px solid #EEF0F2;font-size:20px;background:${i % 2 ? '#FBFCFD' : '#fff'}"><span style="width:90px;color:#8A96A3" class="mono">482${13 + i}</span><span style="flex:1">${n}</span>${i < 3 ? '<span class="pill pl-p" style="background:#ED6D22">SCANNED</span>' : '<span style="width:96px"></span>'}<span style="width:160px;color:#535862">In progress</span></div>`).join('');
  (function () {
    let h = `<div style="position:absolute;left:36px;top:26px;font-size:26px;font-weight:900">Tire Tread Depth</div>`;
    READ.forEach(([n, v, s], i) => { const x = 36 + (i % 2) * 680, y = 100 + Math.floor(i / 2) * 200;
      h += `<div class="lab" style="left:${x}px;top:${y}px">${n} Groove</div><div class="inp" style="left:${x}px;top:${y + 26}px"><span class="gv" ${i === 2 ? 'id="old4"' : ''} style="opacity:0">${v}</span>${i === 2 ? '<span id="new4" style="position:absolute;left:12px;opacity:0">3.5</span>' : ''}</div>`;
      h += `<div class="lab" style="left:${x + 200}px;top:${y}px">${n} Health</div>` + ['f', 'c', 'p'].map((k, j) => `<div class="hb ${k}" style="left:${x + 200 + j * 128}px;top:${y + 26}px">${BT[k]}${k === s ? `<div class="fill hf">${BT[k]}</div>` : ''}</div>`).join('');
    });
    document.getElementById('sec4in').innerHTML = h;
  })();
  document.querySelectorAll('.card, .node').forEach(el => { const sh = document.createElement('div'); sh.className = 'sheen'; el.appendChild(sh); });
  // one soft solid colour per scene (keys must match vo/script.json scenes; missing ones fall back to cream)
  const SBG = { s1: '#FFF6EE', s2: '#DDEBF7', s3: '#F3EEE6', s4: '#DCEFE3', s5: '#FFE6D5', s6: '#FFF6EE' };
  document.getElementById('sbgs').innerHTML = Object.keys(SC).map(k => `<div class="sbg" id="bg_${k}" style="background:${SBG[k] || '#FFF8F2'}"></div>`).join('');
  ['cur3', 'cur4'].forEach(id => { const c = document.getElementById(id); for (let k = 1; k <= 3; k++) { const g = c.cloneNode(true); g.id = id + 'g' + k; g.setAttribute('class', 'ghost'); c.parentNode.insertBefore(g, c); } });

  // ---------- motion vocabulary ----------
  const tl = gsap.timeline({ paused: true });
  const E = 'power3.out', IO = 'power3.inOut', BK = 'back.out(1.7)';
  gsap.set('.tag, .node', { y: 40 }); gsap.set('.wire i', { scaleX: 0 });
  const cam = (s, cx, cy, sc, t, d = 1.4, ease = IO) => tl.to(`#${s} .cam`, { x: (960 - cx) * sc, y: (540 - cy) * sc, scale: sc, duration: d, ease }, t);
  const camSet = (s, cx, cy, sc, t) => tl.set(`#${s} .cam`, { x: (960 - cx) * sc, y: (540 - cy) * sc, scale: sc }, t);
  const sceneIn = (s, t = SC[s].s) => tl.fromTo(`#${s}`, { opacity: 0, scale: 0.93, filter: 'blur(18px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: 0.85, ease: E }, t);
  const sceneOut = (s, t = SC[s].e - 0.65) => tl.to(`#${s}`, { opacity: 0, scale: 1.07, filter: 'blur(18px)', duration: 0.65, ease: 'power2.in' }, t);
  const words = (sel, t, gap = 0.1) => tl.to(`${sel} .m>span`, { y: 0, duration: 0.7, ease: E, stagger: gap }, t);
  const head = (s, t) => { tl.fromTo(`#k${s.slice(1)}`, { opacity: 0, x: -30 }, { opacity: 1, x: 0, duration: 0.6, ease: E }, t - 0.2); words(`#t${s.slice(1)}`, t); };
  const show = (sel, t, d = 0.7, ease = BK) => tl.to(sel, { opacity: 1, y: 0, x: 0, scale: 1, duration: d, ease }, t);
  const hide = (sel, t, d = 0.4) => tl.to(sel, { opacity: 0, duration: d, ease: 'power2.in' }, t);
  const headOff = (s, t) => tl.to(`#t${s.slice(1)}, #k${s.slice(1)}`, { opacity: 0, y: -12, duration: 0.5, ease: 'power2.in' }, t); // before a zoom in app scenes
  const sheenAt = (sel, t) => tl.fromTo(`${sel} > .sheen`, { opacity: 1, xPercent: -120 }, { xPercent: 330, opacity: 1, duration: 1.1, ease: 'power2.inOut', immediateRender: false }, t);
  const flash = (t, o = 0.5) => tl.fromTo('#flash', { opacity: 0 }, { keyframes: [{ opacity: o, duration: 0.12 }, { opacity: 0, duration: 0.55 }], immediateRender: false }, t);
  const sweep = (t) => tl.fromTo('#sweep', { x: -800, opacity: 0.9 }, { x: 2400, opacity: 0.9, duration: 1.6, ease: 'power2.inOut', immediateRender: false }, t);
  const GH = (id) => [1, 2, 3].map(k => `#${id}g${k}`);
  const curAt = (sel, x, y, t) => { tl.fromTo(sel, { opacity: 0, x, y }, { opacity: 1, duration: 0.25, immediateRender: false }, t); GH(sel.slice(1)).forEach(g => tl.set(g, { x, y }, t)); };
  const mv = (sel, x, y, t, d = 0.9) => { tl.to(sel, { x, duration: d, ease: IO }, t); tl.to(sel, { y, duration: d, ease: 'sine.inOut' }, t);
    GH(sel.slice(1)).forEach((g, k) => { tl.to(g, { x, y, duration: d, ease: IO }, t + 0.025 * (k + 1)); tl.to(g, { keyframes: [{ opacity: 0.16 - k * 0.05, duration: 0.15 }, { opacity: 0.16 - k * 0.05, duration: Math.max(d - 0.4, 0.05) }, { opacity: 0, duration: 0.25 }] }, t); }); };
  const click = (cur, rp, x, y, t) => { tl.to(cur, { keyframes: [{ scale: 0.8, duration: 0.08 }, { scale: 1, duration: 0.14 }] }, t); tl.fromTo(rp, { x, y, opacity: 0.95, scale: 0.3 }, { x, y, opacity: 0, scale: 1.6, duration: 0.65, ease: 'power2.out', immediateRender: false }, t); };
  // pointer focus: the cursor glides to the target's centre and the camera leans in (more for small targets),
  // then unfocus() lets go. box = [x, y, w, h] in scene px (for captures: from BOXES, see reference/capture.md).
  // Shows the cursor from `from` if given. Replaces outline glows.
  const focus = (sid, [x, y, w, h], t, from) => { const cur = `#cur${sid.slice(1)}`, cx = x + w / 2, cy = y + h / 2;
    const Z = Math.max(1.15, Math.min(1.32, 1440 * 0.74 / w, 900 * 0.6 / h));
    if (from) curAt(cur, from[0], from[1], t - 0.75); mv(cur, cx - 6, cy - 4, t - 0.45, 0.75); cam(sid, cx, cy, Z, t - 0.45, 0.95); return [cx, cy]; };
  const unfocus = (sid, t) => { hide(`#cur${sid.slice(1)}`, t, 0.35); cam(sid, 960, 540, 1, t, 1.0); };
  const count = (sel, t, d = 0.8, dec = 0) => document.querySelectorAll(sel).forEach((el, k) => { const to = parseFloat(el.dataset.to ?? el.textContent); el.dataset.to = to; const o = { v: 0 };
    tl.fromTo(o, { v: 0 }, { v: to, duration: d, ease: 'power2.out', immediateRender: false, onUpdate: () => { el.textContent = o.v.toFixed(dec); } }, t + k * 0.12); });

  // background: scene colours wipe in from alternating sides, just ahead of each scene
  tl.set('#bg_s1', { clipPath: 'inset(0 0% 0 0)' }, 0);
  Object.keys(SC).slice(1).forEach((k, n) => tl.fromTo(`#bg_${k}`, { clipPath: n % 2 ? 'inset(0 0 0 100%)' : 'inset(0 100% 0 0)' }, { clipPath: 'inset(0 0% 0 0%)', duration: 0.75, ease: IO, immediateRender: false }, SC[k].s - 0.2));
  tl.to('#bug', { opacity: 1, duration: 0.6 }, SC.s2.s + 0.6);

  /* s1 cold open -> hook -> title */
  tl.set('#s1', { opacity: 1 }, 0); camSet('s1', 960, 540, 1, 0);
  [0.15, 0.62, 1.09].forEach((x, k) => tl.fromTo(`#cold .cw:nth-child(${k + 1})`, { opacity: 0, scale: 1.6, filter: 'blur(14px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: 0.35, ease: 'expo.out' }, x));
  flash(1.09, 0.35); hide('#cold', 1.75, 0.35);
  tl.fromTo('#h_card', { opacity: 0, y: 60, scale: 0.94 }, { opacity: 1, y: 0, scale: 1, duration: 0.8, ease: E }, 1.9);
  tl.fromTo('#h_card .hv', { opacity: 0, y: 10 }, { opacity: 1, y: 0, duration: 0.4, ease: E, stagger: 0.12 }, W(0, 0.35));
  sheenAt('#h_card', W(0, 0.6)); show('#h_done', W(0, 0.8));
  cam('s1', 960, 520, 1.06, 1.9, D[0] + 0.5, 'power1.inOut');
  hide('#h_card, #h_done', W(1, 0) - 0.3, 0.35); words('#h_title', W(1, 0.02), 0.08); sweep(W(1, 0.1));
  tl.to('#h_sub', { opacity: 1, duration: 0.6 }, W(1, 0.75)); sceneOut('s1');

  /* s2 flow */
  sceneIn('s2'); head('s2', W(2, 0));
  ['#n1', '#n2', '#n3', '#n4'].forEach((n, k) => show(n, W(3, 0.05 + k * 0.22)));
  document.querySelectorAll('#s2 .wire i').forEach((w, k) => tl.to(w, { scaleX: 1, duration: 0.45, ease: IO }, W(3, 0.16 + k * 0.22)));
  tl.fromTo('#pkt', { x: 440, opacity: 0 }, { keyframes: [{ x: 440, opacity: 1, duration: 0.15 }, { x: 1360, duration: D[3] * 0.62, ease: 'none' }, { opacity: 0, duration: 0.2 }], immediateRender: false }, W(3, 0.15));
  sheenAt('#n4', W(3, 0.9)); sceneOut('s2');

  /* s3 UI + cursor */
  sceneIn('s3'); head('s3', W(4, 0)); camSet('s3', 960, 600, 1, SC.s3.s);
  tl.fromTo('#w3', { opacity: 0, y: 80 }, { opacity: 1, y: 0, duration: 0.9, ease: E }, SC.s3.s + 0.2);
  headOff('s3', W(4, 0.45)); focus('s3', [224, 404, 1472, 64], W(4, 0.6), [1500, 900]); show('#tag3', W(4, 0.75));
  mv('#cur3', 640, 425, W(5, 0.05), 0.8); click('#cur3', '#rp3', 652, 440, W(5, 0.3));
  cam('s3', 760, 430, 1.35, W(5, 0.35), 1.2); sceneOut('s3');

  /* s4 fill + override */
  sceneIn('s4'); head('s4', W(6, 0) - 0.4);
  tl.fromTo('#sec4', { opacity: 0, y: 70 }, { opacity: 1, y: 0, duration: 0.8, ease: E }, SC.s4.s + 0.2);
  tl.fromTo('#sec4 .gv', { opacity: 0, y: 12 }, { opacity: 1, y: 0, duration: 0.4, ease: E, stagger: 0.18, immediateRender: false }, W(6, 0.1)); count('#sec4 .gv', W(6, 0.1), 0.7, 1);
  tl.fromTo('#sec4 .hf', { opacity: 0, scale: 0.7 }, { opacity: 1, scale: 1, duration: 0.45, ease: 'back.out(2)', stagger: 0.18, immediateRender: false }, W(6, 0.2));
  headOff('s4', W(6, 0.45)); const [fx, fy] = focus('s4', [292, 582, 158, 54], W(6, 0.62), [900, 900]); click('#cur4', '#rp4', fx, fy, W(6, 0.66));
  hide('#old4', W(6, 0.7), 0.15); tl.to('#new4', { opacity: 1, duration: 0.2 }, W(6, 0.74)); show('#tag4', W(6, 0.78));
  sceneOut('s4');

  /* s5 phone */
  sceneIn('s5'); head('s5', W(7, 0) - 0.3);
  tl.fromTo('#ph5', { opacity: 0, y: 120, rotation: 4 }, { opacity: 1, y: 0, rotation: 0, duration: 0.9, ease: E }, SC.s5.s + 0.2);
  tl.to('#ty5', { opacity: 1, duration: 0.2 }, W(7, 0.05)); hide('#ty5', W(7, 0.35), 0.15);
  tl.fromTo('#bub5', { opacity: 0, y: 20, scale: 0.9 }, { opacity: 1, y: 0, scale: 1, duration: 0.5, ease: BK }, W(7, 0.4));
  show('#f5a', W(7, 0.45)); show('#f5b', W(7, 0.7)); sceneOut('s5');

  /* s6 ending: each line lands on its own spoken words */
  sceneIn('s6'); camSet('s6', 960, 540, 1.05, SC.s6.s); cam('s6', 960, 540, 1.0, SC.s6.s, TOTAL - SC.s6.s, 'power1.out');
  [[1, 0], [2, 0.18], [3, 0.5], [4, 0.6], [5, 0.7]].forEach(([n, f]) => tl.to(`#endT .m:nth-of-type(${n})>span`, { y: 0, duration: 0.55, ease: E }, W(8, f)));
  flash(W(8, 0), 0.3); tl.fromTo('#endLock', { opacity: 0, y: 30, scale: 0.9 }, { opacity: 1, y: 0, scale: 1, duration: 0.8, ease: BK }, W(8, 1) + 0.2);
  tl.to('#s6', { opacity: 0, duration: 0.6 }, TOTAL - 0.7);

  window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl; tl.seek(0);
</script>
</body>
</html>
