"use strict";
function run(n,R,h,b,i,f,q,x=0){
 const ar=k=>[...Array(k).keys()],choose=(A,k)=>!k?[[]]:A.flatMap((x,j)=>choose(A.slice(j+1),k-1).map(c=>[x,...c])), N=R+2*(h-1), e=n-N-2*q-(h-q-f)-i-x;
 const row=[ar(2).map(t=>ar(R).filter(x=>x%2===t)),...ar(h-1).map(j=>[[R+2*j],[R+2*j+1]])],J=ar(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]])),O=ar(N);
 function as(A,i,l,C){return i===A.length?(!l?[C]:[]):ar(l+1).flatMap(k=>as(A,i+1,l-k,{...C,[A[i]]:k}));}
 let left=0,ex,max=-99,rows=[];
 if(e<0)return {e,left};
 for(const oc of choose(ar(h),q))for(let nons=(x>0?1:0);nons<=Math.min(q,x);nons++)for(const non of choose(oc,nons)){let vac=ar(h).filter(g=>!oc.includes(g));for(const fl of choose(vac.flatMap(g=>[g*2,g*2+1]),b)){
 const damage=fl.map(x=>[J[x>>1][x&1][0],J[x>>1][1^(x&1)][1]]),A=[...new Set(damage.flat())];
 for(const C of as(A,0,e,{})){let vi=A.filter(u=>C[u]>=2||C[u]===1&&u!==1&&u!==R-2);
 for(let k=0;k<=vi.length;k++)for(const K of choose(vi,k)){if(k+b+2*i<=R-4)continue;let short=[],occ=new Set(),fail=false;
 for(const u of K.filter(u=>u>=R&&C[u]===1)){const a=fl.filter((_,j)=>damage[j].includes(u));if(a.length!==1){fail=true;break;}let g=J.findIndex((P,j)=>j!==(a[0]>>1)&&P.some(x=>x.includes(u)));if(oc.includes(g)){if(!non.includes(g))occ.add(g);continue;}if(fl.some(x=>x>>1===g)){fail=true;break;}short.push([g,J[g].findIndex(x=>x.includes(u))]);}
 if(fail||short.some(([g,t])=>short.some(([r,w])=>r===g&&w!==t)))continue;
 for(const empty of choose(vac,f)){const full=vac.filter(g=>!empty.includes(g));for(const mask of ar(1<<full.length)){const sel=g=>full.includes(g)?(mask>>full.indexOf(g))&1:-1;
 const idle=O.filter(u=>(u>=R||u===1||u===R-2)&&!C[u]&&J.every((P,g)=>!P.some((A,t)=>A.includes(u)&&(oc.includes(g)||sel(g)===t)))).length;
 let direct=0;for(const g of vac){const f=fl.flatMap((x,j)=>x>>1===g?[j]:[]); if(f.length===2&&([0,1].some(j=>K.includes(J[g][0][j])&&K.includes(J[g][1][j]))||sel(g)>=0&&J[g][sel(g)^1].some(u=>K.includes(u))))direct++;if(f.length===1&&sel(g)>=0&&damage[f[0]].some(u=>K.includes(u)&&J[g][sel(g)^1].includes(u)))direct++;}
 let reb=0, graph;
 const dj=vac.find(g=>fl.filter(x=>x>>1===g).length===2);
 if(dj===undefined&&e+full.length>0)reb=1+i-Math.min(i,i*(i-1)/2);
 else if(dj!==undefined&&i===1){
   const order=[...row.flatMap(A=>A[0]),...row.flatMap(A=>A[1])];
   const wedge=new Map(),key=(a,b)=>Math.min(a,b)+"/"+Math.max(a,b);
   J.forEach((A,g)=>A.forEach(([a,b],t)=>wedge.set(key(a,b),[g,t])));
   const comdiam=(a,b)=>(a<R&&b<R&&Math.abs(a-b)===1)||(a>=R&&b>=R&&a!==b&&((a-R)>>1)===((b-R)>>1));
   const F=[...A.flatMap(u=>ar(C[u]).map(l=>({u,sup:[u],dirs:C[u]===1?[-1,1]:l===0?[-1]:l===C[u]-1?[1]:[]}))),...full.map(g=>({g,sup:J[g][sel(g)]}))];
   const nom=(a,b)=>{
     if(a.g!==undefined)return b.sup.some(p=>J[a.g][sel(a.g)^1].includes(p));
     return a.dirs.some(s=>{
       const v=order[(order.indexOf(a.u)+s+N)%N],z=wedge.get(key(a.u,v));
       if(!z)return b.sup.some(p=>comdiam(a.u,p)&&comdiam(v,p));
       const [g,t]=z;
       return !oc.includes(g)&&sel(g)!==t&&b.sup.some(p=>J[g][t^1].includes(p));
     });
   };
   const bad=(a,b)=>a.u!==undefined&&b.g!==undefined&&short.some(([g,t])=>g===b.g&&sel(g)!==t&&J[g][t].includes(a.u)&&K.includes(a.u)&&C[a.u]===1);
   const adj=F.map((_,u)=>u),root=t=>{while(adj[t]!==t)t=adj[t];return t;};
   const edges=choose(ar(F.length),2).filter(([u,v])=>nom(F[u],F[v])&&nom(F[v],F[u])&&!bad(F[u],F[v])&&!bad(F[v],F[u]));
   for(const [u,v] of edges)adj[root(u)]=root(v);
   const comp=new Set(adj.map(root)).size;
   graph={F,edges,comp};
   reb=Math.max(0,comp+1-(empty.includes(dj)?e:1));
 }
 else if(dj!==undefined&&i===2&&e===0&&!empty.includes(dj))reb=1;
 const allowance=k+b+2*i-(R-4)-idle-occ.size-direct-reb-nons;if(allowance>0){left++;rows.push({oc,fl,C,K,empty,mask,allowance,graph,J});if(allowance>max){max=allowance;ex={oc,fl,C,K,empty,mask,J,allowance};}}
 }}
 }
 }}
 }
 return {e,left,max,ex,rows};
}

