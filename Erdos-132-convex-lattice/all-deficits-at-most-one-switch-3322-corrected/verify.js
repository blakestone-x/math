"use strict";
function coarse(){
 let counts={},out=[];
 for(let n of [25,26])for(let R=8;R<=n;R++)for(let h=4;R+2*(h-1)<=n;h++)for(let B=0;B<h;B++){
  const T=h-B-1;
  for(let b=0;b<=B;b++)for(let i=0;i<=B;i++)for(let w=0;w<=B;w++)for(let q=w?1:0;q<=h;q++)for(let f=0;f<=Math.min(h-q,B-b-i-w-2);f++){
   const j=h-q-f,a0=R+2*(h-1)+T;
   for(let x=0;x<=n-a0-2*q-j-i&&(q>0||x===0);x++)for(let y=0;y<=n-a0-2*q-j-i-x&&(T>0||y===0);y++){
    const a=a0+y,e=n-a-2*q-x-j-i;
    const k=Math.min(e,T+2*b+w+1,Math.floor((e+2*b+w+2)/2)),u=w?(T===0?w:2*w-1):0;
    const E=e+j,L=i===0?+(E>0):b<2&&(w<2||e===0)?i+ +(E>0)-Math.min(i,i*(i-1)/2):0;
    const excess=k+b+2*i+u+1-(R-4)-L;
    const key=[w,b,i].join(","),s=counts[key]??[0,0,-Infinity];s[0]++;s[1]+=+(excess>0);s[2]=Math.max(s[2],excess);counts[key]=s;
    if(excess>0)out.push({n,R,h,B,T,w,b,i,q,f,j,a,x,y,e,k,u,L,excess});
   }
  }
 }
 return {counts,out};
}
function chart(P){
 const {n,R,h,B,T,w,b,i,q,f,j,x,e}=P;
 const ar=m=>Array.from({length:m},(_,i)=>i),choose=(A,k)=>k===0?[[]]:A.flatMap((u,l)=>choose(A.slice(l+1),k-1).map(S=>[u,...S]));
 const star=R, start=R+(T===1?3:0), N=start+2*B;
 const charts=[];let tested=0,graphs=0;
 for(const flip of T===1?[0,1]:[0])for(const slot of T===1?ar(B+1):[0]){
  const row=[ar(2).map(t=>ar(R).filter(u=>(u&1)===t))];
  const tail=ar(B).map(l=>[[start+2*l],[start+2*l+1]]);
  if(T===1)tail.splice(slot,0,flip?[[star+1],[star,star+2]]:[[star,star+2],[star+1]]);
  row.push(...tail);
  const O=[...row.flatMap(X=>X[0]),...row.flatMap(X=>X[1])];
  const J=ar(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]]));
  const Dmate=(u,v)=>(u<R&&v<R&&Math.abs(u-v)===1)||(T===1&&u>=R&&v>=R&&u<start&&v<start&&Math.abs(u-v)===1)||(u>=start&&v>=start&&u!==v&&((u-start)>>1)===((v-start)>>1));
  const key=(u,v)=>[u,v].sort((a,b)=>a-b).join("/"),W=new Map();
  J.forEach((A,g)=>A.forEach(([u,v],t)=>W.set(key(u,v),[g,t])));
  const strict=u=>u<R&&u>=2&&u<=R-3,longpivot=u=>u===1||u===R-2,ispivot=u=>(T===1&&u===star+1)||longpivot(u),terminal=u=>u>=start||ispivot(u);
  const stars=T===1?[star+1]:[];
  function ass(A,j,l,C){return j===A.length?l===0?[C]:[]:ar(l+1).flatMap(k=>ass(A,j+1,l-k,{...C,[A[j]]:k}));}
  for(const os of choose(ar(h),q)){
   const vac=ar(h).filter(g=>!os.includes(g));
   for(const arms of choose(os.flatMap(g=>[0,1].flatMap(s=>[0,1].map(t=>({g,s,t,u:J[g][t^1][s],v:J[g][t][s]})))),w)){
    const dj=new Set(arms.map(a=>a.g)).size,chi=arms.filter(a=>longpivot(a.u)&&!arms.some(z=>z.g===a.g&&z.s===a.s&&z.t!==a.t)).length;
    const strip=w-dj+chi;
    for(const flags of choose(vac.flatMap(g=>[2*g,2*g+1]),b)){
     const mapped=flags.map(z=>[J[z>>1][z&1][0],J[z>>1][(z&1)^1][1]]);
     for(let sw=0;sw<=R-4;sw++){
      const swd=[sw+1,sw+2].filter(u=>!strict(u));
      const damaged=[...new Set([...swd,...arms.map(a=>a.u),...mapped.flat()])], V=[...new Set([...damaged,...stars])];
      const counts=ass(V,0,e,{});
      for(const C of counts){
       const viable=V.filter(u=>C[u]>0&&(damaged.includes(u)||C[u]>=2));
       for(let k=0;k<=viable.length;k++)for(const K of choose(viable,k)){
        if(k+b+strip+1+2*i-(R-4)<=0)continue;
        const sh=[];let bad=false;
        for(const u of K.filter(u=>C[u]===1)){
         const broken=[...flags.flatMap((a,j)=>mapped[j].includes(u)?[a>>1]:[]),...arms.filter(a=>a.u===u).map(a=>a.g),...(swd.includes(u)?[-1]:[])];
         if((u>=start||longpivot(u))&&broken.length>=2){bad=true;break;}
         if(u>=start&&broken.length===1){
          const other=J.findIndex((Q,g)=>g!==broken[0]&&Q.some(X=>X.includes(u)));
          if(other<0||flags.some(a=>(a>>1)===other)){bad=true;break;}
          if(vac.includes(other))sh.push([u,other,J[other].findIndex(X=>X.includes(u))]);
         }
         if(longpivot(u)&&broken.length===1&&broken[0]===-1){
          const other=J.findIndex(A=>A.some(X=>X.includes(u)));
          if(flags.some(a=>(a>>1)===other)){bad=true;break;}
          if(vac.includes(other))sh.push([u,other,J[other].findIndex(X=>X.includes(u))]);
         }
        }
        if(bad||sh.some(([u,g,t])=>sh.some(([v,h,s])=>g===h&&t!==s)))continue;
        for(const empty of choose(vac,f)){
         const full=vac.filter(g=>!empty.includes(g));
         for(const mask of ar(1<<full.length)){
          ++tested;
          const sel=g=>full.includes(g)?(mask>>full.indexOf(g))&1:-1;
          const idle=O.filter(u=>(u>=start||longpivot(u))&&!C[u]&&J.every((P,g)=>!P.some((X,t)=>X.includes(u)&&(os.includes(g)||sel(g)===t)))).length;
          let direct=0;
          for(const g of vac){
           const d=flags.flatMap((z,j)=>g===(z>>1)?[j]:[]);
           if(d.length===2&&([0,1].some(s=>K.includes(J[g][0][s])&&K.includes(J[g][1][s]))||sel(g)>=0&&J[g][sel(g)^1].some(u=>K.includes(u))))direct++;
           if(d.length===1&&sel(g)>=0&&mapped[d[0]].some(u=>K.includes(u)&&J[g][sel(g)^1].includes(u)))direct++;
          }
          const raw=k+b+strip+1+2*i-(R-4)-idle-direct;
          const E0=e+full.length;
          let pinLinks=0;
          if(i){
           const x=vac.find(g=>flags.filter(z=>(z>>1)===g).length===2);
           if(x!==undefined)pinLinks=empty.includes(x)?Math.min(e,2):1;
           if(w>=2)pinLinks=2;
          }
          if(raw<= +(E0>0)+i-pinLinks)continue;
          ++graphs;
          const F=[...V.flatMap(u=>ar(C[u]).map(() =>({u,sup:[u]}))),...full.map(g=>({g,sup:J[g][sel(g)]}))];
          const nom=(A,B)=>{
           if(A.g!==undefined)return B.sup.some(v=>J[A.g][sel(A.g)^1].includes(v));
           return [-1,1].some(s=>{
            const v=O[(O.indexOf(A.u)+s+N)%N],z=W.get(key(A.u,v));
            if(!z)return B.sup.some(p=>Dmate(A.u,p)&&Dmate(v,p));
            const [g,t]=z;
            return (os.includes(g)||sel(g)!==t)&&B.sup.some(p=>J[g][t^1].includes(p));
           });
          };
          const deleteShort=(A,B)=>B.g!==undefined&&A.u!==undefined&&sh.some(([u,g,t])=>A.u===u&&B.g===g&&sel(g)!==t);
          const edges=choose(ar(F.length),2).filter(([i,j])=>nom(F[i],F[j])&&nom(F[j],F[i])&&!deleteShort(F[i],F[j])&&!deleteShort(F[j],F[i]));
          const par=ar(F.length),root=u=>{while(par[u]!==u)u=par[u];return u;};for(const [u,v]of edges)par[root(u)]=root(v);
          const cc=new Set(par.map(root)).size;
          if(raw>cc+i-pinLinks)charts.push({P,flip,slot,os,arms,flags,sw,C,K,empty,mask,idle,direct,raw,cc,pinLinks,verts:F.map(a=>a.u??("D"+a.g)),Ei:edges,edges:edges.map(o=>o.map(k=>F[k].u??"D"+F[k].g))});
         }
        }
       }
      }
     }
    }
   }
  }
 }
 return {tested,graphs,charts};
}


