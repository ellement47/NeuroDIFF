<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>NeuroDiff Code Compare</title>
<style>
:root{--bg:#0f1014;--panel:#181920;--border:#2d2e36;--text:#f1f5f9;--muted:#94a3b8;--cyan:#22d3ee;--purple:#c084fc;--orange:#fb923c;--grad:linear-gradient(135deg,var(--cyan),var(--purple),var(--orange));--add-bg:#22d3ee26;--add-txt:#67e8f9;--del-bg:#fb923c26;--del-txt:#fdba74;--mono:'Consolas',monospace}
body{background:var(--bg);color:var(--text);font-family:system-ui,-apple-system,sans-serif;margin:0;height:100vh;display:flex;flex-direction:column}
.hidden{display:none}.flex{display:flex}.center{align-items:center}.between{justify-content:space-between}
header{background:var(--panel);border-bottom:1px solid var(--border);padding:1rem 1.5rem;display:flex;align-items:center;justify-content:space-between;box-shadow:0 4px 20px #0006}
.logo{display:flex;align-items:center;gap:12px}
h1{margin:0;font-size:1.75rem;letter-spacing:-.02em;font-weight:800;color:#fff}
h1 span{background:var(--grad);-webkit-background-clip:text;-webkit-text-fill-color:transparent}
main{flex:1;padding:1.5rem;display:flex;flex-direction:column;gap:1.5rem;overflow:hidden}
.grid{display:grid;grid-template-columns:1fr 1fr;gap:1.5rem;height:40%;min-height:200px}
.panel{background:var(--panel);border:1px solid var(--border);border-radius:12px;display:flex;flex-direction:column;padding:1rem;box-shadow:0 4px 6px #0001}
.p-head{display:flex;justify-content:space-between;align-items:center;margin-bottom:.75rem}
.p-title{font-size:.75rem;font-weight:700;text-transform:uppercase;letter-spacing:.1em}
.t-base{color:var(--cyan);text-shadow:0 0 10px #22d3ee4d}.t-new{color:var(--orange);text-shadow:0 0 10px #fb923c4d}
textarea{flex:1;background:#0b0c10;border:1px solid var(--border);border-radius:6px;color:var(--muted);padding:1rem;font-family:var(--mono);font-size:12px;resize:none;outline:0;transition:border-color .2s}
textarea:focus{border-color:var(--purple);color:var(--text)}
.btn{background:var(--bg);border:1px solid var(--border);color:var(--muted);padding:.4rem .9rem;border-radius:6px;font-size:.75rem;cursor:pointer;display:inline-flex;align-items:center;gap:6px;font-weight:600;transition:.2s}
.btn:hover{border-color:var(--cyan);color:var(--cyan)}
.primary{background:var(--grad);border:0;color:#fff;padding:.6rem 2rem;font-weight:800;text-transform:uppercase;letter-spacing:.05em;box-shadow:0 0 15px #c084fc4d}
.primary:hover{opacity:.9;transform:translateY(-1px);box-shadow:0 0 25px #c084fc80}
.diff-box{flex:1;background:#000;border:1px solid var(--border);border-radius:12px;overflow:hidden;display:flex;flex-direction:column}
.diff-head{background:var(--panel);padding:.75rem 1.25rem;border-bottom:1px solid var(--border);font-size:.85rem;color:var(--muted);display:flex;align-items:center;gap:.5rem;font-weight:600}
.diff-body{flex:1;overflow:auto;padding:1.5rem;font-family:var(--mono);font-size:13px;line-height:1.6}
.d-line{display:flex}
.l-num{width:35px;text-align:right;padding-right:1.5rem;color:#3f3f46;user-select:none;font-size:11px;padding-top:2px}
.l-txt{white-space:pre-wrap;word-break:break-all;flex:1}
.added{background:var(--add-bg);color:var(--add-txt);border-left:2px solid var(--cyan)}
.removed{background:var(--del-bg);color:var(--del-txt);text-decoration:line-through;opacity:.7;border-left:2px solid var(--orange)}
.same{color:var(--muted);border-left:2px solid transparent}
</style>
</head>
<body>
<header>
<div class="logo">
<svg width="42" height="42" viewBox="0 0 24 24" fill="none" stroke="url(#g)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><defs><linearGradient id="g" x1="0" y1="0" x2="1" y2="1"><stop offset="0" stop-color="#22d3ee"/><stop offset=".5" stop-color="#c084fc"/><stop offset="1" stop-color="#fb923c"/></linearGradient></defs><path d="M9.5 2A2.5 2.5 0 0 1 12 4.5v15a2.5 2.5 0 0 1-4.96.44 2.5 2.5 0 0 1-2.96-3.08 3 3 0 0 1-.34-5.58 2.5 2.5 0 0 1 1.32-4.24 2.5 2.5 0 0 1 1.98-3A2.5 2.5 0 0 1 9.5 2Z"/><path d="M14.5 2A2.5 2.5 0 0 0 12 4.5v15a2.5 2.5 0 0 0 4.96.44 2.5 2.5 0 0 0 2.96-3.08 3 3 0 0 0 .34-5.58 2.5 2.5 0 0 0-1.32-4.24 2.5 2.5 0 0 0-1.98-3A2.5 2.5 0 0 0 14.5 2Z"/></svg>
<div><h1>Neuro<span>DIFF</span></h1><div style="font-size:10px;color:#64748b;font-weight:600;letter-spacing:.05em">
</div>
</header>
<main>
<div class="grid">
<div class="panel">
<div class="p-head"><span class="p-title t-base">Baseline (Stable)</span><label class="btn"><svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/></svg> Load File<input type="file" class="hidden" onchange="loadFile(this,'c1')"></label></div>
<textarea id="c1" spellcheck="false" placeholder="// Paste Baseline Code here..."></textarea>
</div>
<div class="panel">
<div class="p-head"><span class="p-title t-new">Candidate (New)</span><label class="btn"><svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="17 8 12 3 7 8"/><line x1="12" y1="3" x2="12" y2="15"/></svg> Load File<input type="file" class="hidden" onchange="loadFile(this,'c2')"></label></div>
<textarea id="c2" spellcheck="false" placeholder="// Paste Candidate Code here..."></textarea>
</div>
</div>
<div class="flex center between">
<div style="font-size:12px;color:#64748b">Supported: .c, .cpp, .py, .js, .json, .txt</div>
<button class="btn primary" onclick="run()">Run Comparison Analysis</button>
</div>
<div class="diff-box">
<div class="diff-head"><svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="16 18 22 12 16 6"/><polyline points="8 6 2 12 8 18"/></svg> Audit Log / Difference Map</div>
<div class="diff-body" id="out"><div style="text-align:center;color:#334155;margin-top:2rem">Load two files and click 'Run Comparison Analysis' to begin audit.</div></div>
</div>
</main>
<script>
const loadFile=(i,id)=>{const f=i.files[0];if(f){const r=new FileReader();r.onload=e=>document.getElementById(id).value=e.target.result;r.readAsText(f)}}
const diff=(t1,t2)=>{
const l1=t1.split('\n'),l2=t2.split('\n'),m=Array.from({length:l1.length+1},()=>new Uint32Array(l2.length+1));
for(let i=1;i<=l1.length;i++)for(let j=1;j<=l2.length;j++)m[i][j]=l1[i-1]===l2[j-1]?m[i-1][j-1]+1:Math.max(m[i-1][j],m[i][j-1]);
const res=[];let i=l1.length,j=l2.length;
while(i>0||j>0){
if(i>0&&j>0&&l1[i-1]===l2[j-1]){res.unshift({t:'same',v:l1[i-1]});i--;j--}
else if(j>0&&(i===0||m[i][j-1]>=m[i-1][j])){res.unshift({t:'added',v:l2[j-1]});j--}
else{res.unshift({t:'removed',v:l1[i-1]});i--}
}return res;
}
const run=()=>{
const c1=document.getElementById('c1').value,c2=document.getElementById('c2').value,o=document.getElementById('out');
if(!o)return;if(!c1&&!c2)return o.innerHTML='<div style="text-align:center;color:#fb7185">Error: Input buffers are empty.</div>';
o.innerHTML=diff(c1,c2).map((l,i)=>`<div class="d-line ${l.t}"><div class="l-num">${i+1}</div><div class="l-txt">${(l.v.replace(/</g,"&lt;").replace(/>/g,"&gt;")||' ')}</div></div>`).join('');
}
</script>
</body>
</html>