function replay(){
 const result=[], live=[], check=(ok,msg)=>{if(!ok)throw Error(msg);};
 for(const h of [5,6])for(const n of [25,26]){
  let tested=0, admitted=0;
  for(let b=1;b<=h-3;b++)for(let i=1;i<=h-2-b;i++)
  for(let f=0;f<=h-2-b-i;f++)for(let q=0;q+f<=h;q++){
   const N=8+2*(h-1), maxX=n-N-h-q+f-i;
   for(let x=0;x<=maxX&&(q>0||x===0);x++){
    const e=maxX-x;
    if(Math.min(e,2*b,Math.floor((e+2*b)/2))+b+2*i-4-(x>0?1:0)<=0)continue;
    ++tested;
    const r=run(n,8,h,b,i,f,q,x);check(r.e===e,"population");
    admitted+=r.left;
    for(const z of r.rows){
     check(n===26&&h===5&&b===2&&i===1&&f===0&&q===0&&x===0&&e===4&&z.allowance===1,"new residual budget");
     const g=z.fl[0]>>1;
     check(g>=1&&g<=3&&z.fl.join(",")===[2*g,2*g+1].join(",")&&z.mask===10&&z.graph.comp===1,"residual roster");
     const sel=(z.mask>>g)&1, side=z.J[g][sel], opp=z.J[g][sel^1];
     check(side.every(u=>z.K.includes(u))&&z.K.length===2&&[...side,...opp].every(u=>z.C[u]===1),"wrong residual singles");
     const key=(a,b)=>[a,b].sort().join("/");
     const target=Array.from({length:h-1},(_,u)=>key("D"+u,"D"+(u+1)));
     for(const u of opp){
      const v=side.find(v=>((u-8)>>1)===((v-8)>>1));
      check(v!==undefined,"actual mate");
      target.push(key("D"+g,"S"+u),key("S"+u,"S"+v));
     }
     const names=z.graph.F.map(a=>a.g===undefined?"S"+a.u:"D"+a.g);
     const actual=z.graph.edges.map(([u,v])=>key(names[u],names[v]));
     check(actual.sort().join(";")===target.sort().join(";"),"residual graph");
     live.push(g);
    }
   }
  }
  result.push([n,h,tested,admitted].join(" "));
 }
 check(live.sort().join(",")==="1,2,3","residual index set");
 return ["n h retained-coarse-budgets relaxed-positive-rows",...result,"n=26, h=5, R=8: doubly missing jump indices after all relaxed guards = "+live.join(", "),"All three checked residual graphs are trees of the asserted type."].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
