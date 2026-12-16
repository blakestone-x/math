"use strict";
function scan(W){
 let counts={},live=[];
 for(let n of [25,26])for(let R=8;R<=n;R++)for(let h=4;R+2*(h-1)<=n;h++)for(let B=0;B<h;B++){
  const T=h-B-1;
  for(let b=0;b<=B;b++)for(let i=0;i<=B;i++)for(let w of W)for(let q=1;q<=h;q++)for(let f=0;f<=Math.min(h-q,B-b-i-w-1);f++){
   const j=h-q-f, a0=R+2*(h-1)+T;
   for(let x=0;x<=n-a0-2*q-j-i;x++)for(let y=0;y<=n-a0-2*q-j-i-x;y++){
    const a=a0+y,e=n-a-2*q-x-j-i;
    if(e<0)continue;
    const k=Math.min(e,T+2*b+w,Math.floor((e+2*b+w)/2));
    const X=Math.min(w,2*(T+1),q+2*T);
    const S=T===0?w-Math.max(1,X):w-1;
    const L=i===0&&e+j>0?1:i===1&&e===0&&b<2?1+ +(j>0):0;
    const score=k+b+2*i+X+S-(R-4)-L;
    const key=[w,b,i].join(",");
    const t=counts[key]??{rows:0,positive:0};t.rows++;if(score>0)t.positive++;counts[key]=t;
    if(score>0)live.push({n,R,h,B,T,b,i,w,q,f,j,x,y,a,e,k,X,S,L,score});
   }
  }
 }
 return {counts,live};
}
function chart(n,q,x){
 const h=5,R=8,N=16,e=n-21-q-x;
 const ar=k=>Array.from({length:k},(_,i)=>i),choose=(L,j)=>j===0?[[]]:L.flatMap((u,i)=>choose(L.slice(i+1),j-1).map(S=>[u,...S]));
 const row=[[[0,2,4,6],[1,3,5,7]],...ar(4).map(j=>[[8+2*j],[9+2*j]])], O=[...row.flatMap(A=>A[0]),...row.flatMap(A=>A[1])];
 const J=ar(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]]));
 const W=new Map(), key=(u,v)=>Math.min(u,v)+"/"+Math.max(u,v);
 J.forEach((A,g)=>A.forEach(([u,v],t)=>W.set(key(u,v),[g,t])));
 const mate=(u,v)=>u<8&&v<8&&Math.abs(u-v)===1||u>=8&&v>=8&&u!==v&&(u>>1)===(v>>1);
 function as(A,i,e,C){return i===A.length?e===0?[C]:[]:ar(e+1).flatMap(l=>as(A,i+1,e-l,{...C,[A[i]]:l}));}
 const rows=[];let examined=0,graphs=0;
 if(e<3)return {examined,graphs,rows};
 for(const oc of choose(ar(h),q)){
  const va=ar(h).filter(g=>!oc.includes(g));
  for(const arms of choose(oc.flatMap(g=>[0,1].flatMap(s=>[0,1].map(t=>({g,s,t,u:J[g][t^1][s],v:J[g][t][s]})))),2)){
   const dj=new Set(arms.map(z=>z.g)).size;
   const chi=arms.filter(z=>(z.u===1||z.u===6)&&!arms.some(y=>y.g===z.g&&y.s===z.s&&y.t!==z.t)).length;
   const surplus=2-dj+chi;
   for(const v of va)for(const t of [0,1]){
    const vd=[J[v][t][0],J[v][t^1][1]],D=[...new Set([...vd,...arms.map(a=>a.u)])];
    for(const C of as(D,0,e,{})){
     const eligible=D.filter(u=>C[u]>=2||C[u]===1&&u!==1&&u!==6);
     for(let k=0;k<=eligible.length;k++)for(const K of choose(eligible,k)){
      if(k+1+surplus<=5)continue;
      const narrow=[];let fail=false;
      for(const u of K.filter(u=>u>=R&&C[u]===1)){
       const failing=[...arms.filter(a=>a.u===u).map(a=>a.g),...(vd.includes(u)?[v]:[])];
       if(failing.length!==1){fail=true;break;}
       const next=J.findIndex((P,g)=>g!==failing[0]&&P.some(Sh=>Sh.includes(u)));
       if(next<0||next===v){fail=true;break;}
       if(!oc.includes(next))narrow.push([u,next,J[next].findIndex(Sh=>Sh.includes(u))]);
      }
      if(fail||narrow.some(([u,g,t])=>narrow.some(([v,h,s])=>g===h&&s!==t)))continue;
      for(const mask of ar(1<<va.length)){
       ++examined;
       const sel=g=>va.includes(g)?(mask>>va.indexOf(g))&1:-1;
       const idle=O.filter(u=>(u>=8||u===1||u===6)&&!C[u]&&J.every((P,g)=>!P.some((V,t)=>V.includes(u)&&(oc.includes(g)||sel(g)===t)))).length;
       const direct=+vd.some(u=>K.includes(u)&&J[v][sel(v)^1].includes(u));
       const raw=k+1+surplus-4-idle-direct;
       if(raw<=1)continue;
       ++graphs;
       const F=[...D.flatMap(u=>ar(C[u]).map(i=>({u,sup:[u]}))),...va.map(g=>({g,sup:J[g][sel(g)]}))];
       function nom(A,B){
        if(A.g!==undefined)return B.sup.some(v=>J[A.g][sel(A.g)^1].includes(v));
        return [-1,1].some(s=>{
         const v=O[(O.indexOf(A.u)+s+N)%N],z=W.get(key(A.u,v));
         if(!z)return B.sup.some(p=>mate(A.u,p)&&mate(v,p));
         const [g,t]=z;
         if(oc.includes(g))return B.sup.some(p=>J[g][t^1].includes(p));
         return sel(g)!==t&&B.sup.some(p=>J[g][t^1].includes(p));
        });
       }
       const edges=choose(ar(F.length),2).filter(([i,j])=>nom(F[i],F[j])&&nom(F[j],F[i]));
       const par=ar(F.length),root=x=>{while(par[x]!==x)x=par[x];return x;};for(const [u,v]of edges)par[root(u)]=root(v);
       const cc=new Set(par.map(root)).size;
       if(raw>cc)rows.push({oc,arms,chi,surplus,v,t,C,K,mask,raw,cc,edges:edges.map(h=>h.map(i=>F[i].u??"D"+F[i].g))});
      }
     }
    }
   }
  }
 }
 return {examined,graphs,rows};
}
function replay(){
 const {counts,live}=scan([2]);
 let pinRows=0,pinExcess2=0,freeRows=0;
 const set=new Set();
 for(const a of live){
  if(a.i===1&&a.b===0){
   if(a.T!==0||a.e+a.j<=0||a.score>2)throw Error("unexpected pinned row");
   pinRows++;
   if(a.score===2){
    if(a.R!==8||a.h!==5||a.B!==4||a.k!==2||a.f!==0||a.e<2||a.q>2||a.j<3)throw Error("unexpected pinned last row");
    pinExcess2++;
   }
  } else if(a.i===0&&a.b===1){
   if(a.R!==8||a.h!==5||a.B!==4||a.f||a.T||a.e<3)throw Error("unexpected pin-free row");
   freeRows++;
   if(a.y===0)set.add([a.n,a.q,a.x].join(" "));
  } else throw Error("unexpected positive population "+JSON.stringify(a));
 }
 if(pinRows!==16||freeRows!==5)throw Error("coarse totals");
 const cases=[[25,1,0,256,0],[26,1,0,2880,18],[26,1,1,256,0],[26,2,0,416,0]];
 if([...set].sort().join(";")!==cases.map(a=>a.slice(0,3).join(" ")).sort().join(";"))throw Error("actual active counts");
 const report=cases.map(([n,q,x,examined,graphs])=>{
  const r=chart(n,q,x);
  if(r.examined!==examined||r.graphs!==graphs||r.rows.length)throw Error(JSON.stringify({n,q,x,...r}));
  return [n,q,x,r.examined,r.graphs,r.rows.length].join(" ");
 });
 return ["w b i relaxed-populations positive-rows",...Object.entries(counts).sort().map(([key,a])=>[...key.split(","),a.rows,a.positive].join(" ")),
 "old pinned excess-two rows: "+pinExcess2,"n q extra-cut-vertices enumerated graph-checked positive",...report].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
