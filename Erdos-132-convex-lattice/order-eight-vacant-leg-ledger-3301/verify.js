"use strict";
const ar=n=>Array.from({length:n},(_,i)=>i);
const choose=(A,k)=>k===0?[[]]:A.flatMap((x,i)=>choose(A.slice(i+1),k-1).map(L=>[x,...L]));
function distributions(k,e){
 return k===0?(e===0?[[]]:[]):[1,2].flatMap(x=>distributions(k-1,e-x).map(L=>[x,...L]));
}
function chart(n,h,B,b,q,f){
 const N=h===6?18:(B===4?16:17),e=n-N-2*q-(h-q-f),k=h===6?e:4;
 const pathsStar=B===h-1?[[0,0]]:ar(h-1).flatMap(g=>[[g+1,0],[g+1,1]]);
 let tried=0, connected=0;
 for(const [star,orient] of pathsStar){
  let z=0;const P=ar(h).map(g=>ar(g===0?8:g===star?3:2).map(_=>z++));
  if(z!==N)throw Error("active size");
  const row=P.map((L,g)=>[0,1].map(r=>L.filter((_,i)=>((i&1)^(g===star?orient:0))===r)));
  const ring=[...row.flatMap(A=>A[0]),...row.flatMap(A=>A[1])];
  const J=ar(h).map(g=>[0,1].map(t=>[row[g][t].at(-1),row[(g+1)%h][g===h-1?t^1:t][0]]));
  const key=(u,v)=>Math.min(u,v)+"/"+Math.max(u,v), ordinary=new Map();
  J.forEach((A,g)=>A.forEach(([u,v],t)=>ordinary.set(key(u,v),[g,t])));
  const comp=u=>P.findIndex(A=>A.includes(u)), bare=u=>P[comp(u)].length===2;
  const diam=(u,v)=>comp(u)===comp(v)&&Math.abs(u-v)===1;
  const pivot=star?P[star][1]:-1;
  const next=(u,s)=>ring[(ring.indexOf(u)+s+N)%N];
  for(const oc of choose(ar(h),q)){
   const vac=ar(h).filter(g=>!oc.includes(g));
   for(const flags of choose(vac.flatMap(g=>[2*g,2*g+1]),b)){
    const damage=flags.map(x=>[J[x>>1][x&1][0],J[x>>1][(x&1)^1][1]]);
    for(const C of choose([...new Set(damage.flat())],k))for(const amounts of distributions(k,e)){
     const c=u=>amounts[C.indexOf(u)]??0;
     if((c(1)===1)||(c(6)===1))continue;
     if(vac.some(g=>flags.includes(2*g)&&flags.includes(2*g+1)&&J[g].flat().every(u=>c(u)>0)))continue;
     const short=[], satBare=C.filter(u=>bare(u)&&c(u)===1);
     let fail=false;
     for(const u of satBare){
      const m=flags.filter((_,i)=>damage[i].includes(u));
      if(m.length!==1){fail=true;break;}
      const g=J.findIndex((A,i)=>i!==(m[0]>>1)&&A.some(R=>R.includes(u)));
      if(g<0){fail=true;break;}
      if(oc.includes(g))continue;
      if(flags.some(x=>(x>>1)===g)){fail=true;break;}
      short.push([u,g,J[g].findIndex(R=>R.includes(u))]);
     }
     if(fail||short.some(([_,g,t])=>short.some(([_,h,s])=>g===h&&t!==s)))continue;
     for(const empty of choose(vac,f)){
      const full=vac.filter(g=>!empty.includes(g));
      for(const w of ar(1<<full.length)){
       const sel=g=>full.includes(g)?((w>>full.indexOf(g))&1):-1;
       const jumps=u=>J.flatMap((A,g)=>A.flatMap((R,t)=>R.includes(u)?[[g,t]]:[]));
       if(ring.some(u=>(bare(u)||u===1||u===6||u===pivot)&&!c(u)&&jumps(u).every(([g,t])=>!oc.includes(g)&&sel(g)!==t)))continue;
       tried++;
       const F=[...C.flatMap(u=>ar(c(u)).map(i=>({u,sup:[u],s:c(u)===1?[-1,1]:i===0?[-1]:[1]}))),...full.map(g=>({g,sup:J[g][sel(g)]}))];
       function nom(a,b){
        if(a.g!==undefined)return b.sup.some(p=>J[a.g][sel(a.g)^1].includes(p));
        return a.s.some(s=>{
         const v=next(a.u,s),z=ordinary.get(key(a.u,v));
         if(!z)return b.sup.some(p=>diam(a.u,p)&&diam(v,p));
         const [g,t]=z;
         return !oc.includes(g)&&sel(g)!==t&&b.sup.some(p=>J[g][t^1].includes(p));
        });
       }
       const bad=(a,b)=>a.u!==undefined&&b.g!==undefined&&short.some(([u,g,t])=>u===a.u&&g===b.g&&sel(g)!==t);
       const E=choose(ar(F.length),2).filter(([i,j])=>nom(F[i],F[j])&&nom(F[j],F[i])&&!bad(F[i],F[j])&&!bad(F[j],F[i]));
       const seen=new Set([0]);for(const v of seen)for(const [i,j]of E){if(i===v)seen.add(j);else if(j===v)seen.add(i);}
       if(seen.size===F.length)connected++;
      }
     }
    }
   }
  }
 }
 return [n,h,B,b,q,f,e,tried,connected];
}
function replay(){
 const args=[[25,5,4,2,0,0],[25,5,4,2,0,1],[25,5,4,2,1,1],[26,5,3,2,0,0],
             [26,5,4,2,0,0],[26,5,4,2,0,1],[26,5,4,2,1,0],[26,5,4,2,1,1],[26,5,4,2,2,1],
             [26,6,5,2,0,2],[26,6,5,3,0,1],[26,6,5,4,0,0]];
 const rows=args.map(A=>chart(...A));
 if(rows.some(x=>x.at(-1)!==0))throw Error(JSON.stringify(rows));
 return ["n h B b q f e layouts connected",...rows.map(x=>x.join(" "))].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
