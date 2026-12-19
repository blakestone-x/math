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
  const p=pins.find(p=>p.j===j&&p.t===t);if(p)ans.push(ids.get(p.id));
 }
 return ans;
}
const templates=[
 [4,3,[[0,1,2],[1,1,1],[2,1,1]],4],
 [3,4,[[0,1,2],[1,2,2],[1,1,1],[2,1,1],[0,3,3]],4],
 [3,4,[[0,1,1],[1,2,2],[2,3,3]],4],
 [3,3,[[0,1,2],[2,2,1],[1,2,2],[1,1,1]],4],
 [2,3,[[0,2,1],[1,1,2],[0,1,1]],6]
];
let originalCases=0,reducedCases=0,feasibleCases=0,outputs=0,fixtureCount=0,decoded=0;
for(const [k,r,triples,mmax] of templates){
 const pins=triples.map(([j,t,h],i)=>({j,t,h,id:i,order:-i}));
 const hOff=new Set(pins.filter(p=>p.t!==p.h).map(p=>p.h));
 const kept=pins.filter(p=>hOff.has(p.h));
 const hidden=pins.filter(p=>!hOff.has(p.h));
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
   for(let j=0;j<k;j++){
    for(const p of kept.filter(p=>p.j===j&&p.h!==p.t).sort((p,q)=>p.t-q.t))roster.push(p);
    if(j<k-1)roster.push(null);
   }
   const ds=[];for(let i=0;i+1<ans.length;i++)if(ans[i]>ans[i+1])ds.push(i);
   if(ds.length!==roster.length)throw Error("roster length mismatch");
   const recovered=new Map();
   for(let i=0;i<ds.length;i++)if(roster[i]){
    const p=roster[i];recovered.set(p.id,ans[ds[i]+(p.h<p.t?1:0)]);
   }
   const rankOrder=kept.slice().sort((p,q)=>p.h-q.h||p.order-q.order);
   for(const p of kept.filter(p=>p.h===p.t)){
    const ref=kept.find(q=>q.h===p.h&&q.t!==q.h);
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
