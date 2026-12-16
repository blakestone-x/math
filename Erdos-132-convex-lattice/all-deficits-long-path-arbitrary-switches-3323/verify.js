"use strict";
function scan(){
 const out=[];
 for(let s=2;s<=4;s++)for(let n of [25,26])for(let l=8;l<=n;l++)for(let h=4;l+2*(h-1)<=n;h++)for(let B=0;B<h;B++){
  const T=h-B-1;
  for(let b=0;b<=B;b++)for(let w=0;w<=B;w++)for(let i=0;i<=B;i++)for(let q=w?1:0;q<=h;q++)for(let f=0;f<=Math.min(h-q,B-s-b-w-i-1);f++){
   const j=h-q-f,a0=l+2*(h-1)+T;
   for(let x=0;x<=n-a0-2*q-j-i&&(q>0||x===0);x++)for(let y=0;y<=n-a0-2*q-j-i-x&&(T>0||y===0);y++){
    const e=n-a0-y-2*q-x-j-i,k=Math.min(e,T+s+2*b+w,Math.floor((e+2*s+2*b+w)/2)),U=w?(T===0?w:2*w-1):0,r=Math.min(e,s-1),C=(j>0||e>r)?1:0;
    const pinlinks=i===0||b<2&&(w<2||e===0)?0:i===1?Math.min(e+j,2):2*Math.min(e+j,2);
    const L=C+i-pinlinks-Math.min(i,i*(i-1)/2);
    const score=k+b+s+2*i+U-(l-4)-L;
    if(score>0)out.push({n,l,h,B,T,s,w,b,i,q,f,j,x,y,e,k,U,L,score});
   }
  }
 }
 return out;
}

