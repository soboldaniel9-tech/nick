<!DOCTYPE html>
<html lang="de">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mein digitales Notizbuch</title>
<style>
:root{--bg:#eef1f7;--panel:#fff;--ink:#202638;--muted:#758096;--accent:#536dfe;--line:#dce2ed}
*{box-sizing:border-box}body{margin:0;font-family:Inter,system-ui,Arial,sans-serif;background:var(--bg);color:var(--ink);height:100vh;overflow:hidden}
button,input,select{font:inherit}button{border:0;border-radius:10px;padding:9px 12px;background:#edf0f8;color:var(--ink);cursor:pointer}button:hover{filter:brightness(.97)}button.primary{background:var(--accent);color:white}button.active{background:#dce2ff;color:#3149d8;outline:2px solid #aebaff}
.app{height:100dvh;display:grid;grid-template-columns:260px 1fr;grid-template-rows:62px 1fr}
.top{grid-column:1/-1;background:#20283b;color:white;display:flex;align-items:center;justify-content:space-between;padding:0 18px;gap:12px}
.brand{font-weight:800;letter-spacing:.2px;display:flex;align-items:center;gap:10px}.brand-mark{background:#7185ff;border-radius:10px;padding:7px}
.top-actions{display:flex;gap:8px}.top button{background:#35405a;color:white}
.sidebar{background:#f8f9fc;border-right:1px solid var(--line);padding:14px;overflow:auto}
.side-head{display:flex;justify-content:space-between;align-items:center;margin-bottom:12px}.side-head strong{font-size:14px}
.tree{display:flex;flex-direction:column;gap:5px}.folder-row,.page-row{display:flex;align-items:center;gap:7px;padding:8px;border-radius:9px;cursor:pointer;font-size:14px}.folder-row:hover,.page-row:hover{background:#edf0f8}.folder-row.selected,.page-row.selected{background:#e5eaff;color:#304bd7}.folder-row .name,.page-row .name{flex:1;overflow:hidden;text-overflow:ellipsis;white-space:nowrap}.pages{margin-left:17px;display:flex;flex-direction:column;gap:3px}.page-row{font-size:13px;padding:7px}.mini{padding:4px 7px;font-size:12px;border-radius:7px}
.main{min-width:0;display:flex;flex-direction:column;overflow:hidden}.toolbar{background:white;border-bottom:1px solid var(--line);padding:10px 14px;display:flex;align-items:center;gap:8px;flex-wrap:wrap}
.group{display:flex;align-items:center;gap:5px;padding-right:9px;margin-right:2px;border-right:1px solid var(--line)}.group:last-child{border:0}
.toolbar label{font-size:12px;color:var(--muted)}input[type=color]{width:34px;height:34px;border:0;background:transparent;padding:0;cursor:pointer}input[type=range]{width:95px;accent-color:var(--accent)}
.workspace{flex:1;overflow:auto;padding:24px;display:flex;justify-content:center;align-items:flex-start}
.paper{position:relative;width:min(850px,100%);min-height:1050px;background-color:white;box-shadow:0 8px 30px #26334b18;border-radius:3px;overflow:hidden}
.paper.ruled{background-image:repeating-linear-gradient(to bottom,transparent 0,transparent 31px,#d8e4f5 32px)}.paper.grid{background-image:linear-gradient(#e2e8f2 1px,transparent 1px),linear-gradient(90deg,#e2e8f2 1px,transparent 1px);background-size:24px 24px}.paper.dotted{background-image:radial-gradient(#cbd5e5 1px,transparent 1px);background-size:20px 20px}
.paper:before{content:"";position:absolute;top:0;bottom:0;left:62px;border-left:1px solid #f1b6bd;pointer-events:none;opacity:.8}.paper.blank:before{display:none}
.writing{position:relative;z-index:1;min-height:1050px;padding:35px 48px 60px 82px;outline:none;font-size:17px;line-height:32px;white-space:pre-wrap;overflow-wrap:anywhere;caret-color:#304bd7}
.writing:empty:before{content:"Schreibe hier deine Notizen…";color:#aab2c2;pointer-events:none}
#draw{position:absolute;inset:0;width:100%;height:100%;z-index:2;touch-action:none;cursor:crosshair}
.paper.draw-mode .writing{pointer-events:none}
.status{padding:7px 15px;background:#fff;border-top:1px solid var(--line);font-size:12px;color:var(--muted);display:flex;justify-content:space-between}
.empty{color:var(--muted);text-align:center;padding:35px 10px;font-size:13px}
.modal-back{position:fixed;inset:0;background:#11182770;display:none;align-items:center;justify-content:center;padding:20px;z-index:10}.modal{background:white;border-radius:16px;padding:20px;width:min(360px,100%);box-shadow:0 15px 50px #0003}.modal h3{margin:0 0 14px}.modal input{width:100%;padding:11px;border:1px solid var(--line);border-radius:9px;margin:8px 0 14px}.modal-actions{display:flex;justify-content:flex-end;gap:8px}
@media(max-width:700px){.app{grid-template-columns:1fr;grid-template-rows:56px auto 1fr}.top{grid-column:1}.sidebar{grid-row:2;max-height:150px;border-right:0;border-bottom:1px solid var(--line);padding:8px 12px}.side-head{margin-bottom:5px}.tree{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:4px}.pages{grid-column:1/-1;margin-left:10px;display:flex;flex-direction:row;flex-wrap:wrap}.folder-row{padding:6px;font-size:12px}.page-row{padding:5px;font-size:12px}.main{grid-row:3}.toolbar{padding:7px;gap:6px}.group{padding-right:6px;gap:4px}button{padding:8px 9px;font-size:13px}.workspace{padding:10px}.paper{min-height:850px}.writing{min-height:850px;padding:28px 20px 50px 48px;font-size:16px;line-height:30px}.paper:before{left:34px}.top-actions button{font-size:12px;padding:7px}.brand{font-size:14px}}

/* Modernes, aufgeräumtes Design */
:root{--bg:#f3f5fb;--panel:#ffffff;--ink:#20283b;--muted:#7b8498;--accent:#586cf5;--line:#e6e9f2}
body{background:linear-gradient(135deg,#f4f6fc 0%,#edf0f8 100%);color:var(--ink)}
.top{background:rgba(28,36,57,.97);box-shadow:0 4px 18px #17213b20;padding-inline:22px}
.brand-mark{background:linear-gradient(135deg,#8192ff,#596cf4);box-shadow:0 4px 12px #6478ff55}
.sidebar{background:rgba(255,255,255,.88);backdrop-filter:blur(12px)}
.side-head strong{letter-spacing:.07em;color:#68738a;font-size:11px}
.folder-row,.page-row{transition:background .15s,transform .15s}
.folder-row:hover,.page-row:hover{background:#edf0ff}
.folder-row.selected,.page-row.selected{background:#e9edff;color:#4258e8}
.toolbar{box-shadow:0 3px 14px #25345a08;padding:11px 16px}
button{transition:transform .12s,filter .12s,box-shadow .12s;border:1px solid #e8ebf3}
button:active{transform:scale(.97)}
button.primary{background:linear-gradient(135deg,#6679ff,#4e62e8);box-shadow:0 4px 12px #596cf433}
button.active{background:#e9edff;color:#4056e8;border-color:#cbd3ff;outline:0}
.group{border-color:#edf0f5}
.workspace{background:linear-gradient(135deg,#f1f3f9,#e9edf6);padding:28px}
.paper{border-radius:8px;box-shadow:0 14px 40px #26334b18,0 2px 6px #26334b0b}
.writing{color:#202638}
.status{background:#fff}
select{border:1px solid #e4e8f1;border-radius:9px;padding:8px;color:#30394e;background:#fff}
@media(max-width:700px){.workspace{padding:9px}.top{padding-inline:12px}}

.home-screen{position:fixed;inset:62px 0 0 0;z-index:8;background:linear-gradient(145deg,#f5f7ff,#e9edfa);overflow:auto;padding:clamp(20px,5vw,56px);display:none}
.home-inner{max-width:1050px;margin:auto}.home-hero{padding:30px;border-radius:24px;background:linear-gradient(125deg,#263451,#5369d9);color:white;box-shadow:0 16px 40px #34477b30}
.home-hero h1{font-size:clamp(26px,5vw,42px);margin:8px 0}.home-hero p{color:#e0e6ff;margin:0 0 20px}
.home-actions{display:flex;gap:10px;flex-wrap:wrap}.home-actions button{background:white;color:#3348bd;border:0;font-weight:650;padding:11px 16px}
.home-section{margin-top:28px}.home-section h2{font-size:17px}.home-folders{display:grid;grid-template-columns:repeat(auto-fill,minmax(190px,1fr));gap:12px}
.home-folder{background:white;border:1px solid #e7eaf3;border-radius:15px;padding:16px;cursor:pointer;box-shadow:0 4px 15px #27334c08}.home-folder strong{display:block;margin:7px 0 3px}.home-folder small{color:#7b8498}
.home-hint{color:#7b8498;font-size:12px;margin-top:12px}
.layout-choice{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:9px;margin:12px 0 18px}.layout-choice button{padding:14px 10px;background:#f4f6fb;border:1px solid #e4e8f1}.layout-choice button.chosen{border-color:#687cff;background:#edf0ff;color:#4056dc}
.modal select{width:100%;padding:11px;border:1px solid var(--line);border-radius:9px;margin:8px 0 14px}
/* Bibliotheks-Startseite im ruhigen meBOOK-Stil – auf allen Bildschirmgrößen */
.home-screen{position:fixed;inset:0;z-index:80;display:none;overflow:auto;background:#f7f7fa;padding:clamp(12px,3vw,34px);}
.home-inner{max-width:1450px;min-height:calc(100dvh - 2*clamp(12px,3vw,34px));margin:auto;background:#fff;border-radius:34px;display:grid;grid-template-columns:104px minmax(0,1fr);box-shadow:0 12px 55px #20243b0c;overflow:hidden;}
.library-rail{border-right:1px solid #f0f0f3;display:flex;align-items:center;flex-direction:column;gap:15px;padding:28px 14px;}
.library-logo{font-size:30px;font-weight:900;color:#111;line-height:1;margin:8px 0 25px;}
.rail-btn{width:58px;height:58px;border:0;border-radius:16px;background:transparent;color:#626875;font-size:23px;display:grid;place-items:center;padding:0;}
.rail-btn.active{background:#5236ed;color:#fff;box-shadow:0 7px 18px #5236ed35;}
.rail-btn:hover{background:#f2f1ff;color:#5236ed;filter:none}.rail-btn.active:hover{background:#5236ed;color:#fff}
.library-main{min-width:0;padding:30px clamp(18px,4vw,48px) 42px;}
.library-top{height:42px;display:flex;justify-content:flex-end;align-items:center;gap:12px;color:#424956;margin-bottom:26px;}
.library-icon{border:0;background:transparent;color:#414754;font-size:21px;padding:8px;border-radius:10px;}
.library-heading{display:flex;align-items:center;justify-content:space-between;gap:15px;margin-bottom:30px;}
.library-heading h1{font-size:22px;letter-spacing:-.03em;margin:0;font-weight:750;color:#20232b;}
.library-heading select{border:0;background:#f8f8fa;border-radius:22px;padding:10px 15px;color:#6b707a;font-size:12px;}
.library-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(150px,1fr));gap:32px 28px;}
.library-card{min-width:0;text-align:center;cursor:pointer;border:0;background:transparent;padding:0;color:#242832;}
.library-card:hover .book-cover{transform:translateY(-4px);box-shadow:0 12px 24px #22233320;}
.book-cover{height:190px;width:100%;max-width:150px;margin:0 auto 13px;border-radius:3px 11px 11px 3px;box-shadow:4px 5px 9px #20243b17;display:flex;align-items:center;justify-content:center;position:relative;overflow:hidden;transition:.18s ease;border:1px solid #00000008;}
.book-cover:after{content:"";position:absolute;inset:0 auto 0 0;width:8px;background:#00000012;}
.cover-art{font-size:34px;opacity:.82;filter:drop-shadow(0 3px 3px #0002);}
.cover-title{position:absolute;left:13px;right:10px;bottom:15px;text-align:left;font-size:11px;font-weight:800;letter-spacing:.08em;color:#ffffffd9;text-transform:uppercase;}
.cover-ruled{background:linear-gradient(145deg,#b8e3e8 0 48%,#f49ab0 49% 100%);}
.cover-grid{background:linear-gradient(135deg,#d9dfb0,#a8b47b);}
.cover-dotted{background:linear-gradient(145deg,#f6d9d4,#b9d1df);}
.cover-blank{background:linear-gradient(145deg,#f7e6bd,#e7b6a8);}
.cover-planner{background:linear-gradient(145deg,#f5c5b7,#e9a1aa);}
.cover-todo{background:linear-gradient(145deg,#f18b62,#d85a45);}
.cover-school{background:linear-gradient(145deg,#4f775d,#24523c);}
.library-card strong{display:block;font-size:13px;font-weight:650;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;margin-bottom:5px;}
.library-card small{font-size:11px;color:#a0a3aa;}
.new-book{height:190px;width:100%;max-width:150px;margin:0 auto 13px;border:2px dashed #dedaf7;border-radius:5px;background:#fff;display:grid;place-items:center;color:#8b7bea;font-size:45px;font-weight:300;}
.new-card:hover .new-book{background:#faf9ff;border-color:#9c91ed;}
.library-lower{margin-top:42px;border-top:1px solid #f0f0f3;padding-top:24px;}
.library-lower h2{font-size:15px;margin:0 0 15px;color:#454b57;}
.folder-chips{display:flex;gap:10px;flex-wrap:wrap;}
.folder-chip{border:1px solid #ececf2;background:#fff;border-radius:13px;padding:11px 14px;color:#555d6b;font-size:12px;}
.folder-chip:hover{background:#f6f5ff;border-color:#ddd8ff;filter:none;}
.library-empty{grid-column:1/-1;color:#999;font-size:13px;padding:25px 0;}
.feedback-modal{position:fixed;inset:0;z-index:100500;background:#17203388;backdrop-filter:blur(5px);display:none;align-items:center;justify-content:center;padding:18px}
.feedback-modal.open{display:flex}
.feedback-card{width:min(480px,100%);background:#fff;color:#202638;border-radius:22px;padding:24px;box-shadow:0 24px 80px #101a3033}
.feedback-card h2{margin:0 0 7px;font-size:21px}.feedback-card p{color:#788197;font-size:13px;margin:0 0 17px}
.feedback-stars{display:flex;gap:7px;margin:10px 0 17px}.feedback-stars button{font-size:27px;padding:5px 8px;background:#f4f5fa;border:1px solid #e6e9f2;border-radius:10px}.feedback-stars button.selected{background:#fff4cc;border-color:#f1d36b}
.feedback-card textarea{width:100%;min-height:130px;resize:vertical;border:1px solid #dfe4ee;border-radius:12px;padding:12px;font:inherit;outline:none}.feedback-card textarea:focus{border-color:#6879f4;box-shadow:0 0 0 3px #6879f41a}.feedback-actions{display:flex;justify-content:flex-end;gap:8px;margin-top:14px}.feedback-actions button{padding:10px 14px}.feedback-success{display:none;margin-top:12px;padding:10px 12px;border-radius:10px;background:#eef9f1;color:#287a43;font-size:13px}.feedback-list{display:none;margin-top:16px;border-top:1px solid #e8ebf3;padding-top:13px;max-height:230px;overflow:auto}.feedback-list.open{display:block}.feedback-entry{background:#f6f7fb;border:1px solid #e7eaf2;border-radius:12px;padding:11px;margin:8px 0;font-size:13px}.feedback-entry time{display:block;color:#858da0;font-size:11px;margin-top:6px}.feedback-list-empty{color:#858da0;font-size:13px;padding:10px 0}
@media(max-width:700px){.feedback-card{padding:20px;border-radius:20px}.feedback-stars button{flex:1}}
/* Einheitliches meBOOK-Layout auf Handy, Tablet und PC */
.home-screen{position:fixed;inset:0;z-index:80;display:none;overflow:auto;background:#f7f7fa;padding:clamp(12px,2.5vw,34px)}
.home-inner{width:100%;max-width:1450px;min-height:calc(100dvh - 2*clamp(12px,2.5vw,34px));margin:auto;background:#fff;border-radius:28px;display:grid;grid-template-columns:104px minmax(0,1fr);box-shadow:0 12px 55px #20243b0c;overflow:hidden}
.library-rail{border-right:1px solid #f0f0f3;display:flex;align-items:center;flex-direction:column;gap:15px;padding:28px 14px}
.library-main{min-width:0;padding:30px clamp(18px,3vw,48px) 42px}
.library-grid{grid-template-columns:repeat(4,minmax(0,1fr))}
.book-cover,.new-book{height:clamp(150px,17vw,210px)}
@media(min-width:701px) and (max-width:1050px){.home-screen{padding:12px}.home-inner{grid-template-columns:82px minmax(0,1fr);min-height:calc(100dvh - 24px);border-radius:22px}.library-rail{padding:22px 9px;gap:12px}.rail-btn{width:52px;height:52px}.library-main{padding:24px 22px 32px}.library-grid{grid-template-columns:repeat(3,minmax(0,1fr));gap:26px 20px}.book-cover,.new-book{height:clamp(155px,22vw,195px)}}
@media(max-width:700px){.home-screen{padding:0;background:#fff}.home-inner{min-height:100dvh;border-radius:0;grid-template-columns:62px minmax(0,1fr);box-shadow:none}.library-rail{padding:18px 5px;gap:10px}.library-logo{font-size:24px;margin:8px 0 20px}.rail-btn{width:44px;height:48px;font-size:20px;border-radius:13px}.library-main{padding:18px 14px 30px}.library-top{margin-bottom:18px}.library-heading{margin-bottom:22px}.library-heading h1{font-size:20px}.library-grid{grid-template-columns:repeat(2,minmax(0,1fr));gap:25px 15px}.book-cover,.new-book{height:175px;max-width:138px}.library-card strong{font-size:12px}.library-lower{margin-top:30px}}
@media(min-width:1051px){.library-grid{grid-template-columns:repeat(4,minmax(0,1fr));}}


.paper.planner .writing:before{content:"WOCHENPLAN  |  MONTAG – SONNTAG";display:block;font-weight:800;color:#6877d8;border-bottom:2px solid #dfe4ff;margin-bottom:18px}
.paper.todo .writing:before{content:"☐  TO-DO-LISTE";display:block;font-weight:800;color:#6877d8;border-bottom:2px solid #dfe4ff;margin-bottom:18px}
.paper.school .writing:before{content:"STUNDENPLAN";display:block;font-weight:800;color:#6877d8;border-bottom:2px solid #dfe4ff;margin-bottom:18px}
body.dark-ui{--bg:#171c29;--ink:#edf0fa;--muted:#a3abc0;--line:#343c50;background:#171c29;color:#edf0fa}
body.dark-ui .main,body.dark-ui .workspace{background:#1b2232}
body.dark-ui .toolbar,body.dark-ui .sidebar,body.dark-ui .status{background:#242d40;color:#edf0fa;border-color:#39445c}
body.dark-ui .group{background:#2c354a;border-color:#3a455d!important}
body.dark-ui .group button,body.dark-ui .group select{color:#e4e9f8}
body.dark-ui .paper{background-color:#fdfdfd;color:#202638}
body.dark-ui .home-screen{background:#1b2232}
body.dark-ui .home-section h2{color:#edf0fa}
body.dark-ui .home-folder{background:#273148;border-color:#3b4660;color:#edf0fa}
body.dark-ui .home-folder strong{color:#edf0fa}
body.dark-ui .home-folder small{color:#b0bad0}
body.dark-ui .home-hint{color:#aab4ca}
@media(max-width:700px){.toolbar{max-height:160px;overflow:auto}}

.sticker-picker{position:fixed;z-index:99999;right:14px;top:90px;width:min(340px,calc(100vw - 28px));max-height:calc(100dvh - 165px);overflow-y:auto;overscroll-behavior:contain;background:#fff;color:#202638;border:1px solid #d8deea;border-radius:18px;padding:14px;box-shadow:0 20px 60px #101a35aa;display:none;isolation:isolate;pointer-events:auto}
.sticker-picker.open{display:block}
.sticker-picker h3{margin:0 0 10px;font-size:16px}
.sticker-grid{display:grid;grid-template-columns:repeat(5,1fr);gap:7px}
.sticker-choice{font-size:27px;padding:8px 3px;border:1px solid #e3e7ef;border-radius:11px;background:#f8faff;cursor:pointer}
.sticker-choice:active{transform:scale(.94)}
.sticker-choice img{width:42px;height:42px;object-fit:contain;display:block;margin:auto}
.sticker-custom-wrap{position:relative}.sticker-custom-wrap .sticker-choice{width:100%;height:62px}.sticker-custom-wrap .remove-custom{position:absolute;right:2px;top:2px;width:19px;height:19px;padding:0;border-radius:50%;font-size:12px;line-height:19px;background:#ffe8eb;color:#b4233b;border:0}
.sticker-picker .sticker-upload{margin-top:11px;width:100%;padding:10px;border:0;border-radius:10px;background:#e9efff;color:#253b70;font-weight:700}
.sticker-hint{font-size:12px;opacity:.7;margin:9px 0 0}

/* Funktionale Bibliotheksnavigation */
.toolbar #shapeType{max-width:125px;padding:7px 8px;border:1px solid #e8ebf3;border-radius:9px;background:#fff;color:#4d5870;font-size:12px}.library-card{position:relative}.card-open{display:block;width:100%;padding:0;border:0;background:transparent;color:inherit;text-align:center}.favorite-toggle{position:absolute;right:5px;top:5px;width:32px;height:32px;padding:0;border-radius:50%;background:#fff;color:#5a45e8;font-size:20px;box-shadow:0 2px 9px #20243b18;z-index:2}.library-card.chosen .book-cover{outline:3px solid #5b48ee;outline-offset:3px}.library-grid.list-mode{grid-template-columns:1fr;gap:10px}.list-card{display:flex;align-items:center;text-align:left;gap:15px;padding:10px;border:1px solid #eceef3;border-radius:13px}.list-card .card-open{display:flex;align-items:center;text-align:left;gap:14px}.list-card .book-cover{width:58px;height:70px;min-width:58px;margin:0}.list-card .cover-art{font-size:20px}.list-card .cover-title{display:none}.list-card strong,.list-card small{text-align:left}.stats-panel{grid-column:1/-1;display:grid;grid-template-columns:repeat(3,minmax(0,1fr));gap:14px}.stats-panel div{background:#fff;border:1px solid #eceef3;border-radius:18px;padding:24px 12px;text-align:center}.stats-panel strong{display:block;font-size:32px;color:#5236ed}.stats-panel span{display:block;color:#777e8d;font-size:13px;margin-top:5px}.library-icon.active{background:#eeeaff;color:#5236ed}

/* Wochenplaner nach der neuen Vorlage: zwei Spalten und vier große Tagesfelder */
.paper.planner{width:min(100%,900px);min-height:1120px;flex-shrink:0;background:#fff;overflow:visible;border-radius:2px}
.paper.planner:before{display:none}
.paper.planner .writing{min-height:1120px;padding:24px 24px 28px;white-space:normal;overflow-wrap:normal;line-height:1.35}
.paper.planner .writing:before{content:"Wochenplaner";display:block;font-size:clamp(27px,3.2vw,38px);font-weight:800;letter-spacing:-.035em;color:#171717;border:0;margin:0 0 22px;line-height:1.1}
.week-board{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));grid-template-rows:repeat(4,minmax(245px,1fr));border-top:2px solid #222;border-left:2px solid #222;min-height:1000px;width:100%;}
.week-day-column{min-width:0;display:grid;grid-template-rows:40px minmax(205px,1fr);border-right:2px solid #222;border-bottom:2px solid #222;}
.week-day-title{display:flex;align-items:center;justify-content:center;text-align:center;border-bottom:2px solid #222;font-size:clamp(16px,2vw,23px);font-weight:750;padding:4px;color:#111;background:#eee;}
.week-day-column:nth-child(1) .week-day-title{background:#ff858b}.week-day-column:nth-child(2) .week-day-title{background:#9bcdf5}.week-day-column:nth-child(3) .week-day-title{background:#ffd09e}.week-day-column:nth-child(4) .week-day-title{background:#c9c8f5}.week-day-column:nth-child(5) .week-day-title{background:#ffff91}.week-day-column:nth-child(6) .week-day-title{background:#c28cf0}.week-day-column:nth-child(7) .week-day-title{background:#baf5bd}.week-day-column:nth-child(8) .week-day-title{background:#dedede;font-weight:500}
.week-day-content{padding:12px 10px;outline:none;min-width:0;overflow-wrap:anywhere;font-size:16px;line-height:1.55;background:#fff;}
.week-day-content:focus{background:#fbfcff;box-shadow:inset 0 0 0 2px #dfe4ff}
@media(max-width:700px){.paper.planner{width:100%;min-height:900px}.paper.planner .writing{min-height:900px;padding:18px 12px 20px}.paper.planner .writing:before{margin-bottom:16px}.week-board{grid-template-rows:repeat(4,minmax(205px,1fr));min-height:840px}.week-day-column{grid-template-rows:34px minmax(170px,1fr)}.week-day-title{font-size:15px}.week-day-content{font-size:14px;padding:8px 6px}}


/* Stundenplan im Stil der Vorlage */
.paper.school{width:min(100%,900px);min-height:900px;background:#fff;border-radius:3px;overflow:visible}
.paper.school:before{display:none}
.paper.school .writing{min-height:900px;padding:26px 24px 32px;white-space:normal;line-height:1.35;overflow-wrap:normal}
.paper.school .writing:before{content:"🎨  STUNDENPLAN  🌍";display:block;text-align:center;font-size:clamp(25px,3.2vw,38px);font-weight:850;letter-spacing:.015em;color:#171717;margin:0 0 24px;border:0;line-height:1.2}
.school-table{width:100%;border-collapse:separate;border-spacing:3px;table-layout:fixed;color:#202638;font-size:clamp(12px,1.5vw,16px)}
.school-table th,.school-table td{border:0;text-align:center;vertical-align:middle;padding:8px 5px}
.school-table thead th{height:48px;background:#aeb2c1;font-weight:700}
.school-table thead th:first-child{width:7%}.school-table thead th:nth-child(2){width:15%}
.school-table tbody th{background:#aeb2c1;font-weight:700;width:7%}
.school-table td{height:74px;background:#dedede;outline:0;overflow-wrap:anywhere}
.school-table td:focus{background:#f4f6ff;box-shadow:inset 0 0 0 2px #7888f5}
@media(max-width:700px){.paper.school{min-width:620px;width:620px;min-height:780px}.paper.school .writing{min-height:780px;padding:18px 12px}.school-table{font-size:13px}.school-table thead th{height:42px}.school-table td{height:62px}}

/* Monatskalender: beschreibbare Monatsübersicht */
.paper.month{width:min(100%,1040px);min-height:1000px;background:#fff;border-radius:4px;overflow:visible}
.paper.month:before{display:none}
.paper.month .writing{min-height:1000px;padding:26px 26px 34px;white-space:normal;line-height:1.35;overflow-wrap:normal}
.paper.month .writing:before{content:none}
.month-heading{display:flex;align-items:center;justify-content:space-between;gap:12px;margin:0 0 18px;font-size:clamp(25px,3vw,36px);font-weight:800;color:#20283b}
.month-heading small{font-size:13px;font-weight:600;color:#8790a3}
.month-calendar{display:grid;grid-template-columns:repeat(7,minmax(0,1fr));border-top:1px solid #d9deea;border-left:1px solid #d9deea}
.month-weekday{padding:10px 4px;text-align:center;background:#eef0f7;border-right:1px solid #d9deea;border-bottom:1px solid #d9deea;font-weight:750;font-size:clamp(11px,1.3vw,15px)}
.month-cell{min-width:0;min-height:125px;padding:7px;border-right:1px solid #d9deea;border-bottom:1px solid #d9deea;background:#fff;display:flex;flex-direction:column;gap:5px}
.month-cell.outside{background:#f8f9fc;color:#b5bbca}
.month-date{font-size:12px;font-weight:800;color:#65718a}
.month-entry{min-height:88px;outline:0;white-space:pre-wrap;overflow-wrap:anywhere;font-size:13px;line-height:1.4}
.month-entry:focus{background:#fbfcff;box-shadow:inset 0 0 0 1px #dce2ff;border-radius:4px}
.month-notes{margin-top:16px;border:1px solid #d9deea;min-height:100px;padding:10px}
.month-notes strong{display:block;margin-bottom:8px;color:#586cf5}
.month-notes div{min-height:65px;outline:0}
@media(max-width:700px){.paper.month{width:850px;min-height:900px}.paper.month .writing{min-height:900px;padding:16px}.month-cell{min-height:105px;padding:5px}.month-entry{min-height:72px;font-size:12px}.month-weekday{font-size:12px;padding:8px 2px}}

/* FIX: Dialoge müssen über der Bibliothek und allen Werkzeugfenstern liegen */
.modal-back{z-index:100001;position:fixed;inset:0;display:none;align-items:center;justify-content:center;overflow-y:auto;padding:18px}
.modal-back[style*="display: flex"]{display:flex!important}
.modal{position:relative;z-index:100002;max-height:calc(100dvh - 36px);overflow-y:auto;width:min(430px,100%)}
.layout-choice{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:9px;margin:12px 0 18px}
.layout-choice button{min-width:0;white-space:normal;line-height:1.3}
@media(max-width:700px){.modal-back{align-items:flex-end;padding:10px}.modal{width:100%;max-height:88dvh;border-radius:20px}.layout-choice button{min-height:48px;font-size:13px}}

/* Mobile: Werkzeugleiste wie in der Referenz unten am Bildschirm */
@media(max-width:700px){
  body{background:#000;height:100dvh}
  .app{height:100dvh;grid-template-columns:1fr;grid-template-rows:56px minmax(0,1fr)}
  .top{grid-column:1;grid-row:1;background:#050505;box-shadow:none;padding:0 16px}
  .sidebar{display:none}
  .main{grid-row:2;min-height:0;overflow:hidden;background:#000;padding-bottom:82px}
  .toolbar{
    position:fixed;z-index:20;left:0;right:0;bottom:0;height:82px;
    display:flex;flex-wrap:nowrap;align-items:center;gap:12px;
    overflow-x:auto;overflow-y:hidden;scrollbar-width:none;
    padding:9px 14px calc(9px + env(safe-area-inset-bottom));
    background:#29292b;border-top:1px solid #444;border-bottom:0;
    box-shadow:0 -5px 20px #0007;
  }
  .toolbar::-webkit-scrollbar{display:none}
  .toolbar .group{display:flex;flex:0 0 auto;gap:12px;padding:0 10px 0 0;margin:0;border:0}
  .toolbar button{
    flex:0 0 54px;width:54px;height:54px;min-width:54px;padding:0;
    display:flex;align-items:center;justify-content:center;
    border:0;border-radius:50%;background:transparent;color:#f2f2f2;
    font-size:0;box-shadow:none;outline:0;
  }
  .toolbar button.active{background:#55565a;color:#fff;outline:0}
  .toolbar button#textTool:before{content:'▦';font-size:27px;font-weight:400}
  .toolbar button#penTool:before{content:'✎';font-size:31px;transform:rotate(-8deg)}
  .toolbar button#markerTool:before{content:'🖍';font-size:27px}
  .toolbar button#eraserTool:before{content:'▱';font-size:31px;transform:rotate(-42deg)}
  .toolbar button#shapeTool:before{content:'▧';font-size:28px}
  .toolbar button#stickerTool:before{content:'✦';font-size:32px}
  .toolbar button#imageTool:before{content:'▧';font-size:27px}
  .toolbar button#undo:before{content:'↶';font-size:32px}
  .toolbar button#clearDraw:before{content:'⌫';font-size:27px}
  .toolbar button#renamePage,.toolbar button#duplicatePage,.toolbar button#movePage,.toolbar button#deletePage,.toolbar button#darkToggle{font-size:12px;width:auto;min-width:72px;border-radius:14px;background:#3b3b3e}
  .toolbar label,.toolbar input[type=range],.toolbar #sizeVal{display:none}
  .toolbar input[type=color]{width:38px;min-width:38px;height:38px;flex:0 0 38px}
  .toolbar select{flex:0 0 auto;max-width:110px;background:#3b3b3e;color:#fff;border-color:#555}
  .workspace{padding:0;overflow:auto;justify-content:center;background:#000}
  .paper{width:100%;min-height:calc(100dvh - 138px);border-radius:0;box-shadow:none}
  .writing{min-height:calc(100dvh - 138px);padding:28px 20px 70px 48px}
  .status{position:fixed;right:8px;bottom:84px;z-index:5;background:transparent;border:0;color:#777;padding:3px 8px;font-size:10px}
}

</style>
</head>
<body>
<div class="app">
<header class="top">
  <div class="brand"><span class="brand-mark">📓</span> Mein Notizbuch</div>
  <div class="top-actions"><button id="homeButton">⌂ Start</button><button id="newFolderTop">＋ Ordner</button><button id="newPageTop">＋ Papier</button></div>
</header>
<aside class="sidebar">
  <div class="side-head"><strong>MEINE ORDNER & PAPIERE</strong><button class="mini" id="newFolder">＋</button></div>
  <div id="tree" class="tree"></div>
</aside>
<main class="main">
  <div class="toolbar">
    <div class="group"><button id="textTool" class="active" title="Schreiben">✍️ Text</button><button id="penTool" title="Malen">🖊️ Stift</button><button id="eraserTool" title="Radiergummi">⌫ Radierer</button><button id="markerTool" title="Textmarker">🖍️ Marker</button><button id="shapeTool" title="Formen">▱ Form</button><select id="shapeType" title="Form auswählen" aria-label="Form auswählen"><option value="rect">Rechteck</option><option value="circle">Kreis</option><option value="line">Linie</option><option value="arrow">Pfeil</option></select><button id="stickerTool" title="Sticker">⭐ Sticker</button><button id="imageTool" title="Bild einfügen">🖼️ Bild</button></div>
    <div class="group"><label for="color">Farbe</label><input id="color" type="color" value="#202638"><label for="size">Größe</label><input id="size" type="range" min="1" max="40" value="4"><span id="sizeVal">4</span></div>
    <div class="group"><label for="paperType">Papier</label><select id="paperType"><option value="ruled">Liniert</option><option value="grid">Kariert</option><option value="dotted">Punkte</option><option value="blank">Blanko</option></select></div>
    <div class="group"><button id="undo">↶</button><button id="clearDraw">Zeichnung löschen</button></div>
    <div class="group"><button id="renamePage">Umbenennen</button><button id="duplicatePage">Kopieren</button><button id="movePage">↓ Verschieben</button><button id="deletePage">Löschen</button></div><div class="group"><button id="darkToggle">🌙 Dark</button></div><input id="imageUpload" type="file" accept="image/*" hidden>
  <input id="stickerImageUpload" type="file" accept="image/*" hidden>
  </div>
  <section class="workspace"><div class="paper ruled" id="paper"><div class="writing" id="writing" contenteditable="true" spellcheck="true"></div><canvas id="draw"></canvas></div></section>
  <footer class="status"><span id="currentLabel">Neues Papier</span><span id="saveStatus">Automatisch gespeichert</span></footer>
</main>
</div>

<div class="sticker-picker" id="stickerPicker" aria-label="Sticker auswählen">
  <h3>⭐ Sticker auswählen</h3>
  <div class="sticker-grid" id="stickerGrid"></div>
  <button class="sticker-upload" id="stickerUploadButton">＋ Eigenes Bild als Sticker hinzufügen</button>
  <p class="sticker-hint">Sticker auswählen und anschließend auf dein Papier tippen oder klicken.</p>
</div>

<section class="home-screen" id="homeScreen">
 <div class="home-inner">
  <nav class="library-rail" aria-label="Bibliotheksnavigation">
   <div class="library-logo">m</div>
   <button class="rail-btn" title="Vorlagen – fertige Papierlayouts" id="navTemplates">♔</button>
   <button class="rail-btn active" title="Zuletzt verwendet" id="navRecent">▢</button>
   <button class="rail-btn" title="Favoriten" id="navFavorites">☆</button>
   <button class="rail-btn" title="Notizbücher" id="homeNotebooks">▤</button>
   <button class="rail-btn" title="Statistik – Anzahl deiner Papiere und Ordner" id="navStats">▥</button>
   <div style="flex:1"></div><button class="rail-btn" title="Feedback geben" id="openFeedback">♡</button><button class="rail-btn" title="Ordner erstellen" id="homeNewFolder">＋</button>
  </nav>
  <div class="library-main">
   <div class="library-top"><button class="library-icon" title="Suchen" id="librarySearch">⌕</button><button class="library-icon" title="Mehrere Papiere auswählen" id="librarySelect">☑</button><button class="library-icon" title="Kachel- oder Listenansicht wechseln" id="libraryView">☷</button></div>
   <div class="library-heading"><h1 id="libraryHeading">Zuletzt verwendet</h1><select id="librarySort"><option>Neueste</option><option>Älteste</option><option>Name</option></select></div>
   <div class="library-grid" id="libraryGrid"></div>
   <div class="library-lower" id="libraryLower"><h2>Meine Ordner</h2><div class="folder-chips" id="homeFolders"></div></div>
   <button id="homeOpen" hidden>Notizbuch öffnen</button><button id="homeNewPaper" hidden>Neues Papier</button>
  </div>
 </div>
</section>
<div class="feedback-modal" id="feedbackModal" role="dialog" aria-modal="true" aria-labelledby="feedbackTitle">
 <div class="feedback-card">
  <h2 id="feedbackTitle">💬 Feedback geben</h2>
  <p>Was gefällt dir am Notizbuch? Was können wir verbessern?</p>
  <label style="font-size:13px;font-weight:700">Wie gefällt dir das Notizbuch?</label>
  <div class="feedback-stars" id="feedbackStars" aria-label="Bewertung">
   <button type="button" data-rating="1" aria-label="1 Stern">☆</button><button type="button" data-rating="2" aria-label="2 Sterne">☆</button><button type="button" data-rating="3" aria-label="3 Sterne">☆</button><button type="button" data-rating="4" aria-label="4 Sterne">☆</button><button type="button" data-rating="5" aria-label="5 Sterne">☆</button>
  </div>
  <label for="feedbackText" style="font-size:13px;font-weight:700;display:block;margin-bottom:8px">Deine Nachricht</label>
  <textarea id="feedbackText" maxlength="2000" placeholder="Schreibe hier deine Idee, deinen Wunsch oder einen Fehler …"></textarea>
  <div class="feedback-success" id="feedbackSuccess">Danke! Dein Feedback wurde auf diesem Gerät gespeichert.</div>
  <button type="button" id="toggleFeedbackList" style="margin-top:12px;width:100%">📋 Meine gespeicherten Feedbacks anzeigen</button>
  <div class="feedback-list" id="feedbackList"></div>
  <div class="feedback-actions"><button type="button" id="closeFeedback">Schließen</button><button type="button" id="copyFeedback">Feedback kopieren</button><button type="button" class="primary" id="saveFeedback">Speichern</button></div>
 </div>
</div>
<div class="modal-back" id="modalBack"><div class="modal"><h3 id="modalTitle">Neuer Ordner</h3><input id="modalInput" maxlength="50" placeholder="Name eingeben"><div id="layoutChooser" style="display:none"><label>Wähle dein Papierlayout</label><div class="layout-choice"><button type="button" data-layout="ruled">📃 Liniert</button><button type="button" data-layout="grid">▦ Kariert</button><button type="button" data-layout="dotted">⠿ Gepunktet</button><button type="button" data-layout="blank">⬜ Leer / Blanko</button><button type="button" data-layout="planner">📅 Wochenplan</button><button type="button" data-layout="todo">☑️ To-do-Liste</button><button type="button" data-layout="school">🎓 Stundenplan</button><button type="button" data-layout="month">🗓️ Monatskalender</button></div></div><div class="modal-actions"><button id="cancelModal">Abbrechen</button><button class="primary" id="confirmModal">Erstellen</button></div></div></div>
<script>
(()=>{
const $=id=>document.getElementById(id),STORE='mein-notizbuch-v1';
let data=JSON.parse(localStorage.getItem(STORE)||'null');
if(!data)data={folders:[{id:'f1',name:'Mein Ordner',pages:[{id:'p1',name:'Meine erste Seite',html:'',type:'ruled',draw:''}]}],activeFolder:'f1',activePage:'p1'};
let mode='text',drawing=false,last=null,shapeStart=null,shapeBase=null,undoStack=[],modalAction=null,chosenLayout='ruled',holdTimer=null,longPressed=false;
let libraryView='recent',listMode=false,selectMode=false,selectedPages=new Set();
const paper=$('paper'),canvas=$('draw'),ctx=canvas.getContext('2d'),writing=$('writing');
function save(){localStorage.setItem(STORE,JSON.stringify(data));$('saveStatus').textContent='Gespeichert ✓'}
function folder(){return data.folders.find(f=>f.id===data.activeFolder)||data.folders[0]}
function page(){return folder()?.pages.find(p=>p.id===data.activePage)||folder()?.pages[0]}
function fitCanvas(){const r=paper.getBoundingClientRect(),dpr=window.devicePixelRatio||1;const old=page()?.draw;canvas.width=Math.round(r.width*dpr);canvas.height=Math.round(paper.scrollHeight*dpr);canvas.style.width=r.width+'px';canvas.style.height=paper.scrollHeight+'px';ctx.setTransform(dpr,0,0,dpr,0,0);if(old){const img=new Image();img.onload=()=>ctx.drawImage(img,0,0,r.width,paper.scrollHeight);img.src=old}}
function renderTree(){
 const root=$('tree');root.innerHTML='';
 data.folders.forEach(f=>{
  const wrap=document.createElement('div');wrap.style.minWidth='0';
  const row=document.createElement('div');row.className='folder-row'+(f.id===data.activeFolder?' selected':'');
  row.innerHTML='<span>📁</span><span class="name"></span><button class="mini" title="Papier hinzufügen">＋</button>';
  row.querySelector('.name').textContent=f.name;
  row.onclick=()=>{if(longPressed){longPressed=false;return}data.activeFolder=f.id;data.activePage=f.pages[0]?.id||null;renderAll()};
  row.querySelector('button').onclick=e=>{e.stopPropagation();data.activeFolder=f.id;createPage()};
  const beginHold=()=>{longPressed=false;holdTimer=setTimeout(()=>{longPressed=true;if(confirm('Ordner „'+f.name+'“ und alle enthaltenen Papiere wirklich löschen?')){data.folders=data.folders.filter(x=>x.id!==f.id);if(!data.folders.length)data.folders.push({id:'f'+Date.now(),name:'Mein Ordner',pages:[]});data.activeFolder=data.folders[0].id;data.activePage=data.folders[0].pages[0]?.id||null;renderAll()}},650)};
  const cancelHold=()=>clearTimeout(holdTimer);
  row.addEventListener('pointerdown',beginHold);['pointerup','pointerleave','pointercancel'].forEach(ev=>row.addEventListener(ev,cancelHold));
  row.addEventListener('contextmenu',e=>{e.preventDefault();if(confirm('Ordner „'+f.name+'“ und alle enthaltenen Papiere löschen?')){data.folders=data.folders.filter(x=>x.id!==f.id);if(!data.folders.length)data.folders.push({id:'f'+Date.now(),name:'Mein Ordner',pages:[]});data.activeFolder=data.folders[0].id;data.activePage=data.folders[0].pages[0]?.id||null;renderAll()}});
  wrap.append(row);
  if(f.id===data.activeFolder){const pages=document.createElement('div');pages.className='pages';f.pages.forEach(p=>{const pr=document.createElement('div');pr.className='page-row'+(p.id===data.activePage?' selected':'');pr.innerHTML='<span>📄</span><span class="name"></span>';pr.querySelector('.name').textContent=p.name;pr.onclick=()=>{data.activePage=p.id;renderAll()};pages.append(pr)});if(!f.pages.length){const e=document.createElement('div');e.className='empty';e.textContent='Noch kein Papier';pages.append(e)}wrap.append(pages)}
  root.append(wrap)
 });
 if(!data.folders.length)root.innerHTML='<div class="empty">Erstelle deinen ersten Ordner.</div>';
}
function renderHome(){
 const grid=$('libraryGrid'),foldersBox=$('homeFolders');grid.innerHTML='';foldersBox.innerHTML='';
 const all=[];data.folders.forEach(f=>f.pages.forEach(p=>all.push({f,p})));
 all.sort((a,b)=>(b.p.updated||b.p.created||0)-(a.p.updated||a.p.created||0));
 const headings={recent:'Zuletzt verwendet',templates:'Vorlagen',favorites:'Favoriten',notebooks:'Meine Notizbücher',stats:'Deine Übersicht'};
 $('libraryHeading').textContent=headings[libraryView]||headings.recent;
 document.querySelectorAll('.rail-btn[id^="nav"]').forEach(b=>b.classList.remove('active'));
 const activeId={recent:'navRecent',templates:'navTemplates',favorites:'navFavorites',notebooks:'homeNotebooks',stats:'navStats'}[libraryView];if(activeId)$(activeId).classList.add('active');
 $('librarySort').style.display=['templates','stats'].includes(libraryView)?'none':'';
 if(libraryView==='templates'){
  const templates=[['Liniert','ruled','📃','Für normale Notizen'],['Kariert','grid','▦','Für Mathe und Zeichnungen'],['Gepunktet','dotted','⠿','Für Bullet Journals'],['Blanko','blank','⬜','Ganz ohne Linien'],['Wochenplan','planner','📅','Deine Woche planen'],['To-do-Liste','todo','☑️','Aufgaben abhaken'],['Stundenplan','school','🎓','Schule organisieren'],['Monatskalender','month','🗓️','Termine und Geburtstage planen']];
  templates.forEach(([name,type,icon,desc])=>{const card=document.createElement('button');card.className='library-card';card.innerHTML='<div class="book-cover cover-'+type+'"><span class="cover-art">'+icon+'</span><span class="cover-title">'+name+'</span></div><strong>'+name+'</strong><small>'+desc+'</small>';card.onclick=()=>{if(!folder())createFolder('Mein Ordner');createPage(name,type)};grid.append(card)});
  $('libraryLower').style.display='none';return;
 }
 $('libraryLower').style.display=libraryView==='stats'?'none':'';
 if(libraryView==='stats'){
  const total=all.length,favs=all.filter(x=>x.p.favorite).length,folders=data.folders.length;
  const stats=document.createElement('div');stats.className='stats-panel';stats.innerHTML='<div><strong>'+total+'</strong><span>Papiere</span></div><div><strong>'+folders+'</strong><span>Ordner</span></div><div><strong>'+favs+'</strong><span>Favoriten</span></div>';
  grid.append(stats);return;
 }
 let shown=libraryView==='favorites'?all.filter(x=>x.p.favorite):libraryView==='notebooks'?[]:all;
 const sort=$('librarySort').value;if(sort==='Älteste')shown=[...shown].reverse();if(sort==='Name')shown.sort((a,b)=>a.p.name.localeCompare(b.p.name,'de'));
 if(libraryView==='recent'){
  const add=document.createElement('button');add.className='library-card new-card';add.innerHTML='<div class="new-book">＋</div><strong>Neues Papier</strong><small>Erstellen</small>';add.onclick=()=>newPaperDialog();grid.append(add);
 }
 if(libraryView==='notebooks'){
  data.folders.forEach(f=>{const card=document.createElement('button');card.className='library-card';card.innerHTML='<div class="book-cover"><span class="cover-art">📚</span><span class="cover-title"></span></div><strong></strong><small></small>';card.querySelector('.cover-title').textContent=f.name;card.querySelector('strong').textContent=f.name;card.querySelector('small').textContent=f.pages.length+' Papiere';card.onclick=()=>{data.activeFolder=f.id;data.activePage=f.pages[0]?.id||null;renderAll();showHome(false)};grid.append(card)});
 }else shown.forEach(({f,p})=>{
  const card=document.createElement('div');card.className='library-card'+(listMode?' list-card':'');
  const open=document.createElement('button');open.className='card-open';open.type='button';const cover=document.createElement('div');cover.className='book-cover cover-'+(p.type||'ruled');const art=document.createElement('span');art.className='cover-art';art.textContent=({planner:'📅',todo:'☑',school:'✎',month:'🗓️',grid:'▦',dotted:'✿',blank:'✧',ruled:'✎'})[p.type||'ruled'];const title=document.createElement('span');title.className='cover-title';title.textContent=p.name;cover.append(art,title);const name=document.createElement('strong');name.textContent=p.name;const meta=document.createElement('small');meta.textContent=f.name+' · '+new Date(p.updated||p.created||Date.now()).toLocaleDateString('de-DE');open.append(cover,name,meta);open.onclick=()=>{if(selectMode){if(selectedPages.has(p.id))selectedPages.delete(p.id);else selectedPages.add(p.id);card.classList.toggle('chosen',selectedPages.has(p.id));return}data.activeFolder=f.id;data.activePage=p.id;renderAll();showHome(false)};
  const star=document.createElement('button');star.className='favorite-toggle';star.type='button';star.textContent=p.favorite?'★':'☆';star.title=p.favorite?'Aus Favoriten entfernen':'Zu Favoriten hinzufügen';star.onclick=()=>{p.favorite=!p.favorite;save();renderHome()};card.append(open,star);if(selectedPages.has(p.id))card.classList.add('chosen');grid.append(card);
 });
 if(libraryView==='favorites'&&!shown.length){const empty=document.createElement('div');empty.className='library-empty';empty.textContent='Noch keine Favoriten. Tippe bei einem Papier auf ☆, um es hier zu sammeln.';grid.append(empty)}
 if(libraryView==='notebooks'&&!data.folders.length){grid.textContent='Noch keine Notizbücher vorhanden.'}
 data.folders.forEach(f=>{const chip=document.createElement('button');chip.className='folder-chip';chip.textContent='📁 '+f.name+' · '+f.pages.length;chip.onclick=()=>{data.activeFolder=f.id;data.activePage=f.pages[0]?.id||null;renderAll();showHome(false)};foldersBox.append(chip)});
}
function setLibraryView(view){libraryView=view;selectMode=false;selectedPages.clear();$('librarySelect').classList.remove('active');renderHome()}

function renderPage(){const p=page();undoStack=[];if(p?.type==='school'&&!(p.html||'').includes('school-table'))p.html=makeSchoolTable();if(p?.type==='month'&&!(p.html||'').includes('month-calendar'))p.html=makeMonthCalendar();if(p?.type==='planner'&&p.html&&(/MONDAY|TUESDAY|WEDNESDAY|THURSDAY|FRIDAY|SATURDAY|SUNDAY/.test(p.html)||((p.html.match(/week-day-column/g)||[]).length===7))){const days=[['Montag','Freitag'],['Dienstag','Samstag'],['Mittwoch','Sonntag'],['Donnerstag','Notizen']].flat();p.html='<div class="week-board">'+days.map((day,i)=>'<section class="week-day-column"><div class="week-day-title">'+day+'</div><div class="week-day-content" contenteditable="true" data-day="'+day+'"><br></div></section>').join('')+'</div>';}writing.innerHTML=p?.html||'';writing.contentEditable=!!p;paper.className='paper '+(p?.type||'ruled');$('paperType').value=p?.type||'ruled';$('currentLabel').textContent=p?folder().name+' / '+p.name:'Kein Papier ausgewählt';ctx.clearRect(0,0,canvas.width,canvas.height);requestAnimationFrame(fitCanvas)}
function renderAll(){if(!data.folders.some(f=>f.id===data.activeFolder))data.activeFolder=data.folders[0]?.id;if(folder()&&!folder().pages.some(p=>p.id===data.activePage))data.activePage=folder().pages[0]?.id||null;renderTree();renderPage();renderHome();save()}
function showHome(show){$('homeScreen').style.display=show?'block':'none';if(show)renderHome()}
function openModal(title,placeholder,action,withLayout=false){$('modalTitle').textContent=title;$('modalInput').value='';$('modalInput').placeholder=placeholder;$('layoutChooser').style.display=withLayout?'block':'none';chosenLayout='ruled';document.querySelectorAll('[data-layout]').forEach(b=>b.classList.toggle('chosen',b.dataset.layout===chosenLayout));$('modalBack').style.display='flex';modalAction=action;$('modalInput').focus()}
function closeModal(){$('modalBack').style.display='none';modalAction=null}
function createFolder(name){const f={id:'f'+Date.now(),name:name||'Neuer Ordner',pages:[]};data.folders.push(f);data.activeFolder=f.id;data.activePage=null;renderAll();showHome(false)}
function makeMonthCalendar(date=new Date()){
 const year=date.getFullYear(),month=date.getMonth();
 const monthName=date.toLocaleDateString('de-DE',{month:'long',year:'numeric'});
 const first=new Date(year,month,1),offset=(first.getDay()+6)%7,daysInMonth=new Date(year,month+1,0).getDate();
 const names=['Montag','Dienstag','Mittwoch','Donnerstag','Freitag','Samstag','Sonntag'];
 let html='<div class="month-heading">Monatskalender <small>'+monthName+'</small></div><div class="month-calendar">';
 html+=names.map(n=>'<div class="month-weekday">'+n+'</div>').join('');
 for(let i=0;i<42;i++){
  const day=i-offset+1,inside=day>=1&&day<=daysInMonth;
  const label=inside?day:(day<1?new Date(year,month,day).getDate():new Date(year,month,day).getDate());
  html+='<section class="month-cell'+(inside?'':' outside')+'"><span class="month-date">'+label+'</span><div class="month-entry" contenteditable="true" data-month-day="'+(inside?day:'')+'"><br></div></section>';
 }
 html+='</div><div class="month-notes"><strong>Notizen und wichtige Termine</strong><div contenteditable="true"><br></div></div>';
 return html;
}
function makeSchoolTable(){const days=['Montag','Dienstag','Mittwoch','Donnerstag','Freitag'];return '<table class=\"school-table\"><thead><tr><th></th><th>Zeit</th>'+days.map(d=>'<th>'+d+'</th>').join('')+'</tr></thead><tbody>'+Array.from({length:6},(_,i)=>'<tr><th>'+(i+1)+'</th><td contenteditable=\"true\" data-school-cell=\"time-'+i+'\"></td>'+days.map((d,j)=>'<td contenteditable=\"true\" data-school-cell=\"'+i+'-'+j+'\"></td>').join('')+'</tr>').join('')+'</tbody></table>'}
function createPage(name='Neues Papier',layout=chosenLayout){if(!folder())createFolder('Mein Ordner');let starter='';if(layout==='todo')starter='☐ Aufgabe 1\\n☐ Aufgabe 2\\n☐ Aufgabe 3\\n';if(layout==='planner'){const days=[['Montag','Freitag'],['Dienstag','Samstag'],['Mittwoch','Sonntag'],['Donnerstag','Notizen']].flat();starter='<div class="week-board">'+days.map((day,i)=>'<section class="week-day-column"><div class="week-day-title">'+day+'</div><div class="week-day-content" contenteditable="true" data-day="'+day+'"><br></div></section>').join('')+'</div>'; }if(layout==='school')starter=makeSchoolTable();if(layout==='month')starter=makeMonthCalendar();const p={id:'p'+Date.now(),name,html:(layout==='planner'||layout==='school')?starter:starter.replace(/\\n/g,'<br>'),type:layout,draw:''};folder().pages.push(p);data.activePage=p.id;renderAll();showHome(false)}
function newPaperDialog(){if(!folder())createFolder('Mein Ordner');openModal('Neues Papier erstellen','Name des Papiers',name=>createPage(name||'Neues Papier',chosenLayout),true)}
$('newFolder').onclick=$('newFolderTop').onclick=$('homeNewFolder').onclick=()=>openModal('Neuen Ordner erstellen','z. B. Schule, Ideen …',name=>createFolder(name));
$('newPageTop').onclick=$('homeNewPaper').onclick=newPaperDialog;
$('homeButton').onclick=()=>{setLibraryView('recent');showHome(true)};$('homeOpen').onclick=()=>showHome(false);$('homeNotebooks').onclick=()=>setLibraryView('notebooks');$('navRecent').onclick=()=>setLibraryView('recent');$('navTemplates').onclick=()=>setLibraryView('templates');$('navFavorites').onclick=()=>setLibraryView('favorites');$('navStats').onclick=()=>setLibraryView('stats');$('librarySort').onchange=renderHome;$('librarySelect').onclick=()=>{selectMode=!selectMode;$('librarySelect').classList.toggle('active',selectMode);if(!selectMode&&selectedPages.size){if(confirm(selectedPages.size+' ausgewählte Papiere löschen?')){data.folders.forEach(f=>f.pages=f.pages.filter(p=>!selectedPages.has(p.id)));selectedPages.clear();renderAll()}else selectedPages.clear()}renderHome()};$('libraryView').onclick=()=>{listMode=!listMode;$('libraryView').classList.toggle('active',listMode);$('libraryGrid').classList.toggle('list-mode',listMode)};$('librarySearch').onclick=()=>{const q=prompt('Papier suchen:');if(q){const hit=[...document.querySelectorAll('.library-card')].find(c=>c.textContent.toLowerCase().includes(q.toLowerCase()));if(hit)hit.click();else alert('Kein passendes Papier gefunden.')}};
$('confirmModal').onclick=()=>{const v=$('modalInput').value.trim();if(modalAction)modalAction(v);closeModal()};
$('cancelModal').onclick=closeModal;$('modalBack').onclick=e=>{if(e.target===$('modalBack'))closeModal()};
$('modalInput').addEventListener('keydown',e=>{if(e.key==='Enter')$('confirmModal').click()});
document.querySelectorAll('[data-layout]').forEach(b=>b.onclick=()=>{chosenLayout=b.dataset.layout;document.querySelectorAll('[data-layout]').forEach(x=>x.classList.toggle('chosen',x===b))});
writing.addEventListener('input',()=>{if(page()){page().html=writing.innerHTML;page().updated=Date.now();save()}});
$('paperType').onchange=e=>{if(page()){page().type=e.target.value;paper.className='paper '+page().type;save()}};
$('renamePage').onclick=()=>{if(page())openModal('Papier umbenennen','Neuer Name',n=>{if(n){page().name=n;renderAll()}})};
$('deletePage').onclick=()=>{if(!page())return;folder().pages=folder().pages.filter(p=>p.id!==data.activePage);data.activePage=folder().pages[0]?.id||null;renderAll()};
$('size').oninput=e=>$('sizeVal').textContent=e.target.value;
function setMode(m){mode=m;const ids={text:'textTool',pen:'penTool',eraser:'eraserTool',marker:'markerTool',shape:'shapeTool',sticker:'stickerTool'};Object.values(ids).forEach(id=>$(id).classList.remove('active'));$(ids[m]||'penTool').classList.add('active');paper.classList.toggle('draw-mode',m!=='text');canvas.style.pointerEvents=m==='text'?'none':'auto';canvas.style.cursor=m==='eraser'?'cell':m==='sticker'?'copy':'crosshair'}
$('textTool').onclick=()=>setMode('text');$('penTool').onclick=()=>setMode('pen');$('eraserTool').onclick=()=>setMode('eraser');$('markerTool').onclick=()=>setMode('marker');$('shapeTool').onclick=()=>setMode('shape');let selectedSticker='⭐';
const stickerPicker=$('stickerPicker');
const stickerChoices=['⭐','❤️','🧡','💛','💚','💙','💜','✨','🌈','☀️','🌙','☁️','🌸','🌻','🍀','🦋','🐱','🐶','🐻','🐼','🍓','🍉','🍕','🍩','🎮','🎧','📚','✏️','📌','💡','🔥','🎯','🏆','😊','😂','😍','🥳','😎','💯','✅'];
const CUSTOM_STICKERS_KEY='mein-notizbuch-custom-stickers-v1';
let customStickers=[];
try{customStickers=JSON.parse(localStorage.getItem(CUSTOM_STICKERS_KEY)||'[]')}catch(_){customStickers=[]}
function saveCustomStickers(){try{localStorage.setItem(CUSTOM_STICKERS_KEY,JSON.stringify(customStickers));return true}catch(err){$('saveStatus').textContent='Speicher voll – bitte einige eigene Sticker löschen';return false}}
function renderStickerGrid(){
 const grid=$('stickerGrid');grid.innerHTML='';
 stickerChoices.forEach((v,i)=>{const b=document.createElement('button');b.className='sticker-choice';b.type='button';b.title='Sticker';b.textContent=v;b.onclick=()=>chooseSticker(v);grid.append(b)});
 customStickers.forEach((item,i)=>{const wrap=document.createElement('div');wrap.className='sticker-custom-wrap';const b=document.createElement('button');b.className='sticker-choice';b.type='button';b.title=item.name||'Eigener Sticker';const img=document.createElement('img');img.src=item.src;img.alt=item.name||'Eigener Sticker';b.append(img);b.onclick=()=>chooseSticker({src:item.src});const del=document.createElement('button');del.className='remove-custom';del.type='button';del.textContent='×';del.title='Eigenen Sticker entfernen';del.onclick=ev=>{ev.stopPropagation();if(confirm('Diesen eigenen Sticker aus deiner Sammlung löschen?')){customStickers.splice(i,1);saveCustomStickers();renderStickerGrid()}};wrap.append(b,del);grid.append(wrap)});
}
function chooseSticker(sticker){selectedSticker=sticker;stickerPicker.classList.remove('open');setMode('sticker');$('saveStatus').textContent='Sticker ausgewählt – tippe auf dein Papier'}
renderStickerGrid();
$('stickerTool').onclick=()=>{const opening=!stickerPicker.classList.contains('open');stickerPicker.classList.toggle('open',opening);if(opening){renderStickerGrid();mode='sticker';paper.classList.add('draw-mode');canvas.style.pointerEvents='none';canvas.style.cursor='copy';$('stickerTool').classList.add('active')}else{setMode('text')}};
$('stickerUploadButton').onclick=()=>$('stickerImageUpload').click();
$('stickerImageUpload').onchange=e=>{const file=e.target.files[0];if(!file)return;const reader=new FileReader();reader.onload=()=>{const img=new Image();img.onload=()=>{const max=360,scale=Math.min(1,max/Math.max(img.width,img.height));const c=document.createElement('canvas');c.width=Math.max(1,Math.round(img.width*scale));c.height=Math.max(1,Math.round(img.height*scale));c.getContext('2d').drawImage(img,0,0,c.width,c.height);const src=c.toDataURL('image/webp',0.82);const sticker={src,name:file.name};customStickers.push(sticker);if(customStickers.length>40)customStickers.shift();if(saveCustomStickers()){renderStickerGrid();chooseSticker({src});$('saveStatus').textContent='Eigener Sticker gespeichert ✓ – bleibt in deiner Sticker-Sammlung'}else{customStickers.pop();}};img.onerror=()=>{$('saveStatus').textContent='Bild konnte nicht geladen werden'};img.src=reader.result};reader.readAsDataURL(file);e.target.value=''};
$('imageTool').onclick=()=>$('imageUpload').click();
$('imageUpload').onchange=e=>{const file=e.target.files[0];if(!file||!page())return;const reader=new FileReader();reader.onload=()=>{const im=new Image();im.onload=()=>{const w=Math.min(im.width,360),h=im.height*w/im.width;ctx.drawImage(im,30,30,w,h);page().draw=canvas.toDataURL();save()};im.src=reader.result};reader.readAsDataURL(file);e.target.value=''};
$('darkToggle').onclick=()=>{document.body.classList.toggle('dark-ui');localStorage.setItem('notebook-dark',document.body.classList.contains('dark-ui')?'1':'0')};
if(localStorage.getItem('notebook-dark')==='1')document.body.classList.add('dark-ui');
$('duplicatePage').onclick=()=>{if(!page())return;const cp={...page(),id:'p'+Date.now(),name:page().name+' (Kopie)'};folder().pages.splice(folder().pages.indexOf(page())+1,0,cp);data.activePage=cp.id;renderAll()};
$('movePage').onclick=()=>{if(!page())return;const i=folder().pages.indexOf(page());if(i<folder().pages.length-1){[folder().pages[i],folder().pages[i+1]]=[folder().pages[i+1],folder().pages[i]];renderAll()}};

function pos(e){const r=canvas.getBoundingClientRect();return{x:e.clientX-r.left,y:e.clientY-r.top}}
function snapshot(){undoStack.push(canvas.toDataURL());if(undoStack.length>20)undoStack.shift()}
function drawShape(a,b){const type=$('shapeType').value,dx=b.x-a.x,dy=b.y-a.y;ctx.save();ctx.globalCompositeOperation='source-over';ctx.strokeStyle=$('color').value;ctx.lineWidth=Number($('size').value);ctx.lineCap='round';ctx.lineJoin='round';ctx.beginPath();if(type==='rect'){ctx.rect(a.x,a.y,dx,dy)}else if(type==='circle'){ctx.ellipse(a.x+dx/2,a.y+dy/2,Math.abs(dx/2),Math.abs(dy/2),0,0,Math.PI*2)}else{ctx.moveTo(a.x,a.y);ctx.lineTo(b.x,b.y);if(type==='arrow'){const angle=Math.atan2(dy,dx),head=Math.max(12,Number($('size').value)*3);ctx.moveTo(b.x,b.y);ctx.lineTo(b.x-head*Math.cos(angle-Math.PI/6),b.y-head*Math.sin(angle-Math.PI/6));ctx.moveTo(b.x,b.y);ctx.lineTo(b.x-head*Math.cos(angle+Math.PI/6),b.y-head*Math.sin(angle+Math.PI/6))}}ctx.stroke();ctx.restore()}
canvas.addEventListener('pointerdown',e=>{if(mode==='text')return;drawing=true;canvas.setPointerCapture(e.pointerId);snapshot();last=pos(e);if(mode==='shape'){shapeStart=last;shapeBase=ctx.getImageData(0,0,canvas.width,canvas.height);return}if(mode==='sticker'){if(typeof selectedSticker==='string'){ctx.save();ctx.globalCompositeOperation='source-over';ctx.font=(Number($('size').value)*3+20)+'px sans-serif';ctx.textAlign='center';ctx.textBaseline='middle';ctx.fillText(selectedSticker,last.x,last.y);ctx.restore();endDraw()}else{const stickerImg=new Image();stickerImg.onload=()=>{const w=Math.min(120,Math.max(48,Number($('size').value)*4));const h=w*stickerImg.height/stickerImg.width;ctx.drawImage(stickerImg,last.x-w/2,last.y-h/2,w,h);endDraw()};stickerImg.src=selectedSticker.src}return}ctx.beginPath();ctx.arc(last.x,last.y,Number($('size').value)/2,0,Math.PI*2);ctx.globalCompositeOperation=mode==='eraser'?'destination-out':'source-over';ctx.fillStyle=$('color').value;ctx.fill()});
canvas.addEventListener('pointermove',e=>{if(!drawing)return;const p=pos(e);if(mode==='shape'){ctx.putImageData(shapeBase,0,0);drawShape(shapeStart,p);return}ctx.beginPath();ctx.moveTo(last.x,last.y);ctx.lineTo(p.x,p.y);ctx.lineCap='round';ctx.lineJoin='round';ctx.lineWidth=mode==='marker'?Math.max(10,Number($('size').value)*2):Number($('size').value);ctx.globalCompositeOperation=mode==='eraser'?'destination-out':'source-over';ctx.strokeStyle=$('color').value;ctx.globalAlpha=mode==='marker'?.28:1;ctx.stroke();ctx.globalAlpha=1;last=p});
function endDraw(){if(!drawing)return;if(mode==='shape'&&shapeStart&&shapeBase){const p=last;ctx.putImageData(shapeBase,0,0);drawShape(shapeStart,p);shapeStart=null;shapeBase=null}drawing=false;ctx.globalCompositeOperation='source-over';if(page()){page().draw=canvas.toDataURL();save()}}
canvas.addEventListener('pointerup',e=>{if(mode==='shape'&&drawing)last=pos(e);endDraw()});canvas.addEventListener('pointercancel',endDraw);
$('undo').onclick=()=>{const prev=undoStack.pop();if(!prev)return;const img=new Image();img.onload=()=>{ctx.clearRect(0,0,canvas.width,canvas.height);ctx.drawImage(img,0,0,canvas.clientWidth,canvas.clientHeight);if(page()){page().draw=canvas.toDataURL();save()}};img.src=prev};
$('clearDraw').onclick=()=>{snapshot();ctx.clearRect(0,0,canvas.width,canvas.height);if(page()){page().draw='';save()}};
window.addEventListener('resize',()=>{if(page())fitCanvas()});

// Feedback-Fenster: lokal speichern und bei Bedarf kopieren
let feedbackRating=0;
const feedbackModal=$('feedbackModal');
function closeFeedback(){feedbackModal.classList.remove('open')}
$('openFeedback').onclick=()=>{feedbackModal.classList.add('open');$('feedbackSuccess').style.display='none'};
$('closeFeedback').onclick=closeFeedback;
feedbackModal.addEventListener('click',e=>{if(e.target===feedbackModal)closeFeedback()});
document.addEventListener('keydown',e=>{if(e.key==='Escape')closeFeedback()});
$('feedbackStars').querySelectorAll('button').forEach(btn=>btn.onclick=()=>{feedbackRating=Number(btn.dataset.rating);$('feedbackStars').querySelectorAll('button').forEach(b=>{const on=Number(b.dataset.rating)<=feedbackRating;b.classList.toggle('selected',on);b.textContent=on?'★':'☆'})});
function feedbackPayload(){return 'Feedback zum Mein Notizbuch\nBewertung: '+(feedbackRating?feedbackRating+'/5':'Keine Bewertung')+'\nNachricht: '+$('feedbackText').value.trim()+'\nDatum: '+new Date().toLocaleString('de-DE')}
const FEEDBACK_KEY='mein-notizbuch-feedback-v1';
function getFeedback(){try{return JSON.parse(localStorage.getItem(FEEDBACK_KEY)||'[]')}catch(_){return []}}
function renderFeedbackList(){const box=$('feedbackList'),items=getFeedback();box.innerHTML='';if(!items.length){box.innerHTML='<div class="feedback-list-empty">Noch kein Feedback gespeichert.</div>';return}items.slice().reverse().forEach((item,index)=>{const entry=document.createElement('div');entry.className='feedback-entry';const stars=document.createElement('strong');stars.textContent=item.rating?'★'.repeat(item.rating)+'☆'.repeat(5-item.rating):'Ohne Sterne-Bewertung';const message=document.createElement('div');message.textContent=item.message||'Keine Nachricht';const date=document.createElement('time');date.textContent=item.date?new Date(item.date).toLocaleString('de-DE'):'Datum unbekannt';entry.append(stars,message,date);box.append(entry)})}
$('toggleFeedbackList').onclick=()=>{const box=$('feedbackList');box.classList.toggle('open');$('toggleFeedbackList').textContent=box.classList.contains('open')?'▲ Feedbacks ausblenden':'📋 Meine gespeicherten Feedbacks anzeigen';if(box.classList.contains('open'))renderFeedbackList()};
$('saveFeedback').onclick=()=>{const msg=$('feedbackText').value.trim();if(!msg&&!feedbackRating){$('feedbackText').focus();$('feedbackText').placeholder='Bitte schreibe eine Nachricht oder wähle eine Bewertung.';return}try{const list=getFeedback();list.push({rating:feedbackRating,message:msg,date:new Date().toISOString()});localStorage.setItem(FEEDBACK_KEY,JSON.stringify(list));$('feedbackSuccess').textContent='Danke! Dein Feedback wurde gespeichert. Du kannst es unten ansehen.';$('feedbackSuccess').style.display='block';$('feedbackText').value='';feedbackRating=0;$('feedbackStars').querySelectorAll('button').forEach(b=>{b.classList.remove('selected');b.textContent='☆'});if($('feedbackList').classList.contains('open'))renderFeedbackList()}catch(err){$('feedbackSuccess').textContent='Speichern nicht möglich. Bitte kopiere dein Feedback.';$('feedbackSuccess').style.display='block'}};
$('copyFeedback').onclick=()=>{const payload=feedbackPayload();if(navigator.clipboard&&navigator.clipboard.writeText){navigator.clipboard.writeText(payload).then(()=>{$('feedbackSuccess').textContent='Feedback wurde kopiert.';$('feedbackSuccess').style.display='block'}).catch(()=>{$('feedbackText').value=payload;$('feedbackText').select()})}else{$('feedbackText').value=payload;$('feedbackText').select()}};

renderAll();setMode('text');showHome(true);
})();
</script>
</body>
</html>