function replay(){
 const {out}=coarse(), want=[[[25,5,8,0,2,0,0,1,0,3],1568,8,0],[[25,5,8,0,1,1,0,1,0,3],29888,22,0],[[25,5,8,0,0,1,1,0,0,3],23552,0,0],[[25,5,8,0,0,2,0,0,0,4],558784,320,0],[[25,5,8,0,0,2,0,1,0,3],280064,180,0],[[25,6,8,0,0,2,1,0,0,0],21120,0,0],[[26,5,8,1,0,1,0,0,0,4],31168,0,0],[[26,5,8,0,2,0,0,1,0,4],4096,24,0],[[26,5,8,0,2,0,0,1,1,3],1568,8,0],[[26,5,8,0,2,0,0,2,0,3],3584,48,0],[[26,5,8,0,1,1,0,1,0,4],101824,150,0],[[26,5,8,0,1,1,0,1,1,3],29888,22,0],[[26,5,8,0,1,1,0,2,0,3],46016,98,0],[[26,5,8,0,0,1,1,0,0,4],39616,0,0],[[26,5,8,0,0,1,1,1,0,3],47168,0,0],[[26,5,8,0,0,2,0,0,0,5],1362560,1766,2],[[26,5,8,0,0,2,0,1,0,4],892224,1750,2],[[26,5,8,0,0,2,0,1,1,3],280064,180,0],[[26,5,8,0,0,2,0,2,0,3],156528,296,0],[[26,6,8,0,0,2,0,0,0,3],1684224,230,0],[[26,6,8,0,0,2,1,0,0,1],164352,10,0],[[26,6,8,0,0,2,1,1,0,0],43200,0,0],[[26,6,8,0,0,3,0,0,0,2],2497280,480,0],[[26,5,9,0,0,2,0,0,0,4],121536,0,0]];
 const lines=[],flags=[];
 for(const [j,P] of out.entries()){
  const key=[P.n,P.h,P.R,P.T,P.w,P.b,P.i,P.q,P.x,P.e];
  if(P.i&&(P.i!==1||P.w||P.f||P.b<1||P.b>2))throw Error("pin budget");
  if(P.y||P.R<8||P.R>9||P.T>1)throw Error("active order");
  const z=chart(P);
  const line=[key,z.tested,z.graphs,z.charts.length];
  if(JSON.stringify(line)!==JSON.stringify(want[j]))throw Error("row replay "+JSON.stringify(line));
  lines.push([...key,z.tested,z.graphs,z.charts.length].join(" "));
  for(const a of z.charts){
   if(P.n!==26||P.R!==8||P.h!==5||P.T||P.w||P.b!==2||P.i||P.x||a.cc!==1||a.raw!==2||a.empty.length)throw Error("residual scope");
   const tests=[];let pivot,other,kind;
   if(P.q===1){
    const g=a.os[0],left=g===4;
    if(P.e!==4||(!left&&g!==0)||a.sw!==(left?0:4)||a.flags.join(",")!==(left?"6,7":"2,3")||a.mask!==(left?10:5))throw Error("occupied marks");
    pivot=left?1:6;other=left?15:9;kind="intact-arm";
    const hits=a.Ei.flatMap(([i,j],l)=>a.verts[i]===pivot||a.verts[j]===pivot?[l]:[]);
    if(a.C[pivot]!==1||a.C[other]!==1||hits.length!==1||!a.Ei[hits[0]].some(v=>a.verts[v]===other))throw Error("occupied incidence");
    tests.push(hits[0]);
   } else if(P.q===0){
    const left=a.sw===0;
    if(P.e!==5||(!left&&a.sw!==4)||a.flags.join(",")!==(left?"0,1":"8,9")||a.mask!==21)throw Error("vacant marks");
    pivot=left?1:6;other=left?"D4":"D0";kind="double-cap";
    const hits=a.Ei.flatMap(([i,j],l)=>a.verts[i]===pivot||a.verts[j]===pivot?[l]:[]);
    const atPivot=a.verts.flatMap((v,k)=>v===pivot?[k]:[]);
    if(a.C[pivot]!==2||hits.length!==2||atPivot.length!==2||
       !atPivot.every(v=>hits.filter(l=>a.Ei[l].includes(v)).length===1)||
       !hits.every(l=>a.Ei[l].some(z=>a.verts[z]===other)))throw Error("double sole neighbor");
    tests.push(...hits);
   } else throw Error("unexpected q");
   let min=Infinity;
   for(const dropped of tests){
    const par=a.verts.map((_,j)=>j),root=t=>{while(par[t]!==t)t=par[t];return t;};
    for(const [l,[i,j]] of a.Ei.entries())if(l!==dropped)par[root(i)]=root(j);
    const cc=new Set(par.map(root)).size;min=Math.min(min,cc);
   }
   if(min!==2||a.raw>min)throw Error("final residual");
   flags.push([P.q,pivot,other,kind,min].join(" "));
  }
 }
 if(lines.length!==24||flags.length!==4)throw Error("scope");
 return ["n h R T w b i q x singles layouts graph-checked relaxed-positive",...lines,
 "q pivot other-support-or-double exclusion min-components",...flags].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
