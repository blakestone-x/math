"use strict";
const {createHash}=require("node:crypto");
function run(){

const n=6;
const perms=[];
function p(a){if(a.length===n){perms.push(a);return;}for(let i=0;i<n;i++)if(!a.includes(i))p(a.concat(i));}p([]);
function key(M,p){return p.flatMap((i,a)=>p.slice(a).map(j=>M[i][j])).join("");}
const ks=new Map(),M=Array.from({length:n},()=>Array(n).fill(0)),r=Array(n).fill(3);
let kernelsLabeled=0;
function accept(){
 const todo=[0];for(let k=0;k<todo.length;k++)for(let j=0;j<n;j++)if(M[todo[k]][j]&&!todo.includes(j))todo.push(j);
 if(todo.length!==n)return;
 kernelsLabeled++;
 const k=key(M,perms[0]);if(ks.has(k))return;
 for(const p of perms){const t=key(M,p);if(t<k)return;}
 const es=[];for(let i=0;i<n;i++)for(let j=i;j<n;j++)for(let k=0;k<M[i][j];k++)es.push([i,j]);
 ks.set(k,es);
}
function row(i){if(i===n){accept();return;}const orig=r[i];
 for(let loop=0;loop*2<=orig;loop++){
 M[i][i]=loop;
 function links(j,left){
  if(j===n){if(left===0)row(i+1);return;}
  for(let v=0;v<=Math.min(left,r[j]);v++){M[i][j]=M[j][i]=v;r[j]-=v;links(j+1,left-v);r[j]+=v;}
  M[i][j]=M[j][i]=0;
 }
 links(i+1,orig-2*loop);
 }
 M[i][i]=0;
}
row(0);
function connected(es,V){
 const q=[0];for(let k=0;k<q.length;k++)for(const[a,b]of es){const j=a===q[k]?b:b===q[k]?a:-1;if(j>=0&&!q.includes(j))q.push(j);}return q.length===V;
}
function good(es,V){
 const adj=Array.from({length:V},()=>[]);
 for(const[a,b]of es){if(a===b||adj[a].includes(b))return false;adj[a].push(b);adj[b].push(a);}
 for(const[a,b]of es){const q=[[a,0]],seen=new Set([a]);for(let i=0;i<q.length;i++){const[v,d]=q[i];if(d===4)continue;for(const w of adj[v]){if(v===a&&w===b||seen.has(w))continue;if(w===b)return false;seen.add(w);q.push([w,d+1]);}}}
 return true;
}
function pick(n,k,fn){
 function go(a,i){if(a.length===k)return fn(a);for(let j=i;j<=n-k+a.length;j++)if(go(a.concat(j),j+1))return true;return false;}return go([],0);
}
function witness(es,V){
 let out;
 pick(es.length,3,cut=>{
  const kept=es.filter((e,i)=>!cut.includes(i));
  if(!connected(kept,V))return false;
  const adj=Array.from({length:V},()=>new Set());
  for(const[a,b]of kept){adj[a].add(b);adj[b].add(a);}
  const cand=Array.from({length:n},(_,i)=>i).filter(v=>adj[v].size<=2);
  return pick(cand.length,3,ci=>{
   const selected=ci.map(i=>cand[i]), R=[...selected], leaves=[], A=adj.map(t=>new Set(t));
   while(true){const j=R.findIndex(v=>A[v].size===1);if(j<0)break;const v=R.splice(j,1)[0],w=[...A[v]][0];A[w].delete(v);A[v].clear();leaves.push(v);}
   if(R.some(v=>A[v].size!==2||R.some(w=>A[v].has(w))))return false;
   const shifts=R.map(v=>[...A[v]].sort((a,b)=>a-b));
   if(shifts.length===3&&new Set(shifts.flat()).size===3&&new Set(shifts.map(e=>e.join(","))).size===3)return false;
   out={cut,selected,leaves,shifts};return true;
  });
 });
 return out;
}
const summary={kernelsLabeled,kernels:ks.size,candidates:0,accepted:0,successes:0,failures:[]},rows=[];
for(const[k,edges]of ks){
 function go(a,left){
  if(a.length===edges.length){
   if(left)return;
   summary.candidates++;
   const E=[];let V=n;
   for(let i=0;i<edges.length;i++){
    const [u,v]=edges[i];let last=u;
    for(let j=0;j<a[i];j++){E.push([last,V]);last=V++;}
    E.push([last,v]);
   }
   if(V!==11||!good(E,V))return;
   summary.accepted++;
   const w=witness(E,V);
   if(w){summary.successes++;rows.push({k,edges,a,E,w});}
   else summary.failures.push({k,edges,a,E});
   return;
  }
  const i=a.length,same=i>0&&edges[i][0]===edges[i-1][0]&&edges[i][1]===edges[i-1][1];
  for(let extra=same?a.at(-1):0;extra<=left;extra++)go(a.concat(extra),left-extra);
 }
 go([],5);
}
return {summary,rows};

}
module.exports={run};
if(require.main===module){
 const {summary,rows}=run();
 if(summary.failures.length)throw Error("unresolved kernel");
 const ndjson=rows.map(r=>JSON.stringify(r)).join("\n")+"\n";
 process.stdout.write(process.argv.includes("--rows")?ndjson:JSON.stringify({summary,sha256:createHash("sha256").update(ndjson).digest("hex")})+"\n");
}
