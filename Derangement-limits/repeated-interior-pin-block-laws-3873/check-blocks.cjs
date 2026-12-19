function* words(m,k,w=[]){if(w.length===m){yield w.slice();return;}for(let j=0;j<k;j++){w.push(j);yield*words(m,k,w);w.pop();}}
function* cuts(m,d,a=[]){if(a.length===d){yield [0,...a,m];return;}for(let i=a.at(-1)??0;i<=m;i++){a.push(i);yield*cuts(m,d,a);a.pop();}}
function output(w,a,k,r,pins){
 const vals=new Array(w.length);let q=0;
 const ids=new Map();
 for(let i=0;i<=w.length;i++){
  for(const p of pins.filter(p=>a[p.h]===i).sort((p,q)=>p.h-q.h||p.order-q.order))ids.set(p.id,++q);
  if(i<w.length) vals[i]=++q;
 }
 const ans=[];
 for(let j=0;j<k;j++)for(let t=1;t<=r;t++){
  for(let i=a[t-1];i<a[t];i++)if(w[i]===j)ans.push(vals[i]);
  for(const p of pins.filter(p=>p.j===j&&p.t===t))ans.push(ids.get(p.id));
 }
 return ans;
}
const templates=[
 [2,3,[[0,1,2,3],[0,1,1,0],[0,1,2,2],[1,1,1,1],[1,1,1,2],[1,1,1,3]],8],
 [2,3,[[0,1,2,0],[0,1,2,3],[1,2,2,1],[1,2,2,2]],8],
 [2,3,[[0,1,1,3],[0,1,1,1],[1,1,1,0],[1,1,1,2]],8],
 [2,2,[[0,1,1,0],[1,1,1,1],[0,1,1,2],[1,1,1,3]],8],
 [3,2,[[0,1,1,3],[0,1,1,2],[1,1,1,0],[1,1,1,1],[2,1,1,5],[2,1,1,4]],6],
 [3,3,[[0,1,2,0],[0,1,2,3],[1,1,1,0],[1,1,1,1],[2,1,1,2]],7]
];
let originalCases=0,reducedCases=0,feasibleCases=0,outputs=0,fixtureCount=0,decoded=0;
for(const [k,r,triples,mmax] of templates){
 const pins=triples.map(([j,t,h,order],i)=>({j,t,h,id:i,order}));
 const blocks=Array.from({length:k},(_,j)=>Array.from({length:r-1},(_,i)=>pins.filter(p=>p.j===j&&p.t===i+1)));
 const off=block=>{
   if(!block.length)return [];
   const t=block[0].t,ds=[];
   if(block[0].h<t)ds.push(0);
   for(let z=1;z<block.length;z++)if(block[z-1].h>block[z].h||block[z-1].h===block[z].h&&block[z-1].order>block[z].order)ds.push(z);
   if(block.at(-1).h>t)ds.push(block.length);
   return ds;
 };
 const vis=blocks.flat().filter(B=>off(B).length);
 const vSet=new Set(vis.flat()),vLevels=new Set(vis.flat().map(p=>p.h));
 const kept=pins.filter(p=>vSet.has(p)||vLevels.has(p.h));
 const hidden=pins.filter(p=>!kept.includes(p));
 for(let m=0;m<=mmax;m++){
  let old=new Set(),now=new Set(),good=new Map();
  for(const w of words(m,k))for(const a of cuts(m,r-1)){
   ++originalCases;old.add(output(w,a,k,r,pins).join(","));
  }
  for(const w of words(m+hidden.length,k))for(const a of cuts(w.length,r-1)){
   ++reducedCases;
   if(!Array.from({length:r-1},(_,h)=>h+1).every(h=>{
    const C=hidden.filter(p=>p.h===h).sort((p,q)=>p.order-q.order).map(p=>p.j);
    return C.length<=a[h]-a[h-1]&&C.every((j,i)=>w[a[h]-C.length+i]===j);
   }))continue;
   ++feasibleCases;
   const ans=output(w,a,k,r,kept),out=ans.join(",");
   now.add(out);
   if(!Array.from({length:r},(_,i)=>i+1).every(h=>Array.from({length:k},(_,j)=>j).every(j=>w.slice(a[h-1],a[h]).includes(j))))continue;
   const roster=[];
   for(let j=0;j<k;j++){for(const B of blocks[j])for(const e of off(B))roster.push([B,e]);if(j<k-1)roster.push(null);}
   const ds=[];for(let i=0;i+1<ans.length;i++)if(ans[i]>ans[i+1])ds.push(i);
   if(ds.length!==roster.length)throw Error("roster length mismatch");
   const recovered=new Map();
   for(let i=0;i<ds.length;i++)if(roster[i]){
      const [B,e]=roster[i],start=ds[i]-e+1;
      for(let z=0;z<B.length;z++){
        const p=B[z],v=ans[start+z];
        if(recovered.has(p.id)&&recovered.get(p.id)!==v)throw Error("inconsistent block recovery");
        recovered.set(p.id,v);
      }
   }
   const rankOrder=kept.slice().sort((p,q)=>p.h-q.h||p.order-q.order);
   for(const p of kept.filter(p=>!vSet.has(p))){
    const ref=kept.find(q=>q.h===p.h&&vSet.has(q));
    recovered.set(p.id,recovered.get(ref.id)+rankOrder.indexOf(p)-rankOrder.indexOf(ref));
   }
   const active=ans.filter(x=>![...recovered.values()].includes(x));
   const fromValue=new Map();let stage=0;
   for(let i=0;i<active.length;i++){if(i&&active[i-1]>active[i])stage++;fromValue.set(active[i],stage);}
   const rec=[...fromValue.keys()].sort((a,b)=>a-b).map(z=>fromValue.get(z));
   if(rec.join(",")!==w.join(","))throw Error("word decode mismatch");
   const S=Array.from({length:r-1},(_,i)=>kept.some(p=>p.h===i+1)?Array.from({length:k},(_,j)=>j):kept.filter(p=>p.t===i+1).map(p=>p.j));
   const c=S.map((S,i)=>{let x=a[i+1];while(x>0&&!S.includes(w[x-1]))x--;return x;});
   const decode=w.join(",")+"|"+c.join(",");
   if(good.has(out)&&good.get(out)!==decode)throw Error("good output ambiguity");
   good.set(out,decode);++decoded;
  }
  if(old.size!==now.size||[...old].some(z=>!now.has(z)))throw Error("bad absorption equivalence");
  ++fixtureCount;outputs+=old.size;
 }
}
console.log({fixtureCount,originalCases,reducedCases,feasibleCases,outputs,decoded});

