const S=(x,m)=>(x%m+m)%m||m;
function sets(p,q,even){
 const m=even?p*p*q:p*q*q, out=new Map();
 for(let u=q;u<m;u+=q)if(u%p&&(even||u%(q*q)))
 for(let v=p;v<m;v+=p)if(v%q&&(!even||v%(p*p))){
   const a=[even?u:v,-(even?u:v),u+v,-u-v,u-v,v-u].map(x=>S(x,m)).sort((a,b)=>a-b);
   out.set(a.join(','),[u,v,a]);
 }
 return [...out.values()];
}
function pair(p,q,E,O,maxHeight){
 const me=p*p*q,mo=p*q*q,common=p*q,cap=me*mo/common;
 const os=new Set(O), shared=[];
 const leftE=new Set(E),leftO=new Set(O);
 for(const e of E)if(O.some(o=>o%common===e%common)){
   let s=e;while(!os.has(S(s,mo)))s+=me;
   if(s<=maxHeight){shared.push(s);leftE.delete(e);leftO.delete(S(s,mo));}
 }
 return {shared,leftE:[...leftE],leftO:[...leftO],height:Math.max(...shared,...leftE,...leftO),size:shared.length+leftE.size+leftO.size};
}
function find(p,q,limit){
 let E=sets(p,q,true),O=sets(p,q,false);let best={};let n=0;
 for(const [u,v,e] of E)for(const [U,V,o] of O){
  let caps=[Math.max(...e,...o)];
  const maximal=pair(p,q,e,o,Infinity);caps.push(...maximal.shared);
  for(const c of caps){
   if(c>limit)continue;
   let h=pair(p,q,e,o,c);
   if(!best[h.size]||h.height<best[h.size].height)best[h.size]={...h,u,v,U,V,e,o};
  }
  n++;
 }
 return {n,es:E.length,os:O.length,best};
}

function ck(b,msg){if(!b)throw Error(msg);}
const p=3,q=7,E=sets(p,q,true),O=sets(p,q,false),ans=find(p,q,441);
ck(E.length===18&&O.length===126&&ans.n===2268,"pair coverage");
ck(Object.keys(ans.best).length===5,"size coverage");
for(const [k,h] of [[8,227],[9,221],[10,82],[11,82],[12,82]])
 ck(ans.best[k].height===h,"height "+k);
// Independent comparison: walk the positive integers in order and track
// the first non-singleton common CRT solutions as they become available.
for(let k=8;k<=12;k++){
 const H=ans.best[k].height; let found=false;
 for(const [, ,e] of E)for(const [, ,o] of O){
  if(Math.max(...e,...o)>H) continue;
  let hits=0, hitsLower=0;
  for(let x=1;x<=H;x++)if(e.includes(S(x,63))&&o.includes(S(x,147))){
    hits++; if(x<H)hitsLower++;
  }
  ck(Math.max(...e,...o)>=H||12-hitsLower>k,"strict lower "+k);
  if(12-hits<=k)found=true;
 }
 ck(found,"budget witness "+k);
}
const lam=j=>j%2===0?(j%4===0?1:-1):lam((j-1)/2);
const c=j=>j%2===0?lam(j):(j%4===1?1:-1)*(lam((j+1)/2)+lam((j+3)/2))/2;
function bareiss(A){
 let sign=1n,prev=1n;const n=A.length;
 for(let k=0;k<n-1;k++){
   let r=k;while(r<n&&!A[r][k])r++;
   if(r===n)return 0n;
   if(r!==k){[A[k],A[r]]=[A[r],A[k]];sign=-sign;}
   const d=A[k][k];
   for(let i=k+1;i<n;i++){
     for(let j=k+1;j<n;j++){let v=A[i][j]*d-A[i][k]*A[k][j];ck(v%prev===0n,"exact division");A[i][j]=v/prev;}
     A[i][k]=0n;
   }
   prev=d;
 }
 return sign*A[n-1][n-1];
}
let checks=0,change=0,lifts=0;
for(const [k,b] of Object.entries(ans.best)){
 const alphabet=[...b.shared,...b.leftE,...b.leftO];
 // The k=11 and k=12 witnesses may deliberately choose parity-specific letters.
 const y=j=>{
   const even=j%2===0,mod=even?63:147;
   const t=even?b.u*c(j)+b.v*c(j+1):b.U*c(j)+b.V*c(j+1);
   const s=S(t,mod);
   return b.shared.find(w=>S(w,mod)===s)??s;
 };
 ck(new Set(Array.from({length:256},(_,j)=>y(j))).size===+k,"witness alphabet size");
 for(let s=0;s<120;s++)for(let n=1;n<=18;n++){
  const r=s%2===0?3:7,m=r*r;
  const A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>BigInt(y(s+i+j))));
  const z=bareiss(A);
  ck(z%BigInt(m)!==0n,"square determinant");
  if(z%BigInt(r)===0n)lifts++;
  if(z%BigInt(r)===0n){
    // Change every residue entry on the parity away from the singular kernel
    // while leaving its value modulo r alone.
    const B=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>BigInt(y(s+i+j)+((i+j)%2?r*(1+(s+i+j)%11):0))));
    ck((bareiss(B)-z)%BigInt(m)===0n,"unused half congruence");
    change++;
  }
  checks++;
 }
 console.log(JSON.stringify({k:+k,height:b.height,parameters:[b.u,b.v,b.U,b.V],shared:b.shared,alphabet:alphabet.sort((a,b)=>a-b)}));
}
console.log(JSON.stringify({pairs:ans.n,independentBudgets:5,exactDeterminants:checks,exactOnce:lifts,irrelevantEntryPerturbations:change}));
