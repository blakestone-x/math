"use strict";
const fs=require("fs"),crypto=require("crypto");
const file=fs.readFileSync(process.argv[2]); if(crypto.createHash("sha256").update(file).digest("hex")!=="62f7fe8969c8b2859528f53332b8cfde4ce856fdcb61bd459c5fa08fa093744f")throw Error("census digest");
const lines=file.toString().trim().split(/\r?\n/).filter(x=>x.startsWith("seed "));
const go=(line,shard,cap=1600000,time=25)=>{
const edges=line.split(" : ")[1].split(" ").map(v=>v.split("-").map(Number));
const adj=Array.from({length:22},()=>[]);
edges.forEach(([u,v],e)=>{adj[u].push([v,e]);adj[v].push([u,e]);});
if(edges.length!=33||adj.some(x=>x.length!=3))throw Error();
let rings=[],bad=0;
function dfs(s,p,pe){let v=p[p.length-1];for(let [w,e] of adj[v]){
if(p.length===6){if(w!==s||p[1]>v)continue;
 const out=p.map(a=>adj[a].filter(([b])=>!p.includes(b)).map(([b])=>b));
 if(out.some(o=>o.length!==1)||new Set(out.flat()).size!==6){bad++;continue;}
 const exterior=out[0].slice();
 for(let i=0;i<exterior.length;i++)for(let [a] of adj[exterior[i]])if(!p.includes(a)&&!exterior.includes(a))exterior.push(a);
 if(exterior.length!==16){bad++;continue;}
 rings.push([...pe,e].sort((a,b)=>a-b));continue;}
if(w>s&&!p.includes(w))dfs(s,[...p,w],[...pe,e]);}}
for(let s=0;s<22;s++)dfs(s,[s],[]);
const choose=Array.from({length:34},()=>Array(34).fill(0));choose[0][0]=1;for(let n=1;n<=33;n++){choose[n][0]=1;for(let k=1;k<=n;k++)choose[n][k]=choose[n-1][k-1]+choose[n-1][k];}
let st=new Int8Array(33),nn=0,start=Date.now(),leaves=0; const gains=new Uint16Array(33);
let yes=0;
for(let edge=25;edge<33;edge++){if(shard&1<<(edge-25)){st[edge]=1;yes++;}else st[edge]=-1;}
function go(yes,no){
 if(++nn>cap||(nn%2048===0&&Date.now()-start>time*1000)) throw Error("cap");
 const re=13-yes,free=33-yes-no;
 if(re<0||re>free)return 0;
 let best=100, rr=null, need=0,sgn=0, deficit=0, totalGain=0;
 gains.fill(0);
 for(let r of rings){let y=0,n=0;
 for(let e of r){y+=Number(st[e]==1);n+=Number(st[e]==-1);}
 let f=6-y-n,d=3-y; if(d>Math.min(f,re)||y>5||(!n&&free-re===0))return 0;
 if(d>0){let cnt=choose[f][d]; if(cnt<best){best=cnt;rr=r;need=d;sgn=1;}
 deficit+=d;for(let e of r)if(!st[e]){gains[e]++;totalGain++;}}
 if(n===0&&f<best){best=f;rr=r;need=1;sgn=-1;}
 }
 if(deficit){let hist=new Uint8Array(rings.length+1),capGain=0; for(let e=0;e<33;e++)if(!st[e])hist[gains[e]]++;
 for(let j=hist.length-1,k=re;j>0&&k;j--){let z=Math.min(hist[j],k);k-=z;capGain+=z*j;}
 if(capGain<deficit)return 0;}
 if(!rr){leaves++;return choose[free][re];}
 const avail=rr.filter(e=>st[e]===0);let tot=0;
 function part(i,d,y,n){
  if(d===0){tot+=go(y,n);return;}
  if(avail.length-i<d)return;
  let e=avail[i];st[e]=sgn;part(i+1,d-1,y+Number(sgn===1),n+Number(sgn===-1));st[e]=-sgn;part(i+1,d,y+Number(sgn===-1),n+Number(sgn===1));st[e]=0;
 }
 part(0,need,yes,no);return tot;
}
let count=null;try{count=go(yes,8-yes);}catch(e){if(e.message!=="cap")throw e;}
return {id:Number(line.split(" ")[1]),hex:rings.length,bad,count,nodes:nn,leaves,ms:Date.now()-start};
};
let nodes=0,sum=0,deadline=Date.now()+24000;
for(let shard=0;shard<256;shard++){
 let sec=(deadline-Date.now())/1000;if(sec<=0||nodes>=6000000)throw Error("total cap "+shard);
 let r=go(lines[384],shard,Math.min(1600000,6000000-nodes),Math.min(3,sec));
 if(r.id!==384||r.hex!==4||r.bad!==0||r.count===null)throw Error("shard cap or geometry "+shard);
 nodes+=r.nodes;sum+=r.count;console.log(shard+" "+(shard*512)+" "+((shard+1)*512)+" "+r.count);
}
if(sum!==12951616)throw Error("unexpected sum");console.error("seed 384: exact 256 shards "+sum+" masks "+nodes+" nodes");