{
const abs=x=>x<0n?-x:x;
function G(a,b){return b?G(b,a%b):abs(a)}
function R(a,b=1n){const d=G(a,b)*(b<0n?-1n:1n);return [a/d,b/d]}
const sub=([a,b],[c,d])=>R(a*d-b*c,b*d);
const mul=([a,b],[c,d])=>R(a*c,b*d);
const div=([a,b],[c,d])=>R(a*d,b*c);
let comparisons=0,bordered=0;
for(let k=2;k<=5;k++)for(let s=1;s<k;s++)for(let len=1;len<=5;len++)for(const a of words(len,k-s)){
 const C=a.join(""), borders=Array.from({length:len},(_,i)=>i+1).filter(b=>C.slice(0,b)===C.slice(-b));
 if(borders.length>1)bordered++;
 const A=Array.from({length:len},(_,i)=>Array.from({length:len+1},(_,j)=>R(BigInt(i===j?k:0))));
 for(let i=0;i<len;i++)for(let j=0;j<k-s;j++){
  const t=C.slice(0,i)+j;
  let b=Math.min(len,t.length);
  while(b&&!t.endsWith(C.slice(0,b)))b--;
  if(b===len) A[i][len]=sub(A[i][len],R(-1n));
  else A[i][b]=sub(A[i][b],R(1n));
 }
 for(let i=0;i<len;i++){
  if(!A[i][i][0])throw Error("singular");
  const p=A[i][i];
  for(let j=i;j<=len;j++) A[i][j]=div(A[i][j],p);
  for(let h=0;h<len;h++)if(h!==i){
    const q=A[h][i];
    for(let j=i;j<=len;j++) A[h][j]=sub(A[h][j],mul(q,A[i][j]));
  }
 }
 const target=1n+BigInt(s)*borders.reduce((sum,b)=>sum+BigInt(k)**BigInt(b-1),0n);
 if(A[0][len][0]!==1n||A[0][len][1]!==target)throw Error("automaton differs");
 comparisons++;
}
console.log({automatonComparisons:comparisons,bordered});
}