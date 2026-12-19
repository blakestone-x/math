"use strict";
function pool(n){return Array.from({length:2**n},(_,i)=>i.toString(2).padStart(n,"0"))}
let comparisons=0,hitTests=0;
for(let ell=1;ell<=3;ell++){
 const words=pool(ell), stat=pool(2*ell-1);
 for(let mask=1;mask<2**words.length;mask++){
  const M=new Set(words.filter((_,j)=>(mask>>j)&1));
  const isHit=(w,e)=>M.has(w.slice(e-ell,e));
  const isCluster=(w,e)=>isHit(w,e)&&Array.from({length:ell-1},(_,s)=>s+1).every(s=>!isHit(w,e-s));
  const a=stat.filter(w=>isCluster(w,2*ell-1)).length;
  for(let L=2*ell-1;L<=8;L++){
   let q=0,A=0,pairs=0,cross=0;
   for(const w of pool(L)){
    let any=false,C=[];
    for(let e=ell;e<=L;e++)if(isHit(w,e)){any=true;if(e>=2*ell-1&&isCluster(w,e))C.push(e)}
    q+=Number(any);
    A+=C.length;pairs+=C.length*(C.length-1)/2;
    for(let i=0;i<C.length;i++)for(let j=i+1;j<C.length;j++)if(C[j]-C[i]<ell)throw Error("close clusters");
    if(any&&!C.length){cross++;if(!Array.from({length:ell-1},(_,j)=>ell+j).some(e=>isHit(w,e)))throw Error("initial carry");}
    hitTests++;
   }
   if(A!==(L-2*ell+2)*a*2**(L-(2*ell-1)))throw Error("stationary intensity");
   if(q<A-pairs||q>A+cross||cross*2**ell>(ell-1)*M.size*2**L)throw Error("Bonferroni");
   if(pairs*2**(2*ell)>L*(L-1)/2*M.size**2*2**L)throw Error("pair bound");
   comparisons++;
  }
 }
}
console.log({comparisons,hitTests});
