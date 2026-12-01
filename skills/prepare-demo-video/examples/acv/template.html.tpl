<!doctype html>
<html lang="en">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=1920, height=1080" />
<link rel="preconnect" href="https://fonts.googleapis.com" />
<link href="https://fonts.googleapis.com/css2?family=Lato:wght@400;700;900&family=JetBrains+Mono:wght@400;600&display=block" rel="stylesheet" />
<link href="https://fonts.googleapis.com/css2?family=Material+Symbols+Rounded:opsz,wght,FILL,GRAD@24,500,1,0&display=block" rel="stylesheet" />
<script src="https://cdn.jsdelivr.net/npm/gsap@3.14.2/dist/gsap.min.js"></script>
<style>
:root{--blue:#0377B3;--blue2:#D3E4F1;--grey:#535862;--orange:#ED6D22;--ink:#14213D;--line:#E3E7EB;--ok:#2E9E44;--failc:#A61B1B;--cauc:#F2C14E;--passc:#3E9B2F}
*{margin:0;padding:0;box-sizing:border-box}
html,body{width:1920px;height:1080px;overflow:hidden;background:#FFF8F2}
#root{position:relative;width:1920px;height:1080px;overflow:hidden;font-family:Lato,sans-serif;color:var(--ink);background:#FFF8F2}
.ms{font-family:'Material Symbols Rounded';font-weight:normal;font-style:normal;line-height:1;display:inline-block;white-space:nowrap}
.mono{font-family:'JetBrains Mono',monospace}
/* background */
#bg{position:absolute;inset:0;background:linear-gradient(125deg,#FFF3E8 0%,#FFF9F4 30%,#F2F8FD 62%,#E6F2FB 100%)}
.orb{position:absolute;border-radius:50%;filter:blur(110px)}
#o1{width:900px;height:900px;left:-260px;top:-300px;background:radial-gradient(circle,#FFB27A 0%,rgba(255,178,122,0) 70%);opacity:.75}
#o2{width:1000px;height:1000px;right:-320px;bottom:-380px;background:radial-gradient(circle,#7FC3EE 0%,rgba(127,195,238,0) 70%);opacity:.7}
#o3{width:620px;height:620px;left:780px;top:520px;background:radial-gradient(circle,#D9EE8C 0%,rgba(217,238,140,0) 70%);opacity:.45}
#o4{width:520px;height:520px;right:240px;top:-160px;background:radial-gradient(circle,#FFC9A6 0%,rgba(255,201,166,0) 70%);opacity:.55}
#grid{position:absolute;left:-60px;top:-60px;width:2040px;height:1900px;background-image:linear-gradient(rgba(3,119,179,.07) 1px,transparent 1px),linear-gradient(90deg,rgba(3,119,179,.07) 1px,transparent 1px);background-size:60px 60px;-webkit-mask-image:radial-gradient(ellipse 75% 70% at 50% 45%,#000 30%,transparent 85%);mask-image:radial-gradient(ellipse 75% 70% at 50% 45%,#000 30%,transparent 85%)}
#sweep{position:absolute;top:-300px;left:0;width:600px;height:1700px;transform:rotate(20deg);opacity:0;background:linear-gradient(90deg,rgba(255,255,255,0) 0%,rgba(255,255,255,.55) 48%,rgba(255,255,255,.85) 50%,rgba(255,255,255,.55) 52%,rgba(255,255,255,0) 100%);mix-blend-mode:soft-light}
#flash{position:absolute;inset:0;background:radial-gradient(circle at 50% 50%,#fff 0%,rgba(255,255,255,0) 70%);opacity:0}
.scene{position:absolute;inset:0;opacity:0}
.cam{position:absolute;inset:0;transform-origin:960px 540px}
.kicker{position:absolute;left:110px;top:70px;display:flex;align-items:center;gap:14px;font-size:21px;font-weight:900;letter-spacing:.2em;text-transform:uppercase;color:var(--orange);opacity:0}
.kicker i{width:12px;height:12px;border-radius:50%;background:var(--orange);box-shadow:0 0 0 6px rgba(237,109,34,.18);display:block}
.ttl{position:absolute;left:104px;top:108px;font-size:62px;font-weight:900;letter-spacing:-.025em;line-height:1.04;white-space:nowrap}
.m{display:inline-block;overflow:hidden;vertical-align:top;padding-bottom:8px}
.m>span{display:inline-block;transform:translateY(110%)}
.b{color:var(--blue)}.o{color:var(--orange)}
.card{position:absolute;background:#fff;border-radius:20px;box-shadow:0 30px 80px rgba(20,33,61,.15),0 4px 14px rgba(20,33,61,.06);border:1px solid var(--line)}
.tag{position:absolute;display:flex;align-items:center;gap:12px;padding:14px 22px;border-radius:16px;background:#fff;box-shadow:0 18px 40px rgba(20,33,61,.14);font-size:24px;font-weight:900;opacity:0;white-space:nowrap}
.tag .ms{font-size:30px}.tag img{height:26px}
.tag.ok{color:var(--ok)}.tag.blue{color:var(--blue)}.tag.or{color:var(--orange)}
.cursor{position:absolute;left:0;top:0;width:46px;height:46px;opacity:0;z-index:60;filter:drop-shadow(0 8px 12px rgba(0,0,0,.28))}
.ripple{position:absolute;left:0;top:0;width:76px;height:76px;margin:-38px 0 0 -38px;border-radius:50%;background:rgba(3,119,179,.25);border:3px solid var(--blue);opacity:0;z-index:59}
.glow{position:absolute;border-radius:12px;box-shadow:0 0 0 4px var(--orange),0 0 0 12px rgba(237,109,34,.18),0 0 40px rgba(237,109,34,.4);opacity:0;pointer-events:none}
.win{position:absolute;border-radius:20px;overflow:hidden;background:#fff;box-shadow:0 40px 90px rgba(20,33,61,.18);opacity:0}
.win .bar{height:44px;background:#F6F8FA;border-bottom:1px solid var(--line);display:flex;align-items:center;gap:9px;padding:0 18px}
.win .bar i{width:13px;height:13px;border-radius:50%;display:block}.win .bar i:nth-child(1){background:#FF6159}.win .bar i:nth-child(2){background:#FFBD2E}.win .bar i:nth-child(3){background:#28C941}
.win .bar span{margin-left:18px;height:28px;flex:1;max-width:520px;border-radius:8px;background:#fff;border:1px solid var(--line);font-size:15px;color:#7A8594;display:flex;align-items:center;gap:8px;padding:0 12px}
.win img.shot{display:block;width:100%}
.win img.alt{position:absolute;left:0;top:44px;width:100%;opacity:0}

/* ---- replica: MPI ACV section ---- */
.sec{position:absolute;width:1500px;font-family:Lato,sans-serif}
.sec .hd{position:absolute;left:0;top:0;right:0;height:56px;display:flex;align-items:center;justify-content:space-between}
.sec .hd .t{font-size:24px;font-weight:700;letter-spacing:.04em;color:#1b1b1b}
.btn{position:absolute;height:44px;display:flex;align-items:center;justify-content:center;gap:8px;border-radius:8px;font-size:16px;font-weight:700;letter-spacing:.04em;white-space:nowrap}
.btn.ter{border:1.5px solid #8FB6D3;color:var(--blue);background:#fff}
.btn.sec2{background:#D8E6F1;color:#245E8A;border:1.5px solid #D8E6F1}
.btn.green{background:#2E8B2E;color:#fff}
.btn.pri{background:var(--blue);color:#fff}
.btn img{height:22px}
.tbl{position:absolute;left:0;top:64px;right:0;border:1px solid #DADDE0;border-radius:6px;background:#fff;overflow:hidden}
.tbl .th{height:52px;display:flex;align-items:center;font-size:17px;color:#5d6370;border-bottom:1px solid #E3E5E8;position:relative}
.tbl .row{position:relative;background:#FCF7F3}
.lab{position:absolute;font-size:13.5px;letter-spacing:.06em;color:#333}
.inp{position:absolute;width:190px;height:44px;border:1.5px solid #8A8F96;border-radius:6px;background:#fff;font-size:20px;display:flex;align-items:center;padding-left:10px}
.inp span{opacity:0}
.unit{position:absolute;font-size:11px;letter-spacing:.08em;color:#333}
.hb{position:absolute;width:122px;height:44px;border-radius:6px;display:flex;align-items:center;justify-content:center;font-size:18px;background:#fff}
.hb.f{border:1.5px solid #B23A3A}.hb.c{border:1.5px solid #E7C35A}.hb.p{border:1.5px solid #3E8E2E}
.hb .fill{position:absolute;inset:-1.5px;border-radius:6px;display:flex;align-items:center;justify-content:center;opacity:0}
.hb.f .fill{background:var(--failc);color:#fff}.hb.c .fill{background:var(--cauc);color:#1b1b1b}.hb.p .fill{background:var(--passc);color:#fff}

/* ---- replica: available scans dialog ---- */
#dlg{position:absolute;left:460px;top:200px;width:1000px;height:680px;border-radius:14px;background:#fff;box-shadow:0 50px 120px rgba(20,33,61,.35);overflow:hidden;opacity:0}
#dlg .dh{height:64px;background:#5f6366;color:#fff;display:flex;align-items:center;gap:14px;padding:0 22px;font-size:22px;font-weight:700}
#dlg .dh img{height:24px;filter:brightness(1.1)}
.si{position:absolute;left:20px;width:290px;height:86px;border-radius:10px;border:1.5px solid #E1E4E8;padding:14px 16px;background:#fff}
.si b{display:block;font-size:17px}.si span{font-size:15px;color:#555}
.si .sel{position:absolute;inset:-1.5px;border-radius:10px;border:2px solid var(--blue);background:rgba(3,119,179,.07);opacity:0}
.ptb{position:absolute;left:350px;top:150px;width:620px;border:1px solid #E1E4E8;border-radius:8px;overflow:hidden}
.ptb div{height:50px;display:flex;align-items:center;border-top:1px solid #EEF0F2;font-size:16px;padding-left:16px}
.ptb div:first-child{border-top:none;background:#F6F7F8;font-weight:700;color:#444}
.ptb span{width:33%}
.pill{display:inline-block;padding:3px 10px;border-radius:4px;font-size:12px;font-weight:900;color:#fff}
.pl-p{background:var(--passc)}.pl-c{background:var(--cauc);color:#1b1b1b}.pl-f{background:var(--failc)}

/* phones */
.phone{position:absolute;width:404px;height:840px;border-radius:62px;background:#0F1117;padding:16px;box-shadow:0 50px 100px rgba(20,33,61,.3);opacity:0}
.phone .scr{position:relative;width:100%;height:100%;border-radius:48px;overflow:hidden;background:#fff}
.phone .notch{position:absolute;left:50%;top:10px;width:120px;height:32px;margin-left:-60px;border-radius:20px;background:#0F1117;z-index:5}
.phone img.pg{position:absolute;left:0;top:0;width:100%}
.sms{position:absolute;inset:0;background:#fff}
.sms .hdr{height:128px;background:#F7F8FA;border-bottom:1px solid var(--line);display:flex;flex-direction:column;align-items:center;justify-content:flex-end;padding-bottom:12px}
.sms .av{width:50px;height:50px;border-radius:50%;background:linear-gradient(135deg,#0377B3,#3BA3DB);color:#fff;display:flex;align-items:center;justify-content:center;font-weight:900;font-size:19px}
.sms .hdr b{font-size:15px;margin-top:6px}
.bub{position:absolute;left:16px;top:160px;width:300px;padding:16px 18px;border-radius:22px 22px 22px 6px;background:#E9EDF1;font-size:17px;line-height:1.42;opacity:0}
.bub a{color:var(--blue);font-weight:900;text-decoration:underline}
.typing{position:absolute;left:16px;top:160px;padding:16px 20px;border-radius:22px;background:#E9EDF1;display:flex;gap:6px;opacity:0}
.typing i{width:10px;height:10px;border-radius:50%;background:#98A3AE;display:block}
.fact{position:absolute;left:150px;display:flex;align-items:center;gap:24px;opacity:0}
.fact .ic{width:84px;height:84px;border-radius:24px;background:#fff;box-shadow:0 18px 40px rgba(20,33,61,.12);color:var(--blue);display:flex;align-items:center;justify-content:center}
.fact .ic .ms{font-size:46px}
.fact .tx{font-size:44px;font-weight:900;letter-spacing:-.02em}
.fact .tx small{display:block;font-size:22px;font-weight:400;color:var(--grey);letter-spacing:0;margin-top:4px}
.wheel{position:absolute;border-radius:14px;overflow:hidden;box-shadow:0 10px 26px rgba(20,33,61,.18)}
.wheel img{width:100%;height:100%;object-fit:cover;display:block}
.wheel em{position:absolute;left:8px;bottom:8px;font-style:normal;font-size:13px;font-weight:900;color:#fff;background:rgba(15,27,45,.55);padding:3px 9px;border-radius:6px}
.node{position:absolute;z-index:6;top:470px;width:290px;height:280px;padding:28px 26px;border-radius:24px;background:#fff;box-shadow:0 26px 60px rgba(20,33,61,.13);opacity:0}
.node .ic{width:76px;height:76px;border-radius:20px;display:flex;align-items:center;justify-content:center;background:linear-gradient(135deg,#E3F1FA,#CFE6F5);color:var(--blue)}
.node .ic .ms{font-size:42px}
.node .t{margin-top:22px;font-size:28px;font-weight:900;line-height:1.12}
.node .s{margin-top:10px;font-size:19px;color:var(--grey);line-height:1.35}
.node .num{position:absolute;right:22px;top:22px;font-size:16px;font-weight:900;color:#B6C2CF;letter-spacing:.1em}
.wire{position:absolute;top:608px;height:5px;width:80px;border-radius:5px;background:#DCE4EC;overflow:hidden}
.wire i{position:absolute;inset:0;background:linear-gradient(90deg,#ED6D22,#0377B3);transform-origin:left}
#pkt{position:absolute;left:0;top:597px;width:26px;height:26px;border-radius:50%;background:#ED6D22;box-shadow:0 0 0 10px rgba(237,109,34,.2),0 0 30px rgba(237,109,34,.6);opacity:0;z-index:5}
.mini{position:absolute;left:24px;right:24px;bottom:20px;border:1px solid var(--line);border-radius:10px;overflow:hidden;font-size:13px}
.mini div{display:flex;justify-content:space-between;align-items:center;padding:5px 10px;border-top:1px solid #F0F2F4}
.mini div:first-child{border-top:none;background:#F6F8FA;font-weight:900;color:#555}
/* S3 contract */
#json{position:absolute;left:90px;top:250px;width:800px;padding:28px 32px;border-radius:24px;background:#0F1B2D;box-shadow:0 40px 90px rgba(15,27,45,.35);opacity:0}
#json .hd{display:flex;align-items:center;gap:12px;font-size:17px;font-weight:900;letter-spacing:.18em;color:#FFB27A;height:36px}
#json .hd img{height:22px}
#json .ln{height:40px;line-height:40px;font-size:20px;color:#8EA4BD;white-space:pre;border-radius:8px;padding:0 10px;margin:0 -10px;opacity:0}
#json .k{color:#7CC4F0}#json .v{color:#FFC98A}#json .p{color:#566C88}
.slot{position:absolute;left:960px;top:250px;width:880px;height:640px;opacity:0}
.slot .lab2{font-size:20px;font-weight:900;letter-spacing:.16em;color:var(--blue);text-transform:uppercase;display:flex;gap:12px;align-items:center}
.slot .lab2 .ms{font-size:26px;color:var(--orange)}
.slot .from{margin-top:6px;font-size:18px;color:var(--grey)}
.slot .from b{font-family:'JetBrains Mono',monospace;color:var(--orange);font-weight:600}
.idpill{position:absolute;padding:20px 26px;border-radius:18px;background:#fff;box-shadow:0 20px 50px rgba(20,33,61,.14);border:1px solid var(--line)}
.idpill small{display:block;font-size:14px;font-weight:900;letter-spacing:.14em;color:#8A96A3;text-transform:uppercase}
.idpill b{display:block;font-size:28px;margin-top:6px}
.idpill img{height:26px;vertical-align:middle;margin-right:10px}
#progress{position:absolute;left:90px;top:950px;display:flex;gap:14px}
#progress div{display:flex;align-items:center;gap:8px;padding:10px 18px;border-radius:999px;background:#fff;box-shadow:0 10px 24px rgba(20,33,61,.1);font-size:18px;font-weight:900;color:#9AA6B2;opacity:.35}
#progress .ms{font-size:22px}
.tire4{position:absolute;width:190px;height:130px;border-radius:16px;background:#fff;box-shadow:0 14px 34px rgba(20,33,61,.12);border:1px solid var(--line);padding:16px 18px}
.tire4 small{font-size:14px;font-weight:900;letter-spacing:.1em;color:#8A96A3}
.tire4 .val{position:relative;height:50px;margin-top:8px;font-size:40px;font-weight:900}
.tire4 .val span{position:absolute;left:0;top:0}
.seg{position:absolute;display:flex;border:1.5px solid #C9CED4;border-radius:10px;overflow:hidden;background:#fff}
.seg span{position:relative;padding:10px 22px;font-size:18px;font-weight:700;color:#4a4f57;border-left:1px solid #E2E5E9}
.seg span:first-child{border-left:none}
.seg span i{position:absolute;inset:0;background:var(--blue);opacity:0}
.seg span b{position:relative;font-weight:700}
.thr{position:absolute;padding:10px 18px;border-radius:10px;font-family:'JetBrains Mono',monospace;font-size:20px;font-weight:600;color:#fff}
/* S4 */
#axis{position:absolute;left:190px;top:700px;width:1540px;height:6px;border-radius:6px;background:#DCE4EC}
.tick{position:absolute;top:688px;width:3px;height:30px;border-radius:2px;background:#C3CDD8}
.tlab{position:absolute;top:732px;width:120px;margin-left:-60px;text-align:center;font-size:19px;font-weight:700;color:#8A96A3}
#win10{position:absolute;left:750px;top:650px;width:980px;height:106px;border-radius:22px;background:linear-gradient(90deg,rgba(3,119,179,.06),rgba(3,119,179,.14));border:3px dashed var(--blue);transform-origin:right center}
#ten{position:absolute;left:760px;top:790px;display:flex;align-items:baseline;gap:16px;opacity:0}
#ten .n{font-size:110px;font-weight:900;color:var(--blue);letter-spacing:-.04em;line-height:1;position:relative;width:130px;height:110px}
#ten .n span{position:absolute;right:0;top:0;opacity:0}
#ten .l{font-size:34px;font-weight:900}#ten .l small{display:block;font-size:22px;color:var(--grey);font-weight:700;margin-top:4px}
.mc{position:absolute;top:430px;width:230px;padding:18px 20px;border-radius:18px;background:#fff;box-shadow:0 20px 44px rgba(20,33,61,.13);opacity:0}
.mc .a{font-size:15px;font-weight:900;letter-spacing:.12em;color:#8A96A3}.mc .b2{font-size:23px;font-weight:900;margin-top:6px}
.mc .vin{margin-top:8px;font-family:'JetBrains Mono',monospace;font-size:15px;color:#6B7785;padding:4px 8px;border-radius:6px;background:#F3F6F9;display:inline-block}
.mc .st{margin-top:10px;display:inline-block;padding:5px 14px;border-radius:999px;font-size:17px;font-weight:900}
.st.open{background:#E8F6EC;color:var(--ok)}.st.closed{background:#EEF1F4;color:#8A96A3}
.mc .x{position:absolute;inset:0;border-radius:18px;background:rgba(255,255,255,.55);display:flex;align-items:center;justify-content:center;opacity:0}
.mc .x .ms{font-size:56px;color:#B42318}
#pin{position:absolute;left:1650px;top:240px;width:170px;padding:16px;border-radius:18px;background:#fff;box-shadow:0 20px 44px rgba(20,33,61,.15);text-align:center;opacity:0}
#pin img{height:36px}#pin div{font-size:19px;font-weight:900;margin-top:6px}
svg.ov{position:absolute;left:0;top:0;width:1920px;height:1080px;pointer-events:none}
/* end */
.chk{position:absolute;left:0;right:0;display:flex;justify-content:center;opacity:0}
.chk div{display:flex;align-items:center;gap:20px;padding:20px 38px;border-radius:22px;background:#fff;box-shadow:0 22px 50px rgba(20,33,61,.14);font-size:40px;font-weight:900}
.chk .ms{color:#fff;background:linear-gradient(135deg,#ED6D22,#F59A5B);border-radius:50%;font-size:34px;padding:7px}
#endT{position:absolute;left:0;right:0;top:250px;text-align:center;font-size:120px;font-weight:900;letter-spacing:-.045em;line-height:1.05}
#endLock{position:absolute;left:0;right:0;top:760px;display:flex;justify-content:center;align-items:center;gap:40px;opacity:0}
#endLock .a{height:80px}#endLock .k{height:60px}#endLock .x{font-size:44px;color:#B8C2CC}
.bug{position:absolute;right:70px;top:52px;display:flex;align-items:center;gap:14px;padding:10px 18px;border-radius:999px;background:rgba(255,255,255,.78);box-shadow:0 8px 24px rgba(20,33,61,.08);opacity:0}
.bug .a{height:24px}.bug .k{height:22px}.bug .x{color:#B8C2CC;font-size:18px}

.card,.tag,.node,.idpill,.tire4{background:rgba(255,255,255,.82);-webkit-backdrop-filter:blur(18px) saturate(1.4);backdrop-filter:blur(18px) saturate(1.4)}
.card::before,.node::before,.idpill::before,.tire4::before{content:"";position:absolute;inset:0;border-radius:inherit;padding:1.5px;background:linear-gradient(135deg,rgba(255,255,255,.95),rgba(3,119,179,.25) 40%,rgba(237,109,34,.25) 70%,rgba(255,255,255,.9));-webkit-mask:linear-gradient(#000 0 0) content-box,linear-gradient(#000 0 0);-webkit-mask-composite:xor;mask-composite:exclude;pointer-events:none}
.sheen{position:absolute;top:0;bottom:0;left:0;width:45%;background:linear-gradient(100deg,rgba(255,255,255,0),rgba(255,255,255,.65),rgba(255,255,255,0));opacity:0;pointer-events:none;z-index:20;mix-blend-mode:screen}
.bk{position:absolute;border-radius:50%}
.cursor{width:40px;height:40px}
.ghost{position:absolute;left:0;top:0;width:40px;height:40px;opacity:0;z-index:58;pointer-events:none}
#pdf,#secA,#secB,#secC,#recoA,#gs,#it,#prev10,#h_mpi{background:#fff;-webkit-backdrop-filter:none;backdrop-filter:none}
.tfade{display:none}
.scene>.ttl{padding:4px 18px 10px;margin-left:-18px;border-radius:20px;background:rgba(255,251,248,.78);-webkit-backdrop-filter:blur(16px) saturate(1.3);backdrop-filter:blur(16px) saturate(1.3);box-shadow:0 10px 30px rgba(20,33,61,.06)}
.scene>.kicker{padding:6px 14px;margin-left:-14px;border-radius:999px;background:rgba(255,251,248,.78);-webkit-backdrop-filter:blur(12px);backdrop-filter:blur(12px)}
.scene>.kicker,.scene>.ttl{z-index:30}
#cold{position:absolute;inset:0;display:flex;align-items:center;justify-content:center;gap:46px;font-size:170px;font-weight:900;letter-spacing:-.05em}
#cold .cw{display:inline-block;opacity:0}
.cust{position:absolute;left:0;top:0;width:100%;font-family:Lato,sans-serif;background:#fff}
.cust .hb1{height:58px;display:flex;align-items:center;justify-content:space-between;padding:14px 16px 0;font-size:14px;font-weight:700;border-bottom:1px solid #EEE}
.cust .nm{height:44px;background:#2F72B5;color:#fff;display:flex;align-items:center;gap:10px;padding:0 14px;font-size:16px}
.cust .att{height:44px;background:#B3262B;color:#fff;display:flex;align-items:center;gap:10px;padding:0 14px;font-size:16px}
.cust .cc{margin:12px;border:1px solid #E6E6E6;border-radius:8px;padding:12px}
.cust .rd{display:grid;grid-template-columns:1fr 1fr;gap:10px 12px;margin-top:12px;font-size:11px;color:#555;letter-spacing:.06em}
.cust .rd b{display:block;font-size:14px;color:#222;letter-spacing:0;margin-top:3px;font-weight:400}
.cust .hp{display:block;margin-top:4px;width:110px;padding:5px 8px;font-size:13px;border-radius:2px}
.bbwrap{top:auto!important;bottom:0;height:46px;background:transparent!important}
.cust .bb{position:absolute;left:0;right:0;bottom:0;height:46px;display:flex;background:#2F72B5;color:#fff;font-size:14px;font-weight:700}
.cust .bb div{flex:1;display:flex;align-items:center;justify-content:center;gap:6px;border-left:1px solid rgba(255,255,255,.3)}
</style>
</head>
<body>
<div id="root" data-composition-id="main" data-start="0" data-duration="{{TOTAL}}" data-width="1920" data-height="1080">
  <div id="bgWrap" class="clip" data-start="0" data-duration="{{TOTAL}}" data-track-index="0" style="position:absolute;inset:0">
    <div id="bg"></div><div class="orb" id="o1"></div><div class="orb" id="o2"></div><div class="orb" id="o3"></div><div class="orb" id="o4"></div><div id="grid"></div><div id="sweep"></div><div id="bokeh"></div>
  </div>
  <audio id="mix" src="assets/final-mix3.wav" data-start="0" data-duration="{{TOTAL}}" data-track-index="9"></audio>

  <!-- S1 hook 0–13.9 -->
  <div id="s1" class="scene clip" data-start="{{s1_S}}" data-duration="{{s1_D}}" data-track-index="1"><div class="cam">
    <div id="cold"><span class="cw">Scan.</span><span class="cw">Fill.</span><span class="cw b">Send.</span></div>
    <div class="wheel" id="h_w" style="left:150px;top:200px;width:520px;height:520px;opacity:0"><img src="assets/real/lf-c.jpg" alt="" /><div id="laser" style="position:absolute;left:-10%;width:120%;height:6px;top:0;background:linear-gradient(90deg,rgba(237,109,34,0),#ED6D22,#FFD2B0,#ED6D22,rgba(237,109,34,0));box-shadow:0 0 30px 8px rgba(237,109,34,.55)"></div></div>
    <div class="tag ok" id="h_t1" style="left:420px;top:180px"><span class="ms">straighten</span><span><span id="h_num">0</span>/32"</span></div>
    <div class="tag ok" id="h_t2" style="left:470px;top:640px"><span class="ms">check_circle</span>Pass</div>
    <div class="wheel" id="h_w2" style="left:700px;top:230px;width:150px;height:150px;opacity:0"><img src="assets/real/rf-c.jpg" alt="" /></div>
    <div class="wheel" id="h_w3" style="left:700px;top:400px;width:150px;height:150px;opacity:0"><img src="assets/real/lr-c.jpg" alt="" /></div>
    <div class="wheel" id="h_w4" style="left:700px;top:570px;width:150px;height:150px;opacity:0"><img src="assets/real/rr-c.jpg" alt="" /></div>
    <div class="card" id="h_mpi" style="left:930px;top:260px;width:560px;padding:22px 24px;opacity:0">
      <div style="display:flex;justify-content:space-between;align-items:center"><div style="font-size:22px;font-weight:900">MPI: Tires</div><img src="assets/acv-logo.png" style="height:20px" alt="" /></div>
      <div id="h_rows" style="margin-top:14px;font-size:18px"></div>
    </div>
    <div class="phone" id="h_ph" style="left:1530px;top:200px;transform:scale(.78);transform-origin:0 0"><div class="scr"><div class="notch"></div><div class="cust" id="cust1"></div><div class="cust bbwrap"></div></div></div>
    <div class="card" id="h_tech" style="left:930px;top:590px;width:560px;padding:18px 22px;opacity:0;display:flex;align-items:center;gap:18px">
      <div style="width:58px;height:58px;border-radius:50%;background:linear-gradient(135deg,#FFE7D6,#FFC9A6);display:flex;align-items:center;justify-content:center;flex:none"><span class="ms" style="font-size:32px;color:#C2410C">engineering</span></div>
      <div style="flex:1"><div style="font-size:13px;font-weight:900;letter-spacing:.16em;color:#8A96A3">TECHNICIAN</div><div style="font-size:24px;font-weight:900;margin-top:2px">Hasn't picked up a tool</div></div>
      <div style="text-align:right"><div class="mono" style="font-size:32px;font-weight:600;color:var(--blue)">00:00</div><div style="font-size:12px;font-weight:900;letter-spacing:.12em;color:#8A96A3">ON THE CLOCK</div></div></div>
    <div class="tag ok" id="h_done" style="left:930px;top:720px;font-size:20px"><span class="ms">task_alt</span>Readings, health &amp; photos already in</div>
    <div id="h_title" style="position:absolute;left:0;right:0;top:330px;text-align:center;font-size:88px;font-weight:900;letter-spacing:-.04em;line-height:1.08">
      <span class="m"><span>Let's</span></span> <span class="m"><span>see</span></span> <span class="m"><span>how</span></span> <span class="m"><span><img src="assets/acv-logo.png" style="height:78px;vertical-align:-8px" alt="ACV" /></span></span><br/>
      <span class="m"><span>integrates</span></span> <span class="m"><span>with</span></span> <span class="m"><span><img src="assets/mykaarma-logo-dark.png" style="height:70px;vertical-align:-14px" alt="myKaarma" /></span></span></div>
    <div id="h_sub" style="position:absolute;left:0;right:0;top:620px;text-align:center;font-size:30px;font-weight:700;color:var(--grey);opacity:0">Vehicle scans, made easy with <b style="color:var(--blue)">Service Cart MPI</b></div>
  </div></div>

  <!-- S2 flow 13.9–29.3 -->
  <div id="s2" class="scene clip" data-start="{{s2_S}}" data-duration="{{s2_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k2"><i></i>How it flows</div>
    <div class="ttl" id="t2"><span class="m"><span>From</span></span> <span class="m"><span class="o">scan</span></span> <span class="m"><span class="o">lane</span></span> <span class="m"><span>to</span></span> <span class="m"><span class="b">service</span></span> <span class="m"><span class="b">lane.</span></span></div>
    <div class="cam">
    <div class="node" id="n1" style="left:70px"><div class="num">01</div><div class="ic" style="background:linear-gradient(135deg,#FFF0E5,#FFE0CB)"><img src="assets/acv-logo.png" style="height:30px" alt="" /></div><div class="t">ACV scans the car</div><div class="s">Tread, photos and the condition report</div></div>
    <div class="wire" id="w1" style="left:360px"><i></i></div>
    <div class="node" id="n2" style="left:440px"><div class="num">02</div><div class="ic"><span class="ms">shield_lock</span></div><div class="t">One secure endpoint</div><div class="s">myKaarma replies at once with a receipt</div></div>
    <div class="wire" id="w2" style="left:730px"><i></i></div>
    <div class="node" id="n3" style="left:810px"><div class="num">03</div><div class="ic"><span class="ms">storefront</span></div><div class="t">Right dealership</div><div class="s">From the ACV dealer ID</div></div>
    <div class="wire" id="w3" style="left:1100px"><i></i></div>
    <div class="node" id="n4" style="left:1180px"><div class="num">04</div><div class="ic"><span class="ms">directions_car</span></div><div class="t">Right car</div><div class="s">Matched by VIN to its open inspection</div></div>
    <div class="wire" id="w4" style="left:1470px"><i></i></div>
    <div class="node" id="n5" style="left:1550px"><div class="num">05</div><div class="ic"><span class="ms">fact_check</span></div><div class="t">In the inspection</div>
      <div class="mini"><div><span>TIRE</span><span>GROOVE</span><span>HEALTH</span></div><div><span>Front L</span><span>7/32"</span><span class="pill pl-p">Pass</span></div><div><span>Rear R</span><span>2/32"</span><span class="pill pl-f">Fail</span></div></div></div>
    <div id="pkt"></div>
    <div class="tag ok" id="rcpt" style="left:380px;top:380px"><span class="ms">task_alt</span>200 OK · requestId</div>
  </div></div>

  <!-- S3 contract 29.3–68.7 -->
  <div id="s3" class="scene clip" data-start="{{s3_S}}" data-duration="{{s3_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k3"><i></i>The contract</div>
    <div class="ttl" id="t3"><span class="m"><span>What</span></span> <span class="m"><span class="o">ACV</span></span> <span class="m"><span class="o">sends</span></span> <span class="m"><span>→</span></span> <span class="m"><span>what</span></span> <span class="m"><span>dealers</span></span> <span class="m"><span class="b">see.</span></span></div>
    <div class="cam">
    <div id="json"><div class="hd"><img src="assets/acv-logo.png" alt="" />ACV SENDS</div>
      <div class="ln"><span class="p">{</span> <span class="k">"inspection"</span><span class="p">: {</span></div>
      <div class="ln" id="L1">    <span class="k">"acv_dealer_id"</span><span class="p">:</span> <span class="v">"ACV-48213"</span><span class="p">,</span></div>
      <div class="ln" id="L2">    <span class="k">"vin"</span><span class="p">:</span> <span class="v">"5UXCR6C05N9K48215"</span><span class="p">,</span></div>
      <div class="ln" id="L3">    <span class="k">"created_at"</span><span class="p">:</span> <span class="v">"2026-10-16T15:31:04.000000+00:00"</span></div>
      <div class="ln" id="L7">    <span class="k">"inspection_report_url"</span><span class="p">:</span> <span class="v">"https://…/report.pdf"</span></div>
      <div class="ln"><span class="p">  },</span> <span class="k">"tires"</span><span class="p">: {</span> <span class="k">"tireTread"</span><span class="p">: {</span></div>
      <div class="ln" id="L4">    <span class="k">"lfTire"</span><span class="p">: {</span> <span class="k">"treadDepthMeasurement"</span><span class="p">:</span> <span class="v">7</span><span class="p">,</span></div>
      <div class="ln" id="L4b">      <span class="k">"treadDepthUnit"</span><span class="p">:</span> <span class="v">"32ndInch"</span><span class="p">,</span></div>
      <div class="ln" id="L5">      <span class="k">"treadDepthThresholded"</span><span class="p">:</span> <span class="v">"GREEN"</span> <span class="p">}</span></div>
      <div class="ln"><span class="p">  }},</span></div>
      <div class="ln" id="L6">  <span class="k">"images"</span><span class="p">: [{</span> <span class="k">"imageTag"</span><span class="p">:</span> <span class="v">"Front Left Wheel"</span> <span class="p">}]</span></div>
      <div class="ln"><span class="p">}</span></div>
    </div>
    <!-- slot 1: dealer id link -->
    <div class="slot" id="sl1"><div class="lab2"><span class="ms">link</span>Routes to the right store</div><div class="from">from <b>acv_dealer_id</b></div>
      <div class="idpill" id="id_a" style="left:0;top:130px;width:360px"><small>ACV dealer ID</small><b><img src="assets/acv-logo.png" alt="" />ACV-48213</b></div>
      <div class="idpill" id="id_b" style="left:500px;top:130px;width:380px"><small>myKaarma dealer</small><b style="font-size:24px">Demo Motors of Springfield</b></div>
      <svg class="ov" style="left:0;top:0;width:880px;height:640px" viewBox="0 0 880 640"><path id="idlink" d="M362 185 L498 185" stroke="#ED6D22" stroke-width="5" stroke-linecap="round" fill="none" stroke-dasharray="8 8"/></svg>
      <div class="tag or" id="id_once" style="left:300px;top:270px;font-size:19px;padding:10px 16px"><span class="ms" style="font-size:22px">handshake</span>Linked once, at onboarding</div>
      <div id="id_scans" style="position:absolute;left:0;top:380px;width:880px;height:160px"></div>
      <div class="idpill" id="id_store" style="left:560px;top:400px;width:320px;opacity:0"><small>Every scan goes to</small><b style="font-size:24px">Demo Motors <span class="ms" style="color:var(--ok);font-size:26px;vertical-align:-4px">check_circle</span></b></div>
    </div>
    <!-- slot 2: VIN -->
    <div class="slot" id="sl2"><div class="lab2"><span class="ms">directions_car</span>Finds the car's open inspection</div><div class="from">from <b>vin</b></div>
      <div class="idpill" style="left:0;top:160px;width:380px"><small>VIN</small><b class="mono" style="font-size:24px">5UXCR6C05N9K48215</b></div>
      <svg class="ov" style="left:0;top:0;width:880px;height:640px" viewBox="0 0 880 640"><path d="M384 215 L470 215" stroke="#0377B3" stroke-width="5" stroke-linecap="round" fill="none"/></svg>
      <div class="idpill" style="left:480px;top:140px;width:390px"><small>Open inspection</small><b style="font-size:24px">RO 48215 · BMW X5</b><div style="margin-top:8px"><span class="pill pl-p" style="font-size:14px">OPEN</span></div></div>
    </div>
    <!-- slot 3: scan time -->
    <div class="slot" id="sl3"><div class="lab2"><span class="ms">schedule</span>Keeps every scan in order</div><div class="from">from <b>created_at</b></div>
      <div class="si" style="left:40px;top:150px;width:420px;height:96px"><b>Oct 16, 2026 3:31 PM</b><span>Scan 2 · newest</span><div class="sel" style="opacity:1"></div></div>
      <div class="si" style="left:40px;top:262px;width:420px;height:96px"><b>Oct 16, 2026 9:02 AM</b><span>Scan 1</span></div>
    </div>
    <!-- slot 4: groove -->
    <div class="slot" id="sl4"><div class="lab2"><span class="ms">straighten</span>Groove reading, per tire</div><div class="from">from <b>treadDepthMeasurement</b> + <b>treadDepthUnit</b></div>
      <div class="seg" id="unitSeg" style="left:560px;top:96px"><span><i style="opacity:1"></i><b style="color:#fff">1/32"</b></span><span><i></i><b>mm</b></span></div>
      <div class="tire4" style="left:20px;top:170px"><small>FRONT LEFT</small><div class="val"><span class="u32"><b class="cnt" data-to="7">0</b>/32"</span><span class="umm" style="opacity:0">5.6 mm</span></div></div>
      <div class="tire4" style="left:240px;top:170px"><small>FRONT RIGHT</small><div class="val"><span class="u32"><b class="cnt" data-to="6">0</b>/32"</span><span class="umm" style="opacity:0">4.8 mm</span></div></div>
      <div class="tire4" style="left:20px;top:330px"><small>REAR LEFT</small><div class="val"><span class="u32"><b class="cnt" data-to="4">0</b>/32"</span><span class="umm" style="opacity:0">3.2 mm</span></div></div>
      <div class="tire4" style="left:240px;top:330px"><small>REAR RIGHT</small><div class="val"><span class="u32"><b class="cnt" data-to="2">0</b>/32"</span><span class="umm" style="opacity:0">1.6 mm</span></div></div>
      <div class="tag blue" id="unitTag" style="left:470px;top:250px;font-size:20px"><span class="ms">sync_alt</span>Shown in the dealer's unit</div>
    </div>
    <!-- slot 5: health -->
    <div class="slot" id="sl5"><div class="lab2"><span class="ms">traffic</span>Tire health</div><div class="from">from <b>treadDepthThresholded</b></div>
      <div class="thr" id="th_r" style="left:20px;top:150px;background:#C0392B;opacity:0">"RED"</div>
      <div class="thr" id="th_y" style="left:20px;top:270px;background:#D4A017;opacity:0">"YELLOW"</div>
      <div class="thr" id="th_g" style="left:20px;top:390px;background:#2E8B2E;opacity:0">"GREEN"</div>
      <div id="hrows"></div>
    </div>
    <!-- slot 6: photos -->
    <div class="slot" id="sl6"><div class="lab2"><span class="ms">photo_library</span>Photos on the tire check</div><div class="from">from <b>images[].imageTag</b></div>
      <div class="card" style="left:0;top:130px;width:860px;height:380px;padding:22px 24px"><div style="font-size:22px;font-weight:900">Tire Tread Depth <img src="assets/acv-logo.png" style="height:16px;margin-left:8px" alt="" /></div><div style="font-size:14px;letter-spacing:.1em;color:#8A96A3;margin-top:6px">CUSTOMER MEDIA</div></div>
      <div class="wheel ph6" style="left:24px;top:220px;width:196px;height:196px"><img src="assets/real/lf-c.jpg" alt="" /><em>Front Left</em></div>
      <div class="wheel ph6" style="left:234px;top:220px;width:196px;height:196px"><img src="assets/real/rf-c.jpg" alt="" /><em>Front Right</em></div>
      <div class="wheel ph6" style="left:444px;top:220px;width:196px;height:196px"><img src="assets/real/lr-c.jpg" alt="" /><em>Rear Left</em></div>
      <div class="wheel ph6" style="left:654px;top:220px;width:196px;height:196px"><img src="assets/real/rr-c.jpg" alt="" /><em>Rear Right</em></div>
    </div>
    <!-- slot 7: report -->
    <div class="slot" id="sl7"><div class="lab2"><span class="ms">description</span>One-tap condition report</div><div class="from">from <b>inspection_report_url</b></div>
      <div class="card" style="left:0;top:140px;width:860px;height:150px"></div>
      <div class="btn sec2" id="vr7" style="left:40px;top:192px;width:230px">VIEW REPORT <span class="ms" style="font-size:20px">open_in_new</span></div>
      <div class="btn ter" style="left:290px;top:192px;width:320px"><img src="assets/acv-logo.png" alt="" />VIEW AVAILABLE SCANS</div>
      <div class="glow" id="g7" style="left:40px;top:192px;width:230px;height:44px;border-radius:8px"></div>
    </div>
    <div id="progress"><div id="pg1"><span class="ms">check_circle</span>Dealer ID</div><div id="pg2"><span class="ms">check_circle</span>VIN</div><div id="pg3"><span class="ms">check_circle</span>Scan time</div><div id="pg4"><span class="ms">check_circle</span>Tread</div><div id="pg5"><span class="ms">check_circle</span>Health</div><div id="pg6"><span class="ms">check_circle</span>Photos</div><div id="pg7"><span class="ms">check_circle</span>Report</div></div>
  </div></div>

  <!-- S4 10 days 68.7–82.4 -->
  <div id="s4" class="scene clip" data-start="{{s4_S}}" data-duration="{{s4_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k4"><i></i>The match</div>
    <div class="ttl" id="t4"><span class="m"><span>Which</span></span> <span class="m"><span>inspection</span></span> <span class="m"><span>gets</span></span> <span class="m"><span class="b">the</span></span> <span class="m"><span class="b">scan?</span></span></div>
    <div class="cam">
    <div id="axis"></div><div id="ticks"></div><div id="win10"></div>
    <div id="ten"><div class="n" id="tenN"></div><div class="l">days back<small>open inspections · same VIN</small></div></div>
    <div class="mc" id="mA" style="left:220px"><div class="a">13 DAYS AGO</div><div class="b2">Inspection</div><div class="vin">…K48215</div><br/><div class="st closed">Too old</div><div class="x"><span class="ms">block</span></div></div>
    <div class="mc" id="mB" style="left:820px"><div class="a">7 DAYS AGO</div><div class="b2">Inspection</div><div class="vin">…K48215</div><br/><div class="st closed">Closed</div><div class="x"><span class="ms">block</span></div></div>
    <div class="mc" id="mC" style="left:1110px"><div class="a">3 DAYS AGO</div><div class="b2">Inspection</div><div class="vin">…K48215</div><br/><div class="st open">Open</div></div>
    <div class="mc" id="mD" style="left:1400px"><div class="a">TODAY</div><div class="b2">Inspection</div><div class="vin">…K48215</div><br/><div class="st open">Open · newest</div></div>
    <div id="pin"><img src="assets/acv-logo.png" alt="" /><div>New scan</div></div>
    <svg class="ov" viewBox="0 0 1920 1080"><path id="arcP" d="M1735 350 C1720 410 1650 400 1600 430" stroke="#ED6D22" stroke-width="5" fill="none" stroke-linecap="round"/></svg>
    <div class="tag ok" id="linked" style="left:1200px;top:330px"><span class="ms">link</span>Linked to the newest open one</div>
  </div></div>

  <!-- S5 route sheet 82.4–89.0 -->
  <div id="s5" class="scene clip" data-start="{{s5_S}}" data-duration="{{s5_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k5"><i></i>Route sheet</div>
    <div class="ttl" id="t5"><span class="m"><span>Scanned</span></span> <span class="m"><span>cars</span></span> <span class="m"><span class="o">light</span></span> <span class="m"><span class="o">up.</span></span></div>
    <div class="cam">
    <div class="win" id="w5" style="left:160px;top:230px;width:1600px"><div class="bar"><i></i><i></i><i></i><span><span class="ms" style="font-size:16px">lock</span>Service Cart · Route Sheet</span></div><div style="height:700px;overflow:hidden"><img class="shot" src="assets/ui/R1-routesheet.jpg" alt="" /></div>
      <div class="glow" id="g5" style="left:352px;top:246px;width:48px;height:98px"></div></div>
  </div></div>

  <!-- S6 scenario 1 89.0–104.7 -->
  <div id="s6" class="scene clip" data-start="{{s6_S}}" data-duration="{{s6_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k6"><i></i>Scenario 1</div>
    <div class="ttl" id="t6"><span class="m"><span>Scan</span></span> <span class="m"><span>first?</span></span> <span class="m"><span class="b">It</span></span> <span class="m"><span class="b">fills</span></span> <span class="m"><span class="b">itself.</span></span></div>
    <div class="cam">
    <div class="tag or" id="c6a" style="left:110px;top:212px"><img src="assets/acv-logo.png" alt="" />9:02 AM · Scan arrives</div>
    <div class="tag blue" id="c6b" style="left:540px;top:212px"><span class="ms">assignment</span>9:20 AM · Inspection opens</div>
    <div class="tag ok" id="zero6" style="left:1420px;top:205px;font-size:34px"><span class="ms" style="font-size:40px">bolt</span>Zero clicks</div>
    <div class="card" id="secA" style="left:190px;top:320px;width:1540px;height:600px;opacity:0"><div class="sec" id="secAin" style="left:20px;top:16px"></div></div>
    <div class="card" id="recoA" style="left:190px;top:300px;width:1540px;height:640px;opacity:0"></div>
  </div></div>

  <!-- S7 scenario 2 104.7–119.1 -->
  <div id="s7" class="scene clip" data-start="{{s7_S}}" data-duration="{{s7_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k7"><i></i>Scenario 2</div>
    <div class="ttl" id="t7"><span class="m"><span>Scan</span></span> <span class="m"><span>later?</span></span> <span class="m"><span class="b">One</span></span> <span class="m"><span class="b">tap</span></span> <span class="m"><span class="b">to</span></span> <span class="m"><span class="b">apply.</span></span></div>
    <div class="cam">
    <div class="card" id="secB" style="left:190px;top:320px;width:1540px;height:600px;opacity:0"><div class="sec" id="secBin" style="left:20px;top:16px"></div></div>
    <div class="tag or" id="toast7" style="left:1290px;top:200px"><img src="assets/acv-logo.png" alt="" />New ACV scan linked · 3:31 PM</div>
    <div class="tag ok" id="done7" style="left:1460px;top:205px;font-size:30px"><span class="ms" style="font-size:36px">task_alt</span>Applied</div>
    <div id="scrim7" style="position:absolute;inset:-200px;background:rgba(15,17,23,.35);opacity:0"></div>
    <div id="dlg"></div>
    <svg class="cursor" id="cur7" viewBox="0 0 24 24"><path d="M5 2.5v17.2l4.3-4.1 2.9 6.6 2.9-1.3-2.8-6.4h6z" fill="#111" stroke="#fff" stroke-width="1.6" stroke-linejoin="round"/></svg><div class="ripple" id="rp7"></div>
  </div></div>

  <!-- S8 report + customer 119.1–131.0 -->
  <div id="s8" class="scene clip" data-start="{{s8_S}}" data-duration="{{s8_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k8"><i></i>The full story</div>
    <div class="ttl" id="t8"><span class="m"><span>Every</span></span> <span class="m"><span>reading.</span></span> <span class="m"><span class="b">Every</span></span> <span class="m"><span class="b">report.</span></span></div>
    <div class="cam">
    <div class="card" id="secC" style="left:120px;top:300px;width:1540px;height:600px;opacity:0"><div class="sec" id="secCin" style="left:20px;top:16px"></div></div>
    <div class="card" id="pdf" style="left:1060px;top:230px;width:640px;height:760px;opacity:0;overflow:hidden">
      <div style="height:56px;background:#F3F5F7;border-bottom:1px solid var(--line);display:flex;align-items:center;gap:10px;padding:0 18px;font-size:15px;color:#6B7785"><span class="ms" style="color:#C0392B">picture_as_pdf</span>condition-report.pdf — the link ACV sends</div>
      <div style="padding:30px 34px"><img src="assets/acv-logo.png" style="height:38px" alt="" /><div style="font-size:30px;font-weight:900;margin-top:14px">Condition Report</div><div style="font-size:18px;color:var(--grey);margin-top:6px">Your report, opened exactly as you send it — PDF or web link</div>
        <div style="height:14px;border-radius:7px;background:#EEF1F4;margin-top:28px;width:85%"></div><div style="height:14px;border-radius:7px;background:#EEF1F4;margin-top:12px;width:60%"></div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-top:24px"><div class="wheel" style="position:relative;height:200px"><img src="assets/real/lf-c.jpg" alt="" /></div><div class="wheel" style="position:relative;height:200px"><img src="assets/real/rr-c.jpg" alt="" /></div></div>
        <div style="height:14px;border-radius:7px;background:#EEF1F4;margin-top:22px;width:75%"></div><div style="height:14px;border-radius:7px;background:#EEF1F4;margin-top:12px;width:50%"></div></div></div>
    <div class="phone" id="ph8" style="left:1190px;top:170px"><div class="scr"><div class="notch"></div><div class="cust" id="cust8"></div><div class="cust bbwrap"></div></div></div>
    <div class="tag blue" id="cap8" style="left:160px;top:560px;font-size:30px"><span class="ms" style="font-size:36px">smartphone</span>Same readings &amp; photos, on the customer's phone</div>
    <svg class="cursor" id="cur8" viewBox="0 0 24 24"><path d="M5 2.5v17.2l4.3-4.1 2.9 6.6 2.9-1.3-2.8-6.4h6z" fill="#111" stroke="#fff" stroke-width="1.6" stroke-linejoin="round"/></svg><div class="ripple" id="rp8"></div>
  </div></div>

  <!-- S9 dealer control 131.0–141.8 -->
  <div id="s9" class="scene clip" data-start="{{s9_S}}" data-duration="{{s9_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k9"><i></i>Dealer controls</div>
    <div class="ttl" id="t9"><span class="m"><span>The</span></span> <span class="m"><span>dealer</span></span> <span class="m"><span>is</span></span> <span class="m"><span class="b">in</span></span> <span class="m"><span class="b">control.</span></span></div>
    <div class="cam">
    <div class="card" id="gs" style="left:200px;top:260px;width:1520px;height:560px;opacity:0;overflow:hidden">
      <div style="height:64px;border-bottom:1px solid var(--line);display:flex;align-items:center;padding:0 30px;font-size:24px">Global Settings <span class="ms" style="margin-left:8px">arrow_drop_down</span></div>
      <div style="margin:30px;border:1px solid var(--line);border-radius:16px;padding:26px 30px">
        <div style="display:flex;gap:18px;align-items:center"><div style="width:56px;height:56px;border-radius:12px;background:#2F3337;color:#fff;display:flex;align-items:center;justify-content:center"><span class="ms">dns</span></div><div><div style="font-size:26px;font-weight:700">DMS &amp; Integration Settings</div><div style="font-size:18px;color:var(--grey)">Configure integration settings</div></div></div>
        <div style="display:flex;justify-content:space-between;align-items:center;margin-top:30px;padding-bottom:22px;border-bottom:1px solid #EEF0F2"><div><div style="font-size:21px;font-weight:700">RO Line Push Dispatch Code</div><div style="font-size:17px;color:var(--grey)">Configure RO Line Push dispatch code per technician</div></div><div class="btn ter" style="position:relative;padding:0 22px">MANAGE CODES</div></div>
        <div style="display:flex;justify-content:space-between;align-items:center;margin-top:22px"><div><div style="font-size:21px;font-weight:700">External Inspection Settings</div><div style="font-size:17px;color:var(--grey)">ACV: tire unit, customer reports and setup</div></div><div class="btn ter" style="position:relative;padding:0 22px">CONFIGURE</div></div>
      </div></div>
    <div class="win" id="eis" style="left:460px;top:180px;width:1000px;height:750px;border-radius:16px">
      <div style="position:absolute;left:34px;top:30px;font-size:22px;font-weight:700">External Inspection Settings</div>
      <div style="position:absolute;left:34px;top:62px;font-size:14px;color:#535862">Scan integrations for this dealership. Question and image settings are set per inspection type.</div>
      <span class="ms" style="position:absolute;right:30px;top:32px;font-size:26px;color:#555">close</span>
      <div style="position:absolute;left:0;right:0;top:96px;border-top:1px solid #E6E8EB"></div>
      <div style="position:absolute;left:0;top:97px;width:270px;bottom:90px;border-right:1px solid #E6E8EB;background:#FBFBFB"></div>
      <div style="position:absolute;left:20px;top:112px;width:238px;height:38px;border-radius:8px;background:#D3E4F1;color:#245E8A;display:flex;align-items:center;gap:12px;padding-left:14px;font-size:16px;font-weight:700"><span class="ms" style="font-size:20px">tune</span>General</div>
      <div style="position:absolute;left:32px;top:174px;font-size:12px;font-weight:700;letter-spacing:.12em;color:#666">INTEGRATIONS</div>
      <div style="position:absolute;left:32px;top:206px;width:220px;display:flex;align-items:center;gap:12px;font-size:16px"><img src="assets/acv-logo.png" class="plogo" style="height:16px" alt="" /><span class="pname">ACV</span><i style="margin-left:auto;width:9px;height:9px;border-radius:50%;background:#2E9E44;display:block"></i></div>
      <div style="position:absolute;left:294px;top:122px;font-size:18px;font-weight:700">General</div>
      <div style="position:absolute;left:294px;top:154px;font-size:14px;color:#535862">These apply to every integration and every inspection type.</div>
      <div style="position:absolute;left:296px;top:190px;width:666px;height:80px;border:1px solid #E6E8EB;border-radius:10px"></div>
      <div style="position:absolute;left:314px;top:208px;font-size:15px;font-weight:700">Tire tread unit <span class="ms" style="font-size:16px;vertical-align:-3px;color:#777">info</span></div>
      <div style="position:absolute;left:314px;top:234px;font-size:13.5px;color:#535862">Tread depths from every integration are shown in this unit.</div>
      <div style="position:absolute;left:797px;top:211px;width:147px;height:39px;border:1.5px solid #C9CED4;border-radius:8px;overflow:hidden;display:flex;font-size:15px;font-weight:700"><span style="flex:1;background:#2C6693;color:#fff;display:flex;align-items:center;justify-content:center">1/32"</span><span style="flex:1;display:flex;align-items:center;justify-content:center;color:#444">mm</span></div>
      <div style="position:absolute;left:296px;top:288px;width:666px;height:226px;border:1px solid #E6E8EB;border-radius:10px"></div>
      <div style="position:absolute;left:314px;top:304px;font-size:15px;font-weight:700">Customer reports <span class="ms" style="font-size:16px;vertical-align:-3px;color:#777">info</span></div>
      <div style="position:absolute;left:314px;top:334px;width:630px;height:112px;border-radius:8px;background:#D7E4EF;padding:14px 16px 0 42px;font-size:13.5px;line-height:1.6;color:#1f2a37"><span class="ms" style="position:absolute;left:14px;top:14px;font-size:18px;color:#2C6693">lightbulb</span>When a scan of a vehicle is matched to that vehicle's inspection, we look for the customer: the customer on the repair order, or else the vehicle's owner. If we find one, we send them a link to the scan report by their preferred medium (text or email), once per inspection. If no customer is found, nothing is sent.</div>
      <div style="position:absolute;left:314px;top:460px;right:56px;border-top:1px solid #EEF0F2"></div>
      <div style="position:absolute;left:314px;top:472px;display:flex;align-items:center;gap:12px;font-size:16px"><img src="assets/acv-logo.png" class="plogo" style="height:15px" alt="" /><span>Send <span class="pname">ACV</span> report to customer</span></div>
      <div id="eisTg" style="position:absolute;left:902px;top:472px;width:43px;height:22px;border-radius:999px;background:#C9CED4"><div id="eisTgK" style="position:absolute;left:1px;top:1px;width:20px;height:20px;border-radius:50%;background:#fff;box-shadow:0 1px 3px rgba(0,0,0,.3)"></div></div>
      <div style="position:absolute;left:0;right:0;bottom:90px;border-top:1px solid #E6E8EB"></div>
      <div class="btn ter" style="left:694px;top:686px;width:112px;height:40px;font-size:15px">CANCEL</div><div class="btn pri" style="left:818px;top:686px;width:148px;height:40px;font-size:15px;background:#2C6693">SAVE CHANGES</div>
    </div>
    <div class="glow" id="g9u" style="left:1255px;top:389px;width:151px;height:43px;border-radius:8px"></div>
    <div class="glow" id="g9t" style="left:1356px;top:647px;width:54px;height:32px;border-radius:999px"></div>
    <div class="tag blue" id="tag9" style="left:1300px;top:180px"><span class="ms">toggle_on</span>Off by default · per dealership</div>
    <svg class="cursor" id="cur9" viewBox="0 0 24 24"><path d="M5 2.5v17.2l4.3-4.1 2.9 6.6 2.9-1.3-2.8-6.4h6z" fill="#111" stroke="#fff" stroke-width="1.6" stroke-linejoin="round"/></svg><div class="ripple" id="rp9"></div>
  </div></div>

  <!-- S10 per inspection type 141.8–155.5 -->
  <div id="s10" class="scene clip" data-start="{{s10_S}}" data-duration="{{s10_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k10"><i></i>Per inspection type</div>
    <div class="ttl" id="t10"><span class="m"><span>You</span></span> <span class="m"><span>decide</span></span> <span class="m"><span>how</span></span> <span class="m"><span class="b">ACV</span></span> <span class="m"><span class="b">fills</span></span> <span class="m"><span class="b">it.</span></span></div>
    <div class="cam">
    <div class="card" id="it" style="left:160px;top:250px;width:1080px;height:700px;opacity:0;overflow:hidden">
      <div style="height:58px;background:#6E6E6E;color:#fff;display:flex;align-items:center;padding:0 26px;font-size:22px">Edit Inspection — Multi Point Inspection</div>
      <div style="position:absolute;left:0;top:58px;bottom:0;width:250px;border-right:1px solid var(--line);font-size:18px">
        <div style="padding:20px 22px;border-bottom:1px solid #EEF0F2">1. Inspection Settings</div><div style="padding:20px 22px;border-bottom:1px solid #EEF0F2">2. User Permissions</div><div style="padding:20px 22px;border-bottom:1px solid #EEF0F2">3. Set Recommendations</div><div style="padding:20px 22px;border-bottom:1px solid #EEF0F2">4. Set RO Requirements</div><div style="padding:20px 22px;border-bottom:1px solid #EEF0F2">5. Customer-Facing</div><div style="padding:20px 22px;background:#2C6693;color:#fff">6. Other Settings</div></div>
      <div style="position:absolute;left:280px;top:84px;right:30px">
        <div style="font-size:15px;letter-spacing:.14em">THIRD PARTY INTEGRATIONS</div>
        <div style="display:flex;align-items:center;justify-content:space-between;margin-top:22px"><div style="display:flex;align-items:center;gap:12px;font-size:20px"><span class="ms" style="font-size:28px">check_box</span><img src="assets/acv-logo.png" style="height:20px" alt="" />ACV Integration</div><div style="color:var(--blue);font-size:18px;font-weight:700">Configure <span class="ms" style="font-size:20px;vertical-align:-4px">expand_less</span></div></div>
        <div style="border:1px solid var(--line);border-radius:14px;padding:20px 22px;margin-top:16px;height:250px;position:relative">
          <div style="font-size:19px;font-weight:700">Questions <span style="margin-left:8px;padding:4px 12px;border-radius:999px;background:#D3E4F1;color:#245E8A;font-size:15px">This inspection type</span></div>
          <div style="position:absolute;left:22px;top:84px;font-size:19px">Tire Tread Depth</div>
          <div class="seg" id="qseg" style="right:22px;top:72px"><span id="qs1"><i style="opacity:1"></i><b style="color:#fff">Fill from scan</b></span><span id="qs2"><i></i><b>Tech fills</b></span><span id="qs3"><i></i><b>Hidden</b></span></div>
          <div id="tgl" style="position:absolute;right:22px;top:156px;width:60px;height:34px;border-radius:999px;background:#8FB6D3"><div id="tglk" style="position:absolute;left:28px;top:3px;width:28px;height:28px;border-radius:50%;background:var(--blue)"></div></div>
          <div style="position:absolute;left:22px;top:150px;font-size:19px;font-weight:700">Show scan images</div>
          <div style="position:absolute;left:22px;top:180px;font-size:16px;color:var(--grey)">Tire photos from the scan are attached to the questions.</div>
        </div>
        <div style="border:1px solid var(--line);border-radius:14px;padding:18px 22px;margin-top:16px;background:#FAFAFA">
          <div style="font-size:19px;font-weight:700">Dealership-wide <span style="margin-left:8px;padding:4px 12px;border-radius:999px;background:#FFE0B6;color:#9A4A0B;font-size:15px">Applies to every inspection type</span></div>
          <div style="font-size:18px;margin-top:14px">Tire unit: <b>1/32"</b> &nbsp;&nbsp; Send ACV report to customer: <b>On</b></div></div>
      </div>
    </div>
    <div class="card" id="prev10" style="left:1290px;top:300px;width:500px;height:560px;opacity:0;padding:24px">
      <div style="font-size:15px;font-weight:900;letter-spacing:.14em;color:#8A96A3">WHAT THE TECHNICIAN SEES</div>
      <div style="font-size:22px;font-weight:900;margin-top:14px">Tire Tread Depth</div>
      <div id="pv_fill" style="position:absolute;left:24px;top:110px;right:24px"><div style="display:flex;gap:10px;align-items:center;font-size:19px"><img src="assets/acv-logo.png" style="height:16px" alt="" />Filled by ACV</div><div style="font-size:44px;font-weight:900;margin-top:8px">7/32" <span class="pill pl-p" style="font-size:16px;vertical-align:10px">PASS</span></div></div>
      <div id="pv_tech" style="position:absolute;left:24px;top:110px;right:24px;opacity:0"><div style="display:flex;gap:10px;align-items:center;font-size:19px;color:var(--grey)"><span class="ms">edit</span>Technician enters the reading</div><div style="margin-top:12px;width:200px;height:52px;border:2px dashed #B8C2CC;border-radius:8px"></div></div>
      <div id="pv_hide" style="position:absolute;left:24px;top:110px;right:24px;opacity:0"><div style="display:flex;gap:10px;align-items:center;font-size:19px;color:var(--grey)"><span class="ms">visibility_off</span>Question not shown</div></div>
      <div style="position:absolute;left:24px;top:290px;font-size:15px;font-weight:900;letter-spacing:.14em;color:#8A96A3">SCAN PHOTOS</div>
      <div id="pv_ph" style="position:absolute;left:24px;top:322px;display:flex;gap:10px"><div class="wheel" style="position:relative;width:104px;height:104px"><img src="assets/real/lf-c.jpg" alt="" /></div><div class="wheel" style="position:relative;width:104px;height:104px"><img src="assets/real/rf-c.jpg" alt="" /></div><div class="wheel" style="position:relative;width:104px;height:104px"><img src="assets/real/lr-c.jpg" alt="" /></div><div class="wheel" style="position:relative;width:104px;height:104px"><img src="assets/real/rr-c.jpg" alt="" /></div></div>
      <div id="pv_noph" style="position:absolute;left:24px;top:350px;font-size:18px;color:var(--grey);opacity:0">Photos not attached</div>
    </div>
  </div></div>

  <!-- S11 customer 155.5–163.6 -->
  <div id="s11" class="scene clip" data-start="{{s11_S}}" data-duration="{{s11_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k11"><i></i>Customer</div>
    <div class="ttl" id="t11"><span class="m"><span>Straight</span></span> <span class="m"><span>to</span></span> <span class="m"><span>their</span></span> <span class="m"><span class="o">pocket.</span></span></div>
    <div class="cam">
    <div class="fact" id="f1" style="top:340px"><div class="ic"><span class="ms">sms</span></div><div class="tx">Text or email<small>Their preferred channel</small></div></div>
    <div class="fact" id="f2" style="top:510px"><div class="ic"><span class="ms">link</span></div><div class="tx">The ACV report link<small>Short and tappable</small></div></div>
    <div class="fact" id="f3" style="top:680px"><div class="ic"><span class="ms">counter_1</span></div><div class="tx">Once per inspection<small>A rescan never spams the customer</small></div></div>
    <div class="phone" id="ph11" style="left:1230px;top:130px"><div class="scr"><div class="notch"></div>
      <div class="sms"><div class="hdr"><div class="av">DM</div><b>Demo Motors of Springfield</b></div><div class="typing" id="typ11"><i></i><i></i><i></i></div>
        <div class="bub" id="bub11">Hi Jordan, your BMW X5 just had its ACV vehicle scan. View your report: <a>mkr.ly/acv-8Fq2</a></div></div></div></div>
  </div></div>

  <!-- S12 summary 163.6–173.5 -->
  <div id="s12" class="scene clip" data-start="{{s12_S}}" data-duration="{{s12_D}}" data-track-index="1"><div class="tfade"></div>
    <div class="kicker" id="k12"><i></i>In one line</div>
    <div class="ttl" id="t12"><span class="m"><span>That's</span></span> <span class="m"><span>the</span></span> <span class="m"><span class="b">integration.</span></span></div>
    <div class="cam">
    <div class="card" id="ev" style="left:120px;top:300px;width:560px;height:520px;background:#0F1B2D;border:none;opacity:0;padding:30px 32px;color:#8EA4BD">
      <div style="display:flex;align-items:center;gap:12px;font-size:17px;font-weight:900;letter-spacing:.18em;color:#FFB27A"><img src="assets/acv-logo.png" style="height:22px" alt="" />ONE EVENT</div>
      <div class="evl mono" id="ev1" style="margin-top:30px;font-size:24px;padding:14px 16px;border-radius:12px"><span style="color:#7CC4F0">vin</span></div>
      <div class="evl mono" id="ev2" style="margin-top:14px;font-size:24px;padding:14px 16px;border-radius:12px"><span style="color:#7CC4F0">acv_dealer_id</span> <span style="color:#566C88">(mapped)</span></div>
      <div class="evl mono" id="ev3" style="margin-top:14px;font-size:24px;padding:14px 16px;border-radius:12px"><span style="color:#7CC4F0">tires · images · report_url</span></div>
    </div>
    <svg class="ov" viewBox="0 0 1920 1080"><path id="evArrow" d="M690 560 L900 560" stroke="#ED6D22" stroke-width="6" fill="none" stroke-linecap="round"/></svg>
    <div class="card" id="mkNode" style="left:910px;top:450px;width:300px;height:220px;opacity:0;display:flex;align-items:center;justify-content:center"><img src="assets/mykaarma-logo-dark.png" style="height:48px" alt="myKaarma" /></div>
    <div class="tag blue" id="out1" style="left:1320px;top:360px"><span class="ms">fact_check</span>Inspection filled</div>
    <div class="tag blue" id="out2" style="left:1320px;top:525px"><span class="ms">support_agent</span>Advisor sees the scan</div>
    <div class="tag blue" id="out3" style="left:1320px;top:690px"><span class="ms">smartphone</span>Customer gets the report</div>
    <svg class="ov" viewBox="0 0 1920 1080"><g id="fan" stroke="#0377B3" stroke-width="4" fill="none" opacity="0"><path d="M1212 520 C1260 520 1260 395 1314 395"/><path d="M1212 560 L1314 560"/><path d="M1212 600 C1260 600 1260 725 1314 725"/></g></svg>
  </div></div>

  <!-- S13 end 173.5–180.7 -->
  <div id="s13" class="scene clip" data-start="{{s13_S}}" data-duration="{{s13_D}}" data-track-index="1"><div class="cam">
    <div id="endT"><span class="m"><span>Scan</span></span> <span class="m"><span>once.</span></span><br/><span class="m"><span class="b">See</span></span> <span class="m"><span class="b">it</span></span> <span class="m"><span class="b">everywhere.</span></span><br/><span class="m"><span class="o" style="font-size:96px">Save</span></span> <span class="m"><span class="o" style="font-size:96px">dealer</span></span> <span class="m"><span class="o" style="font-size:96px">hours.</span></span></div>
    <div id="endLock"><img class="a" src="assets/acv-logo.png" alt="ACV" /><span class="x">×</span><img class="k" src="assets/mykaarma-logo-dark.png" alt="myKaarma" /></div>
  </div></div>

  <div id="bugWrap" class="clip" data-start="{{s2_S}}" data-duration="{{BUG_D}}" data-track-index="2" style="position:absolute;inset:0;pointer-events:none"><div class="bug" id="bug"><img class="a" src="assets/acv-logo.png" alt="" /><span class="x">×</span><img class="k" src="assets/mykaarma-logo-dark.png" alt="" /></div></div>
  <div id="flashWrap" class="clip" data-start="0" data-duration="{{TOTAL}}" data-track-index="3" style="position:absolute;inset:0;pointer-events:none"><div id="flash"></div></div>
</div>

<script>
  const T={{T}};
  const D={{D}};
  const TOTAL={{TOTAL}};
  const FIRST={s2:3,s3:8,s4:17,s5:21,s6:23,s7:27,s8:32,s9:34,s10:37,s11:40,s12:42,s13:45};
  const ORDER=["s1","s2","s3","s4","s5","s6","s7","s8","s9","s10","s11","s12","s13"]; const SC={s1:{s:0}};
  ORDER.slice(1).forEach(k=>SC[k]={s:+(T[FIRST[k]]-0.52).toFixed(3)}); ORDER.forEach((k,i)=>SC[k].e = i<ORDER.length-1 ? SC[ORDER[i+1]].s : TOTAL);
  const W = (i, f = 0) => T[i] + D[i] * f;      // time at fraction f of sentence i

  // ---------- deterministic DOM builders ----------
  const TIRES = [['Front Left', '7.0', 'p'], ['Front Right', '6.0', 'p'], ['Rear Left', '4.0', 'c'], ['Rear Right', '2.0', 'f']];
  function buildSection(el, withReport) {
    let h = `<div class="hd"><div class="t">MPI: Tires</div></div>`;
    if (withReport) h += `<div class="btn sec2" style="right:330px;top:6px;width:210px">VIEW REPORT <span class="ms" style="font-size:20px">open_in_new</span></div>`;
    h += `<div class="btn ter" style="right:0;top:6px;width:310px"><img src="assets/acv-logo.png" alt="" />VIEW AVAILABLE SCANS</div>`;
    h += `<div class="tbl" style="height:510px"><div class="th"><span style="position:absolute;left:60px">Concern</span><span style="position:absolute;left:600px">Media</span><span style="position:absolute;left:720px">Fields</span><div class="btn green" style="right:14px;top:4px;width:200px;font-size:15px">PASS REMAINING</div></div>`;
    h += `<div class="row" style="height:456px"><div style="position:absolute;left:60px;top:22px;font-size:20px">Tire Tread Depth</div><img class="acvbadge" src="assets/acv-logo.png" style="position:absolute;left:60px;top:54px;height:16px;opacity:0" alt="" /><span class="ms mediaic" style="position:absolute;left:612px;top:22px;font-size:30px;opacity:0">image</span>`;
    TIRES.forEach(([n, v, s], i) => {
      const y = 18 + i * 108;
      h += `<div class="lab" style="left:720px;top:${y}px">${n} Groove</div><div class="inp" style="left:720px;top:${y + 22}px"><span class="gv">${v}</span></div><div class="unit" style="left:920px;top:${y + 52}px">/32nds"</div>`;
      h += `<div class="lab" style="left:990px;top:${y}px">${n} Health</div>`;
      ['f', 'c', 'p'].forEach((k, j) => { const txt = { f: 'Fail', c: 'Caution', p: 'Pass' }[k]; h += `<div class="hb ${k}" style="left:${990 + j * 136}px;top:${y + 22}px">${txt}${k === s ? `<div class="fill hf">${txt}</div>` : ''}</div>`; });
    });
    h += `</div></div>`;
    el.innerHTML = h;
  }
  buildSection(document.getElementById('secAin'), false);
  buildSection(document.getElementById('secBin'), false);
  buildSection(document.getElementById('secCin'), true);
  // filled state for secC (report view) is visible from the start
  document.querySelectorAll('#secCin .gv, #secCin .hf, #secCin .acvbadge, #secCin .mediaic').forEach(e => e.style.opacity = 1);


  // customer inspection page replica (phone)
  function custHTML() {
    const rows = TIRES.map(([n, v, s]) => `<div>${n.toUpperCase()} GROOVE<b>${v}/32nds"</b></div><div>${n.toUpperCase()} HEALTH<span class="hp" style="background:${{ p: '#3E9B2F', c: '#E9C14E', f: '#A61B1B' }[s]};color:${s === 'c' ? '#222' : '#fff'}">${{ p: 'Pass', c: 'Caution', f: 'Fail' }[s]}</span></div>`).join('');
    return `<div class="hb1"><span class="ms">menu</span><span>Demo Motors of Springfield</span><span>$0.00</span></div>
      <div class="nm"><span class="ms">directions_car</span>Jordan Lee · BMW X5</div><div class="att"><span class="ms">error</span>Needs Immediate Attention!</div>
      <div class="cc"><div style="display:flex;gap:8px;align-items:center;font-size:16px"><span class="ms" style="color:#B3262B">error</span>Tire Tread Depth</div>
      <div style="margin-top:10px;height:210px;border-radius:6px;overflow:hidden"><img src="assets/real/lf-c.jpg" style="width:100%;height:100%;object-fit:cover" alt="" /></div>
      <div style="display:flex;gap:6px;margin-top:8px">${['lf', 'rf', 'lr', 'rr'].map(k => `<img src="assets/real/${k}-c.jpg" style="width:25%;height:54px;object-fit:cover;border-radius:4px" alt="" />`).join('')}</div>
      <div class="rd">${rows}</div><div style="margin-top:16px;height:44px;border-radius:6px;background:#2F72B5;color:#fff;display:flex;align-items:center;justify-content:center;font-size:14px;font-weight:700;letter-spacing:.06em">REQUEST ESTIMATE</div></div><div style="height:80px"></div>`;
  }
  ['cust1', 'cust8'].forEach(id => { document.getElementById(id).innerHTML = custHTML(); });
  document.querySelectorAll('.bbwrap').forEach(b => { b.innerHTML = '<div class="bb"><div><span class="ms" style="font-size:18px">sms</span>TEXT</div><div><span class="ms" style="font-size:18px">call</span>CALL</div></div>'; });

  // recommendation detail replica
  (function () {
    const r = document.getElementById('recoA');
    let h = `<div style="padding:24px 30px"><div style="font-size:13px;letter-spacing:.12em;color:#555">RECOMMENDATION TITLE</div><div style="margin-top:6px;width:880px;height:44px;border:1px solid #9AA0A6;border-radius:4px;background:#F1F1F1;font-size:20px;display:flex;align-items:center;padding-left:12px">Tire Tread Depth</div></div>`;
    h += `<div style="position:absolute;left:30px;top:120px;font-size:14px;letter-spacing:.12em;color:#555">FIELDS</div>`;
    TIRES.forEach(([n, v, s], i) => {
      const y = 150 + i * 116;
      h += `<div class="lab" style="left:30px;top:${y}px">${n} Groove</div><div class="inp rv" ${i === 2 ? 'id="rvRL"' : ''} style="left:30px;top:${y + 22}px;width:160px"><span class="gv2" ${i === 2 ? 'id="rvOld"' : ''} style="opacity:1">${v}</span>${i === 2 ? '<span id="rvNew" style="position:absolute;left:10px;opacity:0">3.5<i id="caret" style="display:inline-block;width:2px;height:22px;background:#0377B3;margin-left:2px;vertical-align:-3px"></i></span>' : ''}</div><div class="unit" style="left:198px;top:${y + 52}px">/32nds"</div>`;
      h += `<div class="lab" style="left:290px;top:${y}px">${n} Health</div>`;
      ['f', 'c', 'p'].forEach((k, j) => { const txt = { f: 'Fail', c: 'Caution', p: 'Pass' }[k]; h += `<div class="hb ${k}" style="left:${290 + j * 128}px;top:${y + 22}px;width:116px">${txt}${k === s ? `<div class="fill" style="opacity:1">${txt}</div>` : ''}</div>`; });
    });
    h += `<div style="position:absolute;left:720px;top:110px;bottom:20px;border-left:1px solid #E3E5E8"></div>`;
    h += `<div style="position:absolute;left:760px;top:120px;font-size:14px;letter-spacing:.12em;color:#555"><span class="ms" style="font-size:18px;vertical-align:-3px">photo_camera</span> UPLOAD MEDIA · CUSTOMER</div>`;
    ['lf', 'rf', 'lr', 'rr'].forEach((k, i) => { h += `<div class="wheel rph" style="left:${760 + (i % 2) * 380}px;top:${160 + Math.floor(i / 2) * 230}px;width:360px;height:210px"><img src="assets/real/${k}-c.jpg" alt="" /></div>`; });
    h += `<div class="glow" id="gEd" style="left:27px;top:401px;width:166px;height:50px;border-radius:8px"></div><div class="tag blue" id="tagEd" style="left:200px;top:453px;font-size:16px;padding:6px 14px"><span class="ms">edit</span>Edited by technician · their value wins</div>`;
    h += `<div class="glow" id="gR1" style="left:22px;top:144px;width:680px;height:466px"></div><div class="glow" id="gR2" style="left:752px;top:152px;width:756px;height:458px"></div>`;
    r.innerHTML = h;
  })();

  // available scans dialog replica
  (function () {
    const d = document.getElementById('dlg');
    let h = `<div class="dh"><img src="assets/acv-logo.png" alt="" />Available Scans<span class="ms" style="margin-left:auto">close</span></div>`;
    h += `<div style="position:absolute;left:0;top:64px;width:330px;bottom:96px;border-right:1px solid #E6E8EB"></div>`;
    h += `<div class="si" style="top:84px"><b>Oct 16, 2026 3:31 PM</b><span>Scan 2</span><div class="sel" id="sel2"></div></div>`;
    h += `<div class="si" style="top:184px"><b>Oct 16, 2026 9:02 AM</b><span>Scan 1</span></div>`;
    h += `<div id="dph" style="position:absolute;left:350px;top:260px;width:620px;text-align:center;font-size:20px;color:#8A96A3">Select a scan to preview</div>`;
    h += `<div id="dpv" style="opacity:0"><div style="position:absolute;left:350px;top:84px;font-size:20px;font-weight:700">Scan Data Preview</div><div style="position:absolute;left:870px;top:88px;color:var(--blue);text-decoration:underline;font-size:16px">View report</div><div style="position:absolute;left:350px;top:120px;font-size:15px;font-weight:700;color:#555">Tire Tread Depth</div>`;
    h += `<div class="ptb"><div><span>Position</span><span>Groove Depth</span><span>Health</span></div>`;
    TIRES.forEach(([n, v, s]) => { h += `<div><span>${n}</span><span>${v} /32nds"</span><span><b class="pill pl-${s}">${{ p: 'PASS', c: 'CAUTION', f: 'FAIL' }[s]}</b></span></div>`; });
    h += `</div><div style="position:absolute;left:350px;top:420px;font-size:15px;font-weight:700;color:#555">Media</div>`;
    ['lf', 'rf', 'lr', 'rr'].forEach((k, i) => { h += `<div class="wheel" style="left:${350 + i * 156}px;top:448px;width:144px;height:96px;border-radius:8px"><img src="assets/real/${k}-c.jpg" alt="" /></div>`; });
    h += `</div><div id="dwarn" style="position:absolute;left:0;right:0;top:560px;height:30px;background:#FFF4EC;color:#B54708;font-size:15px;display:flex;align-items:center;padding-left:22px;opacity:0">Importing this scan will replace the existing values in the inspection section.</div>`;
    h += `<div class="btn ter" style="left:20px;top:612px;width:140px">REFRESH</div><div class="btn" style="left:700px;top:612px;width:130px;background:#E9EEF2;color:#245E8A">CANCEL</div><div class="btn pri" id="applyB" style="left:846px;top:612px;width:130px"><span id="applyT">APPLY</span></div>`;
    d.innerHTML = h;
  })();

  // health rows (S3 slot 5)
  (function () {
    const hr = document.getElementById('hrows');
    let h = '';
    [['th_r', 'f', 'Rear Right', 150], ['th_y', 'c', 'Rear Left', 270], ['th_g', 'p', 'Front Left', 390]].forEach(([id, k, n, y]) => {
      h += `<div style="position:absolute;left:220px;top:${y + 10}px;width:90px;height:4px;background:#C9D3DC" class="harrow"></div>`;
      h += `<div class="lab" style="left:340px;top:${y - 18}px">${n} Health</div>`;
      ['f', 'c', 'p'].forEach((kk, j) => { const txt = { f: 'Fail', c: 'Caution', p: 'Pass' }[kk]; h += `<div class="hb ${kk}" style="left:${340 + j * 140}px;top:${y}px;width:128px">${txt}${kk === k ? `<div class="fill hfill-${k}">${txt}</div>` : ''}</div>`; });
    });
    hr.innerHTML = h;
  })();
  (function () {
    const z = document.getElementById('id_scans');
    let h = '';
    for (let i = 0; i < 3; i++) h += `<div class="idscan" style="position:absolute;left:0;top:${20 + i * 46}px;padding:8px 14px;border-radius:10px;background:#FFF1E7;color:#C2410C;font-weight:900;font-size:16px;opacity:0"><img src="assets/acv-logo.png" style="height:14px;vertical-align:-2px;margin-right:6px" alt="" />Scan · ACV-48213</div>`;
    z.innerHTML = h;
  })();
  (function () {
    const r = document.getElementById('h_rows');
    r.innerHTML = TIRES.map(([n, v, s]) => `<div class="hrow" style="display:grid;grid-template-columns:1fr 130px 120px;align-items:center;padding:10px 0;border-top:1px solid #EEF0F2"><span>${n}</span><span class="hv" style="opacity:0;font-weight:900;text-align:right;font-variant-numeric:tabular-nums">${v}/32"</span><span style="text-align:right"><span class="hv pill pl-${s}" style="opacity:0">${{ p: 'PASS', c: 'CAUTION', f: 'FAIL' }[s]}</span></span></div>`).join('');
  })();
  (function () {
    const t = document.getElementById('ticks');
    for (let d = 14; d >= 0; d--) { const x = 190 + (14 - d) * (1540 / 14); const k = document.createElement('div'); k.className = 'tick'; k.style.left = x + 'px'; t.appendChild(k); if (d % 2 === 0) { const l = document.createElement('div'); l.className = 'tlab'; l.style.left = x + 'px'; l.textContent = d === 0 ? 'Today' : d + 'd ago'; t.appendChild(l); } }
    const n = document.getElementById('tenN'); for (let i = 0; i <= 10; i++) { const s = document.createElement('span'); s.textContent = i; s.id = 'tn' + i; n.appendChild(s); }
  })();


  // sheen strips on glass cards
  document.querySelectorAll('.card, .node').forEach(el => { const sh = document.createElement('div'); sh.className = 'sheen'; el.appendChild(sh); });
  // deterministic bokeh
  (function () { const b = document.getElementById('bokeh'); let seed = 7; const r = () => (seed = (seed * 16807) % 2147483647) / 2147483647;
    const cols = ['rgba(255,255,255,.75)', 'rgba(237,109,34,.22)', 'rgba(3,119,179,.18)', 'rgba(186,218,85,.22)'];
    for (let i = 0; i < 22; i++) { const d = document.createElement('div'); d.className = 'bk'; const sz = 8 + r() * 46; d.style.width = d.style.height = sz + 'px'; d.style.left = (r() * 1920) + 'px'; d.style.top = (r() * 1080) + 'px'; d.style.background = cols[i % 4]; d.style.filter = `blur(${1 + r() * 6}px)`; d.id = 'bk' + i; d.dataset.dx = (r() - 0.5) * 220; d.dataset.dy = -40 - r() * 160; b.appendChild(d); } })();
  // cursor ghosts (motion trail)
  ['cur7', 'cur8', 'cur9'].forEach(id => { const c = document.getElementById(id); for (let k = 1; k <= 3; k++) { const g = c.cloneNode(true); g.id = id + 'g' + k; g.setAttribute('class', 'ghost'); c.parentNode.insertBefore(g, c); } });

  // ---------- timeline ----------
  const tl = gsap.timeline({ paused: true });
  const E = 'power3.out', IO = 'power3.inOut', BK = 'back.out(1.7)';
  gsap.set('.tag, .fact, .chk, .mc, .node', { y: 40 });
  gsap.set('.wire i', { scaleX: 0 }); gsap.set('#win10', { scaleX: 0 });
  gsap.set('.slot', { y: 60 });
  const cam = (s, cx, cy, sc, t, d = 1.4, ease = IO) => tl.to(`#${s} .cam`, { x: (960 - cx) * sc, y: (540 - cy) * sc, scale: sc, duration: d, ease }, t);
  const camSet = (s, cx, cy, sc, t) => tl.set(`#${s} .cam`, { x: (960 - cx) * sc, y: (540 - cy) * sc, scale: sc }, t);
  const sceneIn = (s, t, kind) => kind === 'slide'
    ? tl.fromTo(`#${s}`, { opacity: 0, x: 240, filter: 'blur(16px)' }, { opacity: 1, x: 0, filter: 'blur(0px)', duration: 0.8, ease: E }, t)
    : tl.fromTo(`#${s}`, { opacity: 0, scale: 0.93, filter: 'blur(18px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: 0.85, ease: E }, t);
  const sceneOut = (s, t, kind) => kind === 'slide'
    ? tl.to(`#${s}`, { opacity: 0, x: -240, filter: 'blur(16px)', duration: 0.6, ease: 'power2.in' }, t)
    : tl.to(`#${s}`, { opacity: 0, scale: 1.07, filter: 'blur(18px)', duration: 0.65, ease: 'power2.in' }, t);
  const words = (sel, t, gap = 0.1) => tl.to(`${sel} .m>span`, { y: 0, yPercent: 0, duration: 0.7, ease: E, stagger: gap }, t);
  const show = (sel, t, d = 0.7, ease = BK) => tl.to(sel, { opacity: 1, y: 0, x: 0, scale: 1, duration: d, ease }, t);
  const hide = (sel, t, d = 0.4) => tl.to(sel, { opacity: 0, duration: d, ease: 'power2.in' }, t);
  const kick = (sel, t) => tl.fromTo(sel, { opacity: 0, x: -30 }, { opacity: 1, x: 0, duration: 0.6, ease: E }, t);
  const fadeIn = (sel, t, d = 0.5) => tl.to(sel, { opacity: 1, duration: d, ease: 'power1.inOut' }, t);
  const glow = (sel, t, d = 0.5) => tl.fromTo(sel, { opacity: 0, scale: 1.12 }, { opacity: 1, scale: 1, duration: d, ease: BK, immediateRender: false }, t);
  const click = (cur, rp, x, y, t) => { tl.to(cur, { keyframes: [{ scale: 0.8, duration: 0.08 }, { scale: 1, duration: 0.14 }] }, t); tl.fromTo(rp, { x, y, opacity: 0.95, scale: 0.3 }, { x, y, opacity: 0, scale: 1.6, duration: 0.65, ease: 'power2.out', immediateRender: false }, t); };

  const GH = (id) => [1, 2, 3].map(k => `#${id}g${k}`);
  const mv = (sel, x, y, t, d = 0.9) => {
    const id = sel.slice(1);
    tl.to(sel, { x, duration: d, ease: 'power3.inOut' }, t); tl.to(sel, { y, duration: d, ease: 'sine.inOut' }, t);
    GH(id).forEach((g, k) => {
      tl.to(g, { x, duration: d, ease: 'power3.inOut' }, t + 0.025 * (k + 1)); tl.to(g, { y, duration: d, ease: 'sine.inOut' }, t + 0.025 * (k + 1));
      tl.to(g, { keyframes: [{ opacity: 0.16 - k * 0.05, duration: 0.15 }, { opacity: 0.16 - k * 0.05, duration: Math.max(d - 0.4, 0.05) }, { opacity: 0, duration: 0.25 }] }, t);
    });
  };
  const curAt = (sel, x, y, t) => { tl.fromTo(sel, { opacity: 0, x, y }, { opacity: 1, duration: 0.25 }, t); GH(sel.slice(1)).forEach(g => tl.set(g, { x, y }, t)); };
  const sheenAt = (sel, t) => tl.fromTo(`${sel} > .sheen`, { opacity: 1, xPercent: -120 }, { xPercent: 330, opacity: 1, duration: 1.1, ease: 'power2.inOut', immediateRender: false }, t);
  const count = (sel, t, d = 0.8, dec = 0) => document.querySelectorAll(sel).forEach((el, k) => {
    const to = parseFloat(el.dataset.to ?? el.textContent); el.dataset.to = to; const o = { v: 0 };
    tl.fromTo(o, { v: 0 }, { v: to, duration: d, ease: 'power2.out', immediateRender: false, onUpdate: () => { el.textContent = o.v.toFixed(dec); } }, t + k * 0.12);
  });
  const dof = (sel, t, on = true) => tl.to(sel, { filter: on ? 'blur(7px)' : 'blur(0px)', duration: 0.5, ease: 'power2.inOut' }, t);
  const flash = (t, o = 0.5) => tl.fromTo('#flash', { opacity: 0 }, { keyframes: [{ opacity: o, duration: 0.12 }, { opacity: 0, duration: 0.55 }], immediateRender: false }, t);
  const sweep = (t) => tl.fromTo('#sweep', { x: -800, opacity: 0.9 }, { x: 2400, opacity: 0.9, duration: 1.6, ease: 'power2.inOut', immediateRender: false }, t);
  const fillSection = (sec, t, step = 0.22) => {
    tl.to(`#${sec} .acvbadge, #${sec} .mediaic`, { opacity: 1, duration: 0.4 }, t);
    tl.fromTo(`#${sec} .gv`, { opacity: 0, y: 12 }, { opacity: 1, y: 0, duration: 0.4, ease: E, stagger: step, immediateRender: false }, t + 0.1);
    count(`#${sec} .gv`, t + 0.1, 0.7, 1);
    tl.fromTo(`#${sec} .hf`, { opacity: 0, scale: 0.7 }, { opacity: 1, scale: 1, duration: 0.45, ease: 'back.out(2)', stagger: step, immediateRender: false }, t + 0.2);
  };

  // background drift
  tl.to('#o1', { keyframes: [{ x: 260, y: 120, duration: 60 }, { x: 80, y: 300, duration: 60 }, { x: 320, y: 60, duration: TOTAL-120 }], ease: 'sine.inOut' }, 0);
  tl.to('#o2', { keyframes: [{ x: -300, y: -140, duration: 64 }, { x: -120, y: -320, duration: 58 }, { x: -380, y: -60, duration: TOTAL-122 }], ease: 'sine.inOut' }, 0);
  tl.to('#o3', { keyframes: [{ x: -420, y: -260, duration: 50 }, { x: 380, y: -120, duration: 70 }, { x: -120, y: 80, duration: TOTAL-120 }], ease: 'sine.inOut' }, 0);
  tl.to('#o4', { keyframes: [{ x: -520, y: 200, duration: 90 }, { x: -120, y: 60, duration: TOTAL-90 }], ease: 'sine.inOut' }, 0);
  tl.to('#grid', { y: -720, x: -60, duration: TOTAL, ease: 'none' }, 0);
  tl.fromTo('#sweep', { x: -800, opacity: 0.9 }, { x: 2400, opacity: 0.9, duration: 1.6, ease: 'power2.inOut' }, 0.1);
  ORDER.slice(1).forEach(k=>sweep(SC[k].s-0.1));
  tl.fromTo('#bug', { opacity: 0, y: -12 }, { opacity: 1, y: 0, duration: 0.6, ease: E }, SC.s2.s+0.8);
  tl.to('#bug', { opacity: 0, duration: 0.4 }, SC.s13.s-0.5);


  document.querySelectorAll('.bk').forEach((b, i) => tl.to(b, { x: +b.dataset.dx, y: +b.dataset.dy, duration: TOTAL, ease: 'sine.inOut' }, 0));
  { const o = { v: 0 }; const el = document.getElementById('h_num'); tl.fromTo(o, { v: 0 }, { v: 7, duration: 0.8, ease: 'power2.out', immediateRender: false, onUpdate: () => { el.textContent = Math.round(o.v); } }, W(0, 0.22)); }
  count('#sl4 .cnt', W(13, 0) + 0.3, 0.9, 0);
  [['#h_mpi', W(0, .8) + .3], ['#n1', W(4, 0) + .3], ['#n2', W(4, .48) + .3], ['#n3', W(5, .1) + .3], ['#n4', W(6, .1) + .3], ['#n5', W(7, .2) + .3],
   ['#secA', W(24, .2) + .4], ['#recoA', W(25, 0) + .4], ['#secB', W(27, .25) + .4], ['#secC', W(32, 0)], ['#pdf', W(32, .35) + .4], ['#gs', W(34, .4) + .4],
   ['#it', W(37, .3) + .4], ['#prev10', W(37, .7) + .4], ['#ev', W(43, 0)], ['#mkNode', W(44, .2) + .3]].forEach(([s2, t]) => sheenAt(s2, t));
  dof('#secB', W(28, 1) + 0.05); dof('#secB', W(31, 0.6), false);
  dof('#secC', W(32, 0.35)); dof('#gs', W(35, 0.45));

  /* S1 hook */
  sceneIn('s1', 0); camSet('s1', 960, 540, 1.0, 0); camSet('s1', 960, 540, 1.06, 1.9); cam('s1', 960, 540, 1.0, 1.9, 9.5, 'power1.out');
  [0.15, 0.62, 1.09].forEach((t, i) => tl.fromTo(`#cold .cw:nth-child(${i + 1})`, { opacity: 0, scale: 1.8, filter: 'blur(14px)' }, { opacity: 1, scale: 1, filter: 'blur(0px)', duration: 0.38, ease: 'power4.out' }, t));
  tl.to('#cold', { y: -120, opacity: 0, filter: 'blur(10px)', duration: 0.45, ease: 'power3.in' }, 1.75);
  tl.fromTo('#h_w', { opacity: 0, scale: 1.2, rotation: -4 }, { opacity: 1, scale: 1, rotation: 0, duration: 0.9, ease: E }, 1.95);
  tl.fromTo('#laser', { y: -10 }, { keyframes: [{ y: 520, duration: 1.2, ease: 'power1.inOut' }, { y: 0, duration: 1.0, ease: 'power1.inOut' }] }, 2.3);
  show('#h_t1', W(0, 0.22)); show('#h_t2', W(0, 0.42));
  show('#h_w2', W(0, 0.6)); show('#h_w3', W(0, 0.66)); show('#h_w4', W(0, 0.72));
  tl.fromTo('#h_mpi', { opacity: 0, x: 80 }, { opacity: 1, x: 0, duration: 0.8, ease: E }, W(0, 0.8));
  tl.to('#h_rows .hv', { opacity: 1, duration: 0.35, stagger: 0.12 }, W(0, 0.9));
  tl.fromTo('#h_ph', { opacity: 0, y: 120 }, { opacity: 1, y: 0, duration: 0.9, ease: E }, W(1, 0.2));
  show('#h_tech', W(1, 0.5)); show('#h_done', W(1, 0.7));
  tl.to('#h_w, #h_w2, #h_w3, #h_w4, #h_t1, #h_t2, #h_mpi, #h_ph, #h_tech, #h_done', { opacity: 0, scale: 0.92, filter: 'blur(12px)', duration: 0.6, ease: 'power2.in' }, W(2, 0) - 0.5);
  tl.to('#h_title .m>span', { y: 0, duration: 0.7, ease: E, stagger: 0.12 }, W(2, 0));
  flash(W(2, 0.55), 0.35);
  tl.fromTo('#h_sub', { opacity: 0, y: 20 }, { opacity: 1, y: 0, duration: 0.8, ease: E }, W(2, 0) + 1.6);
  sceneOut('s1', SC.s1.e-0.6);

  /* S2 flow */
  sceneIn('s2', (SC.s2.s+0.0)); camSet('s2', 960, 540, 1.0, (SC.s2.s+0.0));
  kick('#k2', W(3, 0)); words('#t2', W(3, 0) + 0.1);
  cam('s2', 330, 600, 1.3, W(4, 0) - 0.3, 1.2); show('#n1', W(4, 0));
  tl.fromTo('#pkt', { opacity: 0, x: 300 }, { opacity: 1, x: 300, duration: 0.2 }, W(4, 0.25));
  tl.to('#w1 i', { scaleX: 1, duration: 1.0, ease: IO }, W(4, 0.3)); tl.to('#pkt', { x: 560, duration: 1.0, ease: IO }, W(4, 0.3));
  cam('s2', 620, 600, 1.3, W(4, 0.3), 1.2); show('#n2', W(4, 0.48));
  tl.to('#rcpt', { opacity: 1, y: 0, x: -30, duration: 0.7, ease: BK }, W(4, 0.78));
  hide('#rcpt', W(5, 0) - 0.2);
  cam('s2', 960, 600, 1.28, W(5, 0) - 0.4, 1.1); tl.to('#w2 i', { scaleX: 1, duration: 0.8, ease: IO }, W(5, 0) - 0.4); tl.to('#pkt', { x: 930, duration: 0.8, ease: IO }, W(5, 0) - 0.4); show('#n3', W(5, 0.1));
  cam('s2', 1330, 600, 1.28, W(6, 0) - 0.4, 1.1); tl.to('#w3 i', { scaleX: 1, duration: 0.8, ease: IO }, W(6, 0) - 0.4); tl.to('#pkt', { x: 1300, duration: 0.8, ease: IO }, W(6, 0) - 0.4); show('#n4', W(6, 0.1));
  cam('s2', 1600, 600, 1.28, W(7, 0) - 0.4, 1.0); tl.to('#w4 i', { scaleX: 1, duration: 0.8, ease: IO }, W(7, 0) - 0.4); tl.to('#pkt', { x: 1670, duration: 0.8, ease: IO }, W(7, 0) - 0.4); show('#n5', W(7, 0.2));
  hide('#pkt', W(7, 0.5));
  cam('s2', 960, 560, 1.0, W(7, 1) - 0.3, 1.4);
  sceneOut('s2', (SC.s2.e-0.55));

  /* S3 contract */
  sceneIn('s3', (SC.s3.s+0.0)); camSet('s3', 960, 560, 1.0, (SC.s3.s+0.0));
  kick('#k3', W(8, 0)); words('#t3', W(8, 0) + 0.1, 0.08);
  tl.fromTo('#json', { opacity: 0, y: 50 }, { opacity: 1, y: 0, duration: 0.8, ease: E }, W(8, 0.6));
  tl.to('#json .ln', { opacity: 1, duration: 0.3, stagger: 0.06 }, W(8, 0.7));
  const slots = [['sl1', ['#L1'], W(9, 0)], ['sl2', ['#L2'], W(11, 0)], ['sl3', ['#L3'], W(12, 0)], ['sl4', ['#L4', '#L4b'], W(13, 0)], ['sl5', ['#L5'], W(14, 0)], ['sl6', ['#L6'], W(15, 0)], ['sl7', ['#L7'], W(16, 0)]];
  slots.forEach(([sl, lines, t], i) => {
    if (i > 0) { const p = slots[i - 1]; tl.to('#' + p[0], { opacity: 0, y: -50, duration: 0.45, ease: 'power2.in' }, t - 0.5); tl.to(p[1].join(','), { backgroundColor: 'rgba(255,178,122,0)', duration: 0.3 }, t - 0.5); }
    tl.to(lines.join(','), { backgroundColor: 'rgba(255,178,122,.22)', duration: 0.3 }, t);
    tl.to('#' + sl, { opacity: 1, y: 0, duration: 0.75, ease: E }, t + 0.1);
    tl.to('#pg' + (i + 1), { opacity: 1, color: '#2E9E44', duration: 0.3 }, t + 0.4);
    tl.to('#pg' + (i + 1), { keyframes: [{ scale: 1.15, duration: 0.15 }, { scale: 1, duration: 0.25 }] }, t + 0.4);
  });
  // slot 1 details: link + routing
  (function () { const p = document.getElementById('idlink'); tl.fromTo(p, { strokeDashoffset: 140, opacity: 0 }, { strokeDashoffset: 0, opacity: 1, duration: 0.8, ease: IO, immediateRender: false }, W(10, 0.05)); })();
  tl.fromTo('#id_b', { opacity: 0, x: 40 }, { opacity: 1, x: 0, duration: 0.7, ease: E }, W(10, 0.25));
  show('#id_once', W(10, 0.35));
  tl.to('.idscan', { opacity: 1, duration: 0.3, stagger: 0.25 }, W(10, 0.62));
  tl.fromTo('.idscan', { x: 0 }, { x: 420, duration: 1.4, ease: IO, stagger: 0.25, immediateRender: false }, W(10, 0.66));
  tl.to('.idscan', { opacity: 0, duration: 0.3, stagger: 0.25 }, W(10, 0.66) + 1.2);
  tl.to('#id_store', { opacity: 1, duration: 0.6 }, W(10, 0.8));
  // slot 4: unit flip at "dealer's own unit"
  tl.to('#unitSeg span:nth-child(1) i', { opacity: 0, duration: 0.3 }, W(13, 0.72)); tl.to('#unitSeg span:nth-child(1) b', { color: '#4a4f57', duration: 0.3 }, W(13, 0.72));
  tl.to('#unitSeg span:nth-child(2) i', { opacity: 1, duration: 0.3 }, W(13, 0.72)); tl.to('#unitSeg span:nth-child(2) b', { color: '#fff', duration: 0.3 }, W(13, 0.72));
  tl.to('#sl4 .u32', { opacity: 0, duration: 0.3 }, W(13, 0.74)); tl.to('#sl4 .umm', { opacity: 1, duration: 0.3 }, W(13, 0.74));
  show('#unitTag', W(13, 0.78));
  tl.to('#unitSeg span:nth-child(2) i', { opacity: 0, duration: 0.3 }, W(13, 1) + 0.6); tl.to('#unitSeg span:nth-child(2) b', { color: '#4a4f57', duration: 0.3 }, W(13, 1) + 0.6);
  tl.to('#unitSeg span:nth-child(1) i', { opacity: 1, duration: 0.3 }, W(13, 1) + 0.6); tl.to('#unitSeg span:nth-child(1) b', { color: '#fff', duration: 0.3 }, W(13, 1) + 0.6);
  tl.to('#sl4 .umm', { opacity: 0, duration: 0.3 }, W(13, 1) + 0.6); tl.to('#sl4 .u32', { opacity: 1, duration: 0.3 }, W(13, 1) + 0.6);
  // slot 5: red/yellow/green then fail/caution/pass
  [['#th_r', 0.27], ['#th_y', 0.34], ['#th_g', 0.48]].forEach(([s, f]) => tl.fromTo(s, { opacity: 0, x: -30 }, { opacity: 1, x: 0, duration: 0.45, ease: BK }, W(14, f)));
  [['.hfill-f', 0.66], ['.hfill-c', 0.76], ['.hfill-p', 0.92]].forEach(([s, f]) => tl.fromTo(s, { opacity: 0, scale: 0.7 }, { opacity: 1, scale: 1, duration: 0.45, ease: 'back.out(2)', immediateRender: false }, W(14, f)));
  tl.fromTo('.harrow', { scaleX: 0, transformOrigin: 'left' }, { scaleX: 1, duration: 0.4, stagger: 0.25, immediateRender: false }, W(14, 0.6));
  // slot 6 photos drop in
  tl.fromTo('.ph6', { opacity: 0, y: -40 }, { opacity: 1, y: 0, duration: 0.6, ease: BK, stagger: 0.15, immediateRender: false }, W(15, 0.2));
  glow('#g7', W(16, 0.7));
  cam('s3', 1400, 560, 1.12, W(16, 0.5), 1.2);
  sceneOut('s3', (SC.s3.e-0.6));

  /* S4 match */
  sceneIn('s4', (SC.s4.s+0.0)); camSet('s4', 960, 560, 1.0, (SC.s4.s+0.0));
  kick('#k4', W(17, 0)); words('#t4', W(17, 0) + 0.1);
  tl.fromTo('#axis, #ticks', { opacity: 0 }, { opacity: 1, duration: 0.6 }, W(17, 0.6));
  tl.fromTo('#pin', { opacity: 0, y: -60 }, { opacity: 1, y: 0, duration: 0.8, ease: 'bounce.out' }, W(17, 0.9));
  tl.to('#win10', { scaleX: 1, duration: 1.4, ease: IO }, W(18, 0.1));
  tl.to('#ten', { opacity: 1, duration: 0.4 }, W(18, 0.15));
  for (let i = 0; i <= 10; i++) { const t = W(18, 0.15) + i * 0.12; tl.set('#tn' + i, { opacity: 1 }, t); if (i > 0) tl.set('#tn' + (i - 1), { opacity: 0 }, t); }
  show('#mA', W(18, 0.6)); show('#mB', W(18, 0.66)); show('#mC', W(18, 0.72)); show('#mD', W(18, 0.78));
  tl.to('#s4 .vin', { backgroundColor: '#FFE0B6', color: '#B54708', duration: 0.3, stagger: 0.1 }, W(18, 0.88));
  tl.to('#mA .x, #mB .x', { opacity: 1, duration: 0.4, stagger: 0.3 }, W(19, 0.1));
  tl.to('#mA, #mB', { opacity: 0.55, duration: 0.4, stagger: 0.3 }, W(19, 0.3));
  cam('s4', 1380, 450, 1.25, W(20, 0) - 0.3, 1.3);
  (function () { const a = document.getElementById('arcP'); const L = a.getTotalLength(); tl.fromTo(a, { strokeDasharray: L, strokeDashoffset: L }, { strokeDashoffset: 0, duration: 0.8, ease: IO }, W(20, 0.4)); })();
  tl.to('#mD', { boxShadow: '0 0 0 6px rgba(237,109,34,.35), 0 20px 44px rgba(20,33,61,.13)', duration: 0.4 }, W(20, 0.8));
  show('#linked', W(20, 0.85));
  sceneOut('s4', (SC.s4.e-0.6));

  /* S5 route sheet */
  sceneIn('s5', (SC.s5.s+0.0)); camSet('s5', 960, 560, 1.0, (SC.s5.s+0.0));
  kick('#k5', (SC.s5.s+0.15)); words('#t5', (SC.s5.s+0.25));
  tl.fromTo('#w5', { opacity: 0, y: 120, rotationX: 16, transformPerspective: 1800 }, { opacity: 1, y: 0, rotationX: 0, duration: 0.9, ease: E }, (SC.s5.s+0.4));
  cam('s5', 160 + 450 * (1600 / 1920), 230 + 44 + 300 * (1600 / 1920), 1.9, W(21, 0.35), 1.2);
  glow('#g5', W(21, 0.75));
  cam('s5', 860, 520, 1.25, W(22, 0.1), 1.5);
  sceneOut('s5', (SC.s5.e-0.7));

  /* S6 scenario 1 */
  sceneIn('s6', (SC.s6.s+0.0), 'slide'); camSet('s6', 960, 560, 1.0, (SC.s6.s+0.0));
  kick('#k6', W(23, 0)); words('#t6', W(23, 0) + 0.1);
  show('#c6a', W(23, 0.6)); show('#c6b', W(24, 0.05));
  tl.fromTo('#secA', { opacity: 0, y: 120 }, { opacity: 1, y: 0, duration: 0.9, ease: E }, W(24, 0.2));
  cam('s6', 1180, 600, 1.15, W(24, 0.45), 1.4);
  fillSection('secAin', W(24, 0.62));
  tl.fromTo('#zero6', { opacity: 0, scale: 1.6 }, { opacity: 1, y: 0, scale: 1, duration: 0.5, ease: 'back.out(2.2)' }, W(24, 0.88));
  cam('s6', 960, 600, 1.0, W(24, 1) + 0.3, 1.0);
  tl.to('#secA', { opacity: 0, x: -120, duration: 0.6, ease: 'power2.in' }, W(25, 0) - 0.3);
  hide('#c6a, #c6b, #zero6', W(25, 0) - 0.3);
  tl.fromTo('#recoA', { opacity: 0, x: 160, rotationY: -12, transformPerspective: 1800 }, { opacity: 1, x: 0, rotationY: 0, duration: 0.9, ease: E }, W(25, 0));
  glow('#gR1', W(25, 0.45)); hide('#gR1', W(25, 0.72), 0.3);
  glow('#gR2', W(25, 0.72));
  cam('s6', 1300, 640, 1.15, W(25, 0.7), 1.2);
  hide('#gR2', W(26, 0) - 0.3, 0.3);
  cam('s6', 560, 720, 1.45, W(26, 0), 1.2);
  glow('#gEd', W(26, 0.3));
  tl.to('#rvOld', { opacity: 0, duration: 0.2 }, W(26, 0.42)); tl.to('#rvNew', { opacity: 1, duration: 0.2 }, W(26, 0.44));
  tl.fromTo('#caret', { opacity: 1 }, { keyframes: [{ opacity: 0, duration: 0.25 }, { opacity: 1, duration: 0.25 }, { opacity: 0, duration: 0.25 }, { opacity: 1, duration: 0.25 }, { opacity: 0, duration: 0.25 }], immediateRender: false }, W(26, 0.46));
  tl.fromTo('#tagEd', { opacity: 0, y: 20 }, { opacity: 1, y: 0, duration: 0.6, ease: BK, immediateRender: false }, W(26, 0.6));
  cam('s6', 960, 600, 1.0, W(26, 1) + 0.2, 1.0);
  sceneOut('s6', (SC.s6.e-0.6), 'slide');

  /* S7 scenario 2 */
  sceneIn('s7', (SC.s7.s+0.0), 'slide'); camSet('s7', 960, 600, 1.0, (SC.s7.s+0.0));
  kick('#k7', W(27, 0)); words('#t7', W(27, 0) + 0.1);
  tl.fromTo('#secB', { opacity: 0, y: 120 }, { opacity: 1, y: 0, duration: 0.9, ease: E }, W(27, 0.25));
  tl.fromTo('#toast7', { opacity: 0, x: 120 }, { opacity: 1, x: 0, y: 0, duration: 0.6, ease: BK }, W(27, 0.85));
  hide('#toast7', W(28, 0.6));
  const VAS = [190 + 20 + 1500 - 155, 320 + 16 + 28];         // View Available Scans button centre
  curAt('#cur7', 1200, 900, W(28, 0) - 0.4);
  cam('s7', VAS[0] - 200, VAS[1] + 80, 1.5, W(28, 0) - 0.4, 1.0);
  mv('#cur7', VAS[0] - 6, VAS[1] - 4, W(28, 0) - 0.3, 1.0);
  click('#cur7', '#rp7', VAS[0], VAS[1], W(28, 0.85));
  cam('s7', 960, 540, 1.0, W(28, 1), 0.8);
  fadeIn('#scrim7', W(28, 1) + 0.05, 0.3);
  tl.fromTo('#dlg', { opacity: 0, scale: 0.92 }, { opacity: 1, scale: 1, duration: 0.55, ease: E }, W(28, 1) + 0.1);
  const SC2 = [460 + 165, 200 + 127], APL = [460 + 911, 200 + 636];
  mv('#cur7', SC2[0], SC2[1], W(29, 0) - 0.2, 0.7);
  click('#cur7', '#rp7', SC2[0], SC2[1], W(29, 0.6));
  tl.to('#sel2', { opacity: 1, duration: 0.2 }, W(29, 0.65));
  hide('#dph', W(29, 0.7), 0.2);
  tl.fromTo('#dpv', { opacity: 0, y: 14 }, { opacity: 1, y: 0, duration: 0.5, ease: E }, W(29, 0.9));
  fadeIn('#dwarn', W(30, 0.2), 0.4);
  cam('s7', 1125, 470, 1.4, W(30, 0), 1.0);
  cam('s7', 1200, 640, 1.15, W(31, 0) - 0.3, 0.8);
  mv('#cur7', APL[0], APL[1], W(31, 0) - 0.3, 0.8);
  click('#cur7', '#rp7', APL[0], APL[1], W(31, 0.35));
  tl.set('#applyT', { opacity: 0.6 }, W(31, 0.4));
  tl.to('#dlg', { opacity: 0, scale: 0.96, duration: 0.35 }, W(31, 0.6)); tl.to('#scrim7', { opacity: 0, duration: 0.35 }, W(31, 0.6)); hide('#cur7', W(31, 0.6), 0.2);
  cam('s7', 1180, 600, 1.12, W(31, 0.6), 0.8);
  fillSection('secBin', W(31, 0.75), 0.12);
  tl.fromTo('#done7', { opacity: 0, scale: 1.5 }, { opacity: 1, y: 0, scale: 1, duration: 0.5, ease: 'back.out(2.2)' }, W(31, 0.95));
  sceneOut('s7', (SC.s7.e-0.7));

  /* S8 report + customer */
  sceneIn('s8', (SC.s8.s+0.0)); camSet('s8', 960, 600, 1.0, (SC.s8.s+0.0));
  kick('#k8', W(32, 0) - 0.3); words('#t8', W(32, 0) - 0.2);
  tl.fromTo('#secC', { opacity: 0, y: 100 }, { opacity: 1, y: 0, duration: 0.8, ease: E }, W(32, 0) - 0.2);
  const VR = [120 + 20 + 1500 - 330 - 105, 300 + 16 + 28];
  curAt('#cur8', 1000, 900, W(32, 0));
  cam('s8', VR[0], VR[1] + 100, 1.6, W(32, 0), 1.0);
  mv('#cur8', VR[0] - 4, VR[1] - 2, W(32, 0.02), 0.9);
  click('#cur8', '#rp8', VR[0], VR[1], W(32, 0.2));
  hide('#cur8', W(32, 0.3), 0.2);
  cam('s8', 1100, 600, 1.0, W(32, 0.3), 1.0);
  tl.fromTo('#pdf', { opacity: 0, x: 260, rotationY: -20, transformPerspective: 1800 }, { opacity: 1, x: 0, rotationY: 0, duration: 0.9, ease: E }, W(32, 0.35));
  tl.to('#secC', { opacity: 0.35, duration: 0.5 }, W(32, 0.35));
  tl.to('#pdf', { opacity: 0, x: 240, duration: 0.6, ease: 'power2.in' }, W(33, 0) - 0.5);
  tl.to('#secC', { opacity: 0, x: -140, duration: 0.6, ease: 'power2.in' }, W(33, 0) - 0.5);
  tl.fromTo('#ph8', { opacity: 0, y: 160, rotation: 5 }, { opacity: 1, y: 0, rotation: 0, duration: 0.9, ease: E }, W(33, 0));
  show('#cap8', W(33, 0.3));
  tl.to('#cust8', { y: -170, duration: 1.8, ease: IO }, W(33, 0.5));
  sceneOut('s8', (SC.s8.e-0.7));

  /* S9 dealer control */
  sceneIn('s9', (SC.s9.s+0.0)); camSet('s9', 960, 560, 1.0, (SC.s9.s+0.0));
  kick('#k9', W(34, 0)); words('#t9', W(34, 0) + 0.1);
  tl.fromTo('#gs', { opacity: 0, y: 100 }, { opacity: 1, y: 0, duration: 0.8, ease: E }, W(34, 0.4));
  const CFG = [200 + 1520 - 30 - 30 - 80, 260 + 64 + 30 + 26 + 56 + 30 + 66 + 22 + 30];
  curAt('#cur9', 1100, 950, W(35, 0) - 0.4);
  cam('s9', CFG[0] - 150, CFG[1], 1.45, W(35, 0) - 0.4, 1.0);
  mv('#cur9', CFG[0], CFG[1], W(35, 0) - 0.3, 0.9);
  click('#cur9', '#rp9', CFG[0], CFG[1], W(35, 0.35));
  cam('s9', 960, 560, 1.0, W(35, 0.4), 0.8);
  tl.fromTo('#eis', { opacity: 0, scale: 0.94 }, { opacity: 1, scale: 1, duration: 0.6, ease: E }, W(35, 0.45));
  mv('#cur9', 1330, 412, W(35, 0.6), 0.7);
  glow('#g9u', W(35, 0.75));
  hide('#g9u', W(36, 0) - 0.2, 0.3);
  cam('s9', 1320, 610, 1.6, W(36, 0.05), 1.0);
  mv('#cur9', 1384, 664, W(36, 0.1), 0.8);
  glow('#g9t', W(36, 0.3));
  click('#cur9', '#rp9', 1384, 664, W(36, 0.5));
  tl.to('#eisTg', { backgroundColor: '#8FB6D3', duration: 0.2 }, W(36, 0.52)); tl.to('#eisTgK', { x: 21, backgroundColor: '#2C6693', duration: 0.2 }, W(36, 0.52));
  tl.to('#g9t', { boxShadow: '0 0 0 4px #2E9E44, 0 0 0 12px rgba(46,158,68,.18), 0 0 40px rgba(46,158,68,.4)', duration: 0.3 }, W(36, 0.52));
  hide('#cur9', W(36, 0.8), 0.2);
  cam('s9', 1100, 560, 1.0, W(36, 1), 0.9);
  show('#tag9', W(36, 1) + 0.2);
  sceneOut('s9', (SC.s9.e-0.6));

  /* S10 per inspection type */
  sceneIn('s10', (SC.s10.s+0.0)); camSet('s10', 960, 600, 1.0, (SC.s10.s+0.0));
  kick('#k10', W(37, 0)); words('#t10', W(37, 0) + 0.1);
  tl.fromTo('#it', { opacity: 0, y: 100 }, { opacity: 1, y: 0, duration: 0.8, ease: E }, W(37, 0.3));
  
  tl.fromTo('#prev10', { opacity: 0, x: 80 }, { opacity: 1, x: 0, duration: 0.8, ease: E }, W(37, 0.7));
  const segTo = (n, t) => { [1, 2, 3].forEach(k => { tl.to(`#qs${k} i`, { opacity: k === n ? 1 : 0, duration: 0.25 }, t); tl.to(`#qs${k} b`, { color: k === n ? '#fff' : '#4a4f57', duration: 0.25 }, t); }); };
  segTo(1, W(38, 0.02)); tl.to('#qseg', { keyframes: [{ scale: 1.06, duration: 0.15 }, { scale: 1, duration: 0.25 }] }, W(38, 0.02));
  segTo(2, W(38, 0.34)); tl.to('#pv_fill', { opacity: 0, duration: 0.25 }, W(38, 0.34)); tl.to('#pv_tech', { opacity: 1, duration: 0.25 }, W(38, 0.36));
  segTo(3, W(38, 0.75)); tl.to('#pv_tech', { opacity: 0, duration: 0.25 }, W(38, 0.75)); tl.to('#pv_hide', { opacity: 1, duration: 0.25 }, W(38, 0.77));
  segTo(1, W(38, 1) + 0.5); tl.to('#pv_hide', { opacity: 0, duration: 0.25 }, W(38, 1) + 0.5); tl.to('#pv_fill', { opacity: 1, duration: 0.25 }, W(38, 1) + 0.52);
  cam('s10', 1180, 560, 1.15, W(39, 0), 1.0);
  tl.to('#tglk', { x: -26, duration: 0.25 }, W(39, 0.45)); tl.to('#tgl', { backgroundColor: '#C9CED4', duration: 0.25 }, W(39, 0.45)); tl.to('#tglk', { backgroundColor: '#fff', duration: 0.25 }, W(39, 0.45));
  tl.to('#pv_ph', { opacity: 0.1, duration: 0.3 }, W(39, 0.47)); tl.to('#pv_noph', { opacity: 1, duration: 0.3 }, W(39, 0.5));
  tl.to('#tglk', { x: 0, duration: 0.25 }, W(39, 1) + 0.4); tl.to('#tgl', { backgroundColor: '#8FB6D3', duration: 0.25 }, W(39, 1) + 0.4); tl.to('#tglk', { backgroundColor: '#0377B3', duration: 0.25 }, W(39, 1) + 0.4);
  tl.to('#pv_noph', { opacity: 0, duration: 0.3 }, W(39, 1) + 0.4); tl.to('#pv_ph', { opacity: 1, duration: 0.3 }, W(39, 1) + 0.45);
  sceneOut('s10', (SC.s10.e-0.7));

  /* S11 customer */
  sceneIn('s11', (SC.s11.s+0.0)); camSet('s11', 960, 540, 1.0, (SC.s11.s+0.0)); cam('s11', 1040, 560, 1.05, (SC.s11.s+0.0), 8.2, 'none');
  kick('#k11', W(40, 0)); words('#t11', W(40, 0) + 0.1);
  tl.fromTo('#ph11', { opacity: 0, y: 160, rotation: 6 }, { opacity: 1, y: 0, rotation: 0, duration: 0.9, ease: E }, W(40, 0.15));
  tl.to('#typ11', { opacity: 1, duration: 0.15 }, W(40, 0.3));
  tl.to('#typ11 i', { keyframes: [{ y: -6, duration: 0.15 }, { y: 0, duration: 0.15 }], stagger: 0.08 }, W(40, 0.32));
  hide('#typ11', W(40, 0.45), 0.1);
  tl.fromTo('#bub11', { opacity: 0, scale: 0.7, transformOrigin: '0% 100%' }, { opacity: 1, scale: 1, duration: 0.5, ease: 'back.out(2)' }, W(40, 0.47));
  show('#f1', W(40, 0.6)); show('#f2', W(40, 0.88)); show('#f3', W(41, 0.05));
  sceneOut('s11', (SC.s11.e-0.7));

  /* S12 summary */
  sceneIn('s12', (SC.s12.s+0.0)); camSet('s12', 960, 560, 1.0, (SC.s12.s+0.0));
  kick('#k12', W(42, 0) - 0.2); words('#t12', W(42, 0));
  tl.fromTo('#ev', { opacity: 0, x: -60 }, { opacity: 1, x: 0, duration: 0.8, ease: E }, W(43, 0) - 0.3);
  [['#ev1', 0.28], ['#ev2', 0.5], ['#ev3', 0.78]].forEach(([s, f]) => tl.fromTo(s, { backgroundColor: 'rgba(255,178,122,0)' }, { backgroundColor: 'rgba(255,178,122,.22)', duration: 0.35, immediateRender: false }, W(43, f)));
  (function () { const a = document.getElementById('evArrow'); tl.fromTo(a, { strokeDasharray: 210, strokeDashoffset: 210 }, { strokeDashoffset: 0, duration: 0.6, ease: IO }, W(44, 0) - 0.1); })();
  tl.fromTo('#mkNode', { opacity: 0, scale: 0.8 }, { opacity: 1, scale: 1, duration: 0.6, ease: BK }, W(44, 0.2));
  tl.to('#fan', { opacity: 1, duration: 0.5 }, W(44, 0.6));
  show('#out1', W(44, 0.7)); show('#out2', W(44, 0.85)); show('#out3', W(44, 1));
  sceneOut('s12', (SC.s12.e-0.6));

  /* S13 end */
  sceneIn('s13', (SC.s13.s+0.0)); camSet('s13', 960, 540, 1.05, (SC.s13.s+0.0)); cam('s13', 960, 540, 1.0, (SC.s13.s+0.0), 7.2, 'power1.out');
  [[1, 44, 0], [2, 44, 0.45], [3, 45, 0], [4, 45, 0.25], [5, 45, 0.5], [6, 46, 0.3], [7, 46, 0.55], [8, 46, 0.8]].forEach(([n, i, f]) => tl.to(`#endT .m:nth-of-type(${n})>span`, { y: 0, duration: 0.55, ease: E }, W(i, f)));
  flash(W(45, 0), 0.3); flash(W(47, 0.3), 0.3);
  tl.fromTo('#endLock', { opacity: 0, y: 30, scale: 0.9 }, { opacity: 1, y: 0, scale: 1, duration: 0.8, ease: BK }, W(47, 1) + 0.3);
  tl.to('#s13', { opacity: 0, duration: 0.6 }, TOTAL-0.7);

  window.__timelines = window.__timelines || {}; window.__timelines['main'] = tl; tl.seek(0);
</script>
</body>
</html>
