"use strict";
function op2(n,q,x){
 const h=5,R=8,N=16,e=n-21-q-x;
 const a=k=>Array.from({length:k},(_,i)=>i),choose=(L,j)=>j===0?[[]]:L.flatMap((u,i)=>choose(L.slice(i+1),j-1).map(S=>[u,...S]));
 const row=[[[0,2,4,6],[1,3,5,7]],...a(4).map(j=>[[8+2*j],[9+2*j]])], O=[...row.flatMap(A=>A[0]),...row.flatMap(A=>A[1])];
 const J=a(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]]));
 const W=new Map(), key=(u,v)=>Math.min(u,v)+"/"+Math.max(u,v);
 J.forEach((A,g)=>A.forEach(([u,v],t)=>W.set(key(u,v),[g,t])));
 const mate=(u,v)=>u<8&&v<8&&Math.abs(u-v)===1||u>=8&&v>=8&&u!==v&&(u>>1)===(v>>1);
 function as(A,i,e,C){return i===A.length?e===0?[C]:[]:a(e+1).flatMap(l=>as(A,i+1,e-l,{...C,[A[i]]:l}));}
 let examined=0,charts=0;const rows=[];
 if(e<3)return {examined,charts,rows};
 for(const oc of choose(a(h),q)){
  const va=a(h).filter(g=>!oc.includes(g));
  for(const arm of oc)for(const r of [0,1])for(const s of [0,1]){
   const uArm=J[arm][r][s],vArm=J[arm][r^1][s]; // uArm damaged witness; vArm anchor of actual absent arm.
   const chi=+(uArm===1||uArm===6);
   for(const fl of choose(va.flatMap(g=>[2*g,2*g+1]),2)){
    const dmg=fl.map(z=>[J[z>>1][z&1][0],J[z>>1][1^(z&1)][1]]), A=[...new Set([uArm,...dmg.flat()])];
    for(const C of as(A,0,e,{})){
     const eligible=A.filter(u=>C[u]>=2||C[u]===1&&u!==1&&u!==6);
     for(let k=0;k<=eligible.length;k++)for(const K of choose(eligible,k)){
      if(k+2+chi<=5)continue;
      const narrow=[];let fail=false;
      for(const u of K.filter(u=>u>=R&&C[u]===1)){
       const failing=[...fl.flatMap((l,j)=>dmg[j].includes(u)?[l>>1]:[]),...(u===uArm?[arm]:[])];
       if(failing.length!==1){fail=true;break;}
       const next=J.findIndex((P,g)=>g!==failing[0]&&P.some(B=>B.includes(u)));
       if(next<0||fl.some(l=>(l>>1)===next)){fail=true;break;}
       if(!oc.includes(next))narrow.push([u,next,J[next].findIndex(B=>B.includes(u))]);
      }
      if(fail||narrow.some(([u,g,t])=>narrow.some(([v,h,s])=>g===h&&s!==t)))continue;
      for(const mask of a(1<<va.length)){
       ++examined;
       const sel=g=>va.includes(g)?(mask>>va.indexOf(g))&1:-1;
       const idle=O.filter(u=>(u>=R||u===1||u===6)&&!C[u]&&J.every((P,g)=>!P.some((V,t)=>V.includes(u)&&(oc.includes(g)||sel(g)===t)))).length;
       let direct=0;
       for(const g of va){
        const D=fl.flatMap((v,j)=>(v>>1)===g?[j]:[]);
        if(D.length===2&&([0,1].some(s=>K.includes(J[g][0][s])&&K.includes(J[g][1][s]))||J[g][sel(g)^1].some(u=>K.includes(u))))++direct;
        if(D.length===1&&dmg[D[0]].some(u=>K.includes(u)&&J[g][sel(g)^1].includes(u)))++direct;
       }
       const raw=k+2+chi-4-idle-direct;
       if(raw<=1)continue;
       ++charts;
       const F=[...A.flatMap(u=>a(C[u]).map(i=>({u,sup:[u],dirs:[-1,1]}))),...va.map(g=>({g,sup:J[g][sel(g)]}))];
       function nom(A,B){
        if(A.g!==undefined)return B.sup.some(v=>J[A.g][sel(A.g)^1].includes(v));
        return A.dirs.some(s=>{
         const v=O[(O.indexOf(A.u)+s+N)%N], z=W.get(key(A.u,v));
         if(!z)return B.sup.some(p=>mate(A.u,p)&&mate(v,p));
         const [g,t]=z;
         if(oc.includes(g))return B.sup.some(p=>J[g][t^1].includes(p));
         return sel(g)!==t&&B.sup.some(p=>J[g][t^1].includes(p));
        });
       }
       const edges=choose(a(F.length),2).filter(([i,j])=>nom(F[i],F[j])&&nom(F[j],F[i]));
       const parent=a(F.length),root=x=>{while(parent[x]!==x)x=parent[x];return x;};for(const [u,v]of edges)parent[root(u)]=root(v);
       const cc=new Set(parent.map(root)).size;
       if(raw>cc)rows.push({oc,arm,uArm,vArm,chi,fl,C,K,mask,raw,cc,edges:edges.map(h=>h.map(i=>F[i].u??"D"+F[i].g))});
      }
     }
    }
   }
  }
 }
 return {examined,charts,rows};
}
function replay(){
 const cases=[[25,1,0,992,0],[26,1,0,14400,26],[26,1,1,992,0],[26,2,0,1312,0]];
 const lines=[];
 for(const [n,q,x,wantExamined,wantCharts] of cases){
  const a=op2(n,q,x);
  if(a.examined!==wantExamined||a.charts!==wantCharts||a.rows.length)throw Error(JSON.stringify({n,q,x,...a}));
  lines.push([n,q,x,n-21-q-x,a.examined,a.charts,a.rows.length].join(" "));
 }
 return ["n q extra-cut-vertices singles enumerated graph-checked positive",...lines].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