function chart(P){
 const {n,l:R,h,B,T,s,w,b,i,q,f,j,x,e}=P;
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
    const dj=new Set(arms.map(a=>a.g)).size,capArms=arms.filter(a=>longpivot(a.u)&&!arms.some(z=>z.g===a.g&&z.s===a.s&&z.t!==a.t));
    for(const flags of choose(vac.flatMap(g=>[2*g,2*g+1]),b)){
     const mapped=flags.map(z=>[J[z>>1][z&1][0],J[z>>1][(z&1)^1][1]]);
     for(const sw of choose(ar(R-3),s)){
      const swd=[...new Set(sw.flatMap(m=>[m+1,m+2]))].filter(u=>!strict(u)||sw.includes(u-2)&&sw.includes(u-1));
      const chi=capArms.filter(a=>!sw.includes(a.u===1?0:R-4)).length,strip=w-dj+chi;
      const damaged=[...new Set([...swd,...arms.map(a=>a.u),...mapped.flat()])], V=[...new Set([...damaged,...stars])];
      const counts=ass(V,0,e,{});
      for(const C of counts){
       const viable=V.filter(u=>C[u]>0&&(damaged.includes(u)||C[u]>=2));
       for(let k=0;k<=viable.length;k++)for(const K of choose(viable,k)){
        const ri=swd.filter(u=>strict(u)&&C[u]>0).length;
        if(k+b+strip+s+ri+2*i-(R-4)<=0)continue;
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
          const raw=k+b+strip+s+ri+2*i-(R-4)-idle-direct;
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
            return (os.includes(g)?arms.some(z=>z.g===g&&z.v===A.u):sel(g)!==t)&&B.sup.some(p=>J[g][t^1].includes(p));
           });
          };
          const deleteShort=(A,B)=>B.g!==undefined&&A.u!==undefined&&sh.some(([u,g,t])=>A.u===u&&B.g===g&&sel(g)!==t);
          const edges=choose(ar(F.length),2).filter(([i,j])=>!(F[i].u!==undefined&&strict(F[i].u))&&!(F[j].u!==undefined&&strict(F[j].u))&&nom(F[i],F[j])&&nom(F[j],F[i])&&!deleteShort(F[i],F[j])&&!deleteShort(F[j],F[i]));
          const par=ar(F.length),root=u=>{while(par[u]!==u)u=par[u];return u;};for(const [u,v]of edges)par[root(u)]=root(v);
          const cc=new Set(par.map(root)).size;
          if(raw>cc+i-pinLinks)charts.push({P,flip,slot,os,arms,flags,sw,C,K,empty,mask,idle,direct,raw,cc,pinLinks,verts:F.map(o=>o.u??("D"+o.g)),Ei:edges,edges:edges.map(o=>o.map(k=>F[k].u??"D"+F[k].g))});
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
function capacity(row){
 const V=row.verts,E=row.Ei,G=[];
 const vCenter=x=>typeof x==="number";
 for(let u=0;u<V.length;u++){
  const val=V[u];
  if(!vCenter(val)){
   const T=new Map();
   E.forEach(([a,b],j)=>{let z=a===u?b:b===u?a:-1;if(z<0||!vCenter(V[z]))return;let l=T.get(V[z])??[];l.push(j);T.set(V[z],l);});
   for(let l of T.values())if(l.length>1)G.push(l);
  }else if((val===0||val===row.P.l-1)&&row.C[val]===1&&row.K.includes(val)){
   const mate=val===0?1:row.P.l-2;
   const l=E.flatMap(([a,b],j)=>(a===u&&V[b]===mate||b===u&&V[a]===mate)?[j]:[]);
   if(l.length>1)G.push(l);
  }
 }
 if(new Set(G.flat()).size!==G.flat().length)throw Error("overlapping capacity groups");
 let min=Infinity,choices=0;
 function next(j,A){
  if(j<G.length){for(let k of G[j])next(j+1,[...A,k]);return;}
  const drop=new Set(G.flat());for(let k of A)drop.delete(k);
  const par=V.map((_,j)=>j),root=u=>{while(par[u]!==u)u=par[u];return u;};
  for(let [j,[a,b]] of E.entries())if(!drop.has(j))par[root(a)]=root(b);
  ++choices;min=Math.min(min,new Set(par.map(root)).size);
 }
 next(0,[]);
 return [row.P.s,row.P.q,row.sw.join(",")||"-",row.flags.join(",")||"-",row.raw,row.cc,G.length,choices,min];
}

function replay(){
 const out=scan(), W=[[[2,25,5,8,1,0,3,1,0],7264,110,0],[[2,25,5,8,0,0,4,0,1],142400,1604,0],[[2,25,5,8,1,0,3,0,1],121344,2324,0],[[2,26,5,8,1,0,4,1,0],15136,308,0],[[2,26,5,8,1,1,3,1,0],7264,110,0],[[2,26,5,8,2,0,3,1,0],14576,602,0],[[2,26,5,8,0,0,5,0,1],274560,4324,4],[[2,26,5,8,1,0,4,0,1],285440,9048,2],[[2,26,5,8,1,1,3,0,1],121344,2324,0],[[2,26,5,8,2,0,3,0,1],91296,4446,0],[[2,26,6,8,0,0,3,0,1],445056,180,0],[[2,26,6,8,0,0,2,0,2],1313472,5398,0],[[2,26,5,9,0,0,4,0,1],58176,106,0],[[3,25,5,8,0,0,4,0,0],8160,381,0],[[3,25,5,8,1,0,3,0,0],11520,1036,0],[[3,26,5,8,0,0,5,0,0],12672,720,2],[[3,26,5,8,1,0,4,0,0],20400,2469,2],[[3,26,5,8,1,1,3,0,0],11520,1036,0],[[3,26,5,8,2,0,3,0,0],11520,2172,0],[[3,26,6,8,0,0,3,0,0],27648,46,0],[[3,26,6,8,0,0,2,0,1],228480,3222,0],[[4,26,6,8,0,0,2,0,0],9536,357,0]], K=[[2,0,"0,4","1",2,1,3,8,3],[2,0,"3,4","1",3,2,2,4,3],[2,0,"0,1","8",3,2,2,4,3],[2,0,"0,4","8",2,1,3,8,3],[2,1,"0,1","8",3,2,2,4,3],[2,1,"3,4","1",3,2,2,4,3],[3,0,"0,1,4","-",3,2,2,4,4],[3,0,"0,3,4","-",3,2,2,4,4],[3,1,"0,1,2","-",4,3,1,2,4],[3,1,"2,3,4","-",4,3,1,2,4]];
 const lines=[],last=[];
 for(const [j,p] of out.entries()){
  if(p.i||p.T||p.y||(p.l!==8&&p.l!==9))throw Error("population scope");
  const z=chart(p),r=[[p.s,p.n,p.h,p.l,p.q,p.x,p.e,p.w,p.b],z.tested,z.graphs,z.charts.length];
  if(JSON.stringify(r)!==JSON.stringify(W[j]))throw Error("population or graph replay "+JSON.stringify(r));
  lines.push([...r[0],...r.slice(1)].join(" "));
  for(const w of z.charts){
   const c=capacity(w);
   if(c[8]<w.raw||JSON.stringify(c)!==JSON.stringify(K[last.length]))throw Error("capacity replay "+JSON.stringify(c));
   last.push(c.join(" "));
  }
 }
 if(lines.length!==22||last.length!==10)throw Error("wrong coverage");
 return ["s n h R q x e w b layouts graph-checked relaxed-positive",...lines,
 "s q missing-switch-indices missing-vacant-flags required-components relaxed-components capacity-groups choices minimum-components",...last].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
