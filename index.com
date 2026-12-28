<!doctype html>
<html lang="el">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>Βγες Έξω</title>
<meta name="claude:search" content="Δοκιμαστική εφαρμογή στα ελληνικά για άσκηση έξω. Ο χρήστης διαλέγει περιοχή, δραστηριότητα και επίπεδο και παίρνει διαδρομές στην Αθήνα και πλάνο 30 λεπτών για τρέξιμο, πεζοπορία ή ποδήλατο.">
<style>
:root{--bg:#eef3ef;--card:#fff;--ink:#12291f;--mute:#506459;--line:#c5d3ca;--go:#0b6e4f;--on:#fff;--mark:#ffcc33;color-scheme:light;box-sizing:border-box;padding-top:env(safe-area-inset-top,0px);padding-bottom:env(safe-area-inset-bottom,0px)}
@media(prefers-color-scheme:dark){:root:not([data-theme=light]){--bg:#0f1c17;--card:#182a22;--ink:#e7f1eb;--mute:#a4b9ad;--line:#314a3e;--go:#5fd0a5;--on:#0f1c17;color-scheme:dark}}
:root[data-theme=dark]{--bg:#0f1c17;--card:#182a22;--ink:#e7f1eb;--mute:#a4b9ad;--line:#314a3e;--go:#5fd0a5;--on:#0f1c17;color-scheme:dark}
*{box-sizing:border-box}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 system-ui,sans-serif}
main{max-width:34rem;margin:auto;padding:0 1rem 2rem}
h1{font-size:2.4rem;margin:.2em 0 0;border-left:.5rem solid var(--mark);padding-left:.6rem}
h2{font-size:1.2rem;margin:1.6em 0 .5em}
label{display:block;margin:.8rem 0 .25rem;font-weight:600}
select,button{font:inherit;width:100%;padding:.7rem;border-radius:.5rem;border:1px solid var(--line);background:var(--card);color:var(--ink)}
button{background:var(--go);color:var(--on);border:0;font-weight:700;margin-top:1rem;cursor:pointer}
.check{display:flex;gap:.6rem;font-weight:400}
.route,li,#warn{background:var(--card);border:1px solid var(--line);border-radius:.5rem;padding:.7rem .9rem;margin:.5rem 0}
ol{padding:0;list-style:none}
li{border-left:.4rem solid var(--mark)}
a{color:var(--go)}
p.s{color:var(--mute);margin:.3rem 0}
#fb{display:flex;gap:.5rem}
#halt{background:var(--card);color:var(--ink);border:1px solid var(--line)}
#timer{text-align:center;font-size:1.2rem;margin:1rem 0}
#timer b{display:block;font-size:4.5rem;font-variant-numeric:tabular-nums}

body{font-family:"Avenir Next","Segoe UI",system-ui,sans-serif}
header{background:#0d3b2e;color:#fff;border-radius:0 0 2rem 2rem;overflow:hidden}
header div{max-width:34rem;margin:auto;padding:1.5rem 1.25rem 0}
header h1{border:0;padding:0;font-size:3.2rem;line-height:1;letter-spacing:-.02em}
header p{font-size:1.15rem;margin:.6rem 0 0}
header svg{display:block;width:100%;height:7rem}
.box{background:var(--card);border:1px solid var(--line);border-radius:1.25rem;padding:.5rem 1.1rem 1.2rem;margin-top:1rem}
.box h2{margin:.7rem 0 .2rem}
#go,#ok,#start{border-radius:2rem;padding:.95rem;font-size:1.1rem}
select:focus-visible,button:focus-visible,input:focus-visible,a:focus-visible{outline:3px solid var(--mark);outline-offset:2px}
.ghost{background:transparent;color:var(--mute);border:1px solid var(--line);font-weight:400}
button:disabled{opacity:.45;cursor:default}
[hidden]{display:none!important}
</style>
</head>
<body>
<header><div><h1>Βγες Έξω</h1><p>30 λεπτά κίνηση στη γειτονιά σου, στον ρυθμό σου.</p></div>
<svg viewBox="0 0 400 100" preserveAspectRatio="none" aria-hidden="true"><path d="M0 70 90 28l60 34 80-50 90 58 80-30v60H0z" fill="#17624a"/><path d="M0 100V82q100-26 200-6t200-14v38z" fill="#2c8a63"/><path d="M20 100q70-30 160-14t200-24" fill="none" stroke="#ffcc33" stroke-width="3" stroke-dasharray="9 7"/></svg></header>
<main>
<section class="box" id="consent">
<h2>Πριν ξεκινήσεις</h2>
<p><b>Η εφαρμογή δεν προσφέρει ιατρικές συμβουλές, διάγνωση ή θεραπεία.</b> Δεν αντικαθιστά γιατρό ή φυσικοθεραπευτή. Αν έχεις τραυματισμό ή πρόβλημα υγείας, συμβουλέψου τους πριν ασκηθείς. Σε επείγον κάλεσε 112 ή 166.</p>
<h2>Τα στοιχεία σου</h2>
<p>Οι απαντήσεις για την υγεία σου χρησιμοποιούνται μόνο για να εμφανιστεί το αποτέλεσμα. Δεν αποθηκεύονται και η εφαρμογή δεν τις στέλνει πουθενά. Στη συσκευή σου μένουν μόνο το επίπεδο, οι ημερομηνίες προπόνησης και η αποδοχή αυτών των όρων. Ο πάροχος φιλοξενίας μπορεί να καταγράφει τεχνικά στοιχεία, όπως τη διεύθυνση IP. Οι σύνδεσμοι χάρτη ανοίγουν το Google Maps.</p>
<label class="check"><input type="checkbox" class="c"> <span>Είμαι 18 ετών ή άνω.</span></label>
<label class="check"><input type="checkbox" class="c"> <span>Καταλαβαίνω ότι δεν πρόκειται για ιατρική συμβουλή.</span></label>
<label class="check"><input type="checkbox" class="c"> <span>Συγκατατίθεμαι στη χρήση των απαντήσεων υγείας όπως περιγράφεται.</span></label>
<button id="ok" disabled>Συμφωνώ και συνεχίζω</button>
</section>
<div id="app" hidden>
<section class="box">
<label for="act">Τι θέλεις να κάνεις;</label>
<select id="act"><option value="run">Τρέξιμο</option><option value="hike">Πεζοπορία</option><option value="bike">Ποδήλατο</option></select>
<label for="area">Πού μένεις;</label>
<select id="area"><option value="c">Κέντρο Αθήνας</option><option value="n">Βόρεια προάστια</option><option value="s">Νότια προάστια</option><option value="w">Δυτικά</option><option value="e">Ανατολικά (Υμηττός)</option></select>
<label for="lvl">Πόσο ασκείσαι τώρα;</label>
<select id="lvl"><option value="0">Σχεδόν καθόλου</option><option value="1">1–2 φορές την εβδομάδα</option><option value="2">3 φορές ή περισσότερο</option></select>
<label for="inj">Έχεις τραυματισμό;</label>
<select id="inj"><option value="">Όχι</option><option value="ankle">Αστράγαλος</option><option value="knee">Γόνατο</option><option value="hip">Ισχίο</option><option value="back">Μέση</option><option value="shoulder">Ώμος</option><option value="other">Άλλο</option></select>
<div id="more" hidden>
<label for="stage">Πότε έγινε;</label>
<select id="stage"><option>Τις τελευταίες 2 εβδομάδες</option><option>Πριν 2–12 εβδομάδες</option><option>Πάνω από 3 μήνες</option></select>
<label class="check"><input type="checkbox" id="clear"> <span>Γιατρός ή φυσικοθεραπευτής μου έχει επιτρέψει να ασκηθώ.</span></label>
</div>
<label class="check"><input type="checkbox" id="h"> <span>Έχω άλλο πρόβλημα υγείας (π.χ. καρδιά, πίεση, διαβήτη), πρόσφατη επέμβαση, εγκυμοσύνη ή πόνο στο στήθος ή ζάλη στην άσκηση.</span></label>
<button id="go">Δείξε διαδρομές και πλάνο</button>
</section>
<div id="out" aria-live="polite"></div>
<button id="wipe" class="ghost">Ανάκληση συγκατάθεσης και διαγραφή στοιχείων</button>
</div>
</main>
<script>
const R=[
["Πεδίον του Άρεως","c","run","Πάρκο στο κέντρο για χαλαρούς κύκλους"],
["Λόφος Λυκαβηττού","c","hike","Μονοπάτια και σκαλιά με ανηφόρα"],
["Άλσος Συγγρού, Μαρούσι","n","run hike","Χωμάτινοι δρόμοι μέσα σε δέντρα"],
["Παραλιακή Φλοίσβος – Άλιμος","s","run bike","Σχετικά επίπεδη διαδρομή δίπλα στη θάλασσα"],
["Κέντρο Πολιτισμού Ίδρυμα Σταύρος Νιάρχος","s","run","Πάρκο με διαδρόμους, καλό για αρχή"],
["Πάρκο Τρίτση, Ίλιον","w","run bike hike","Μεγάλο πάρκο με επίπεδες διαδρομές"],
["Αισθητικό Δάσος Καισαριανής","e","run hike","Μονοπάτια στον Υμηττό"]];
const $=id=>document.getElementById(id);
function plan(a,l){
 if(a==="run")return[["Γρήγορο περπάτημα","5 λεπτά"],[["8 φορές: 1′ χαλαρό τρέξιμο, 1,5′ περπάτημα","5 φορές: 3′ χαλαρό τρέξιμο, 1′ περπάτημα","Συνεχόμενο τρέξιμο σε ρυθμό που μπορείς να μιλάς"][l],"20 λεπτά"],["Χαλαρό περπάτημα","5 λεπτά"]];
 const w=a==="hike"?"περπάτημα":"πετάλι";
 return[["Χαλαρό "+w,"5 λεπτά"],[["Άνετος ρυθμός σε επίπεδο έδαφος","Μέτριος ρυθμός με ήπιες ανηφόρες","4 φορές: 3′ έντονα σε ανηφόρα, 2′ χαλαρά"][l],"20 λεπτά"],["Χαλαρό "+w,"5 λεπτά"]];
}
let level=0,tick=null;
function stop(){clearInterval(tick);tick=null}
function segs(a,l){
 const w=a==="run"?"περπάτημα":a==="hike"?"χαλαρό περπάτημα":"χαλαρό πετάλι";
 const easy=a==="run"?"Περπάτημα":"Χαλαρά",hard=a==="run"?"Τρέξιμο":"Έντονα";
 let m=[];const rep=(n,x,y)=>{for(let i=0;i<n;i++)m.push([hard,x],[easy,y])};
 if(a==="run"){l===0?rep(8,60,90):l===1?rep(5,180,60):m.push(["Συνεχόμενο τρέξιμο",1200])}
 else if(l===2)rep(4,180,120);
 else m.push([l?"Μέτριος ρυθμός":"Άνετος ρυθμός",1200]);
 return[["Ζέσταμα: "+w,300],...m,["Αποθεραπεία: "+w,300]];
}
const KEY="vges-log";
function log(){try{const v=JSON.parse(localStorage.getItem(KEY));return Array.isArray(v)?v:[]}catch(e){return[]}}
function week(){return log().filter(t=>Date.now()-t<6048e5).length}
let ac;
function beep(){try{const o=ac.createOscillator();o.connect(ac.destination);o.start();o.stop(ac.currentTime+.3)}catch(e){}if(navigator.vibrate)navigator.vibrate(300)}
function start(list){
 stop();try{ac=ac||new AudioContext()}catch(e){}
 if(navigator.wakeLock)navigator.wakeLock.request("screen").catch(()=>{});
 let i=0,end=Date.now()+list[0][1]*1000;beep();
 const draw=()=>{
  while(Date.now()>=end){
   if(++i===list.length){stop();try{localStorage.setItem(KEY,JSON.stringify([...log(),Date.now()]))}catch(e){}
    $("timer").textContent="Μπράβο, τελείωσες!";$("cnt").textContent=week();beep();return}
   end+=list[i][1]*1000;beep()}
  const t=Math.ceil((end-Date.now())/1000);
  $("timer").innerHTML=`<span>${list[i][0]}</span><b>${Math.floor(t/60)}:${String(t%60).padStart(2,"0")}</b>`;
 };
 draw();tick=setInterval(draw,250);
}
function show(){
 stop();
 const a=$("act").value,ar=$("area").value,o=$("out");
 if($("h").checked){o.innerHTML='<div id="warn"><b>Πρώτα μίλα με γιατρό ή φυσικοθεραπευτή.</b><br>Δεν δίνουμε αυτόματο πλάνο σε αυτή την περίπτωση. Αν έχεις τώρα πόνο στο στήθος, δύσπνοια ή λιποθυμική τάση, σταμάτα και κάλεσε 112 ή 166.</div>';return}
 let list=R.filter(r=>r[2].includes(a)),near=list.filter(r=>r[1]===ar);
 o.innerHTML="<h2>Διαδρομές</h2>"+(near.length?"":"<p class='s'>Δεν έχουμε ακόμα διαδρομή στην περιοχή σου. Δες αυτές:</p>")+(near.length?near:list).map(r=>`<div class="route"><b>${r[0]}</b><p class="s">${r[3]}</p><a target="_blank" rel="noopener" href="https://www.google.com/maps/search/?api=1&query=${encodeURIComponent(r[0])}">Άνοιξε στον χάρτη</a></div>`).join("")+
 "<p class='s'>Δοκιμαστικές προτάσεις: έλεγξε πρόσβαση, ωράριο και ασφάλεια πριν πας.</p><h2>Το πλάνο σου, 30 λεπτά</h2><ol>"+plan(a,level).map(s=>`<li><b>${s[1]}</b><br>${s[0]}</li>`).join("")+"</ol><button id='start'>Ξεκίνα την προπόνηση</button><button id='halt'>Σταμάτα</button><div id='timer' aria-live='off'></div><p class='s'>Προπονήσεις τις τελευταίες 7 ημέρες: <b id='cnt'>"+week()+"</b></p><p class='s'>Σταμάτα αν νιώσεις πόνο, ζάλη ή ασυνήθιστη δύσπνοια. Στο ποδήλατο φόρα κράνος.</p><h2>Πώς σου φάνηκε;</h2><div id='fb'><button data-d='1'>Εύκολο</button><button data-d='0'>Καλό</button><button data-d='-1'>Δύσκολο</button></div><p class='s' id='msg'></p>";
 $("start").onclick=()=>start(segs(a,level));
 $("halt").onclick=()=>{stop();$("timer").textContent=""};
 o.querySelectorAll("#fb button").forEach(b=>b.onclick=()=>{
  level=Math.max(0,Math.min(2,level+ +b.dataset.d));
  try{localStorage.setItem("lvl-"+a,level)}catch(e){}
  show();$("msg").textContent="Το σημειώσαμε. Αυτό είναι τώρα το πλάνο για την επόμενη φορά.";
 });
}
// Πρωτόκολλα: συμπληρώνονται μόνο μετά από έγκριση αδειούχου επαγγελματία.
// Παράδειγμα μορφής: knee:{by:"Όνομα, ιδιότητα, ημερομηνία",steps:["...","..."]}
const PROTOCOLS={};
function injury(){
 const k=$("inj").value,p=PROTOCOLS[k],o=$("out");
 const box=t=>o.innerHTML='<div id="warn">'+t+'</div>';
 if(!$("clear").checked)return box("<b>Χρειάζεσαι πρώτα άδεια από γιατρό ή φυσικοθεραπευτή.</b>");
 if(!p||!p.by)return box("<b>Δεν υπάρχει ακόμα εγκεκριμένο πρωτόκολλο για αυτόν τον τραυματισμό.</b><br>Ακολούθησε τις οδηγίες του επαγγελματία που σε παρακολουθεί.");
 box("<b>Πρωτόκολλο</b><ul>"+p.steps.map(x=>`<li>${x}</li>`).join("")+"</ul><p class='s'>Έγκριση: "+p.by+". Δεν αποτελεί ατομική ιατρική συμβουλή. Σταμάτα αν πονέσεις.</p>");
}
const boxes=[...document.querySelectorAll(".c")];
function gate(ok){$("consent").hidden=ok;$("app").hidden=!ok}
boxes.forEach(c=>c.onchange=()=>$("ok").disabled=!boxes.every(x=>x.checked));
$("ok").onclick=()=>{try{localStorage.setItem("vges-ok","1")}catch(e){}gate(true)};
$("wipe").onclick=()=>{stop();try{["vges-ok",KEY,"lvl-run","lvl-hike","lvl-bike"].forEach(k=>localStorage.removeItem(k))}catch(e){}location.reload()};
try{gate(localStorage.getItem("vges-ok")==="1")}catch(e){}
$("inj").onchange=()=>{stop();$("more").hidden=!$("inj").value;$("out").innerHTML=""};
["stage","clear"].forEach(i=>$(i).onchange=()=>$("out").innerHTML="");
$("go").onclick=()=>{
 if($("inj").value&&!$("h").checked){stop();return injury()}
 level=+$("lvl").value;
 try{const s=localStorage.getItem("lvl-"+$("act").value);if(s!==null)level=+s}catch(e){}
 show();
};
["act","area","lvl","h"].forEach(i=>$(i).onchange=()=>{stop();$("out").innerHTML=""});
</script>
</body>
</html>
