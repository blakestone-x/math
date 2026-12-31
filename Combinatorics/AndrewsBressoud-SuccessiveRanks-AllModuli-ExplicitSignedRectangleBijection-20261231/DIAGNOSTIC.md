# Actual structural signed-path diagnostic for the all-modulus Andrews–Bressoud bijection

Standalone Node-compatible JS below. The map does not enumerate partition fibers, rank objects or look at counts. `parts` is used only in the last independent replay test to exercise every input object and both round trips. `GS` memoizes already-computed individual matching partners, not fiber rankings. The largest local path, recursive call count, and memo count are instrumentation. For environments without structuredClone, use JSON clone (all objects are JSON data).

Actual V8 tool replay results:
```
M=4..8, all r with 0<2r<M, N=0..8: {"nc":256,"nr":256,"steps":23216,"maxPath":40,"memos":21726}
M=4..12, all r with 0<2r<M, N=0..18: {"nc":14812,"nr":14812,"steps":4110418,"maxPath":594,"memos":3994070}
```
Each source object mapped to correct allowed residues and weight and returned exactly; each target object mapped to correct bounded successive ranks and weight and returned exactly. Both tests completed. This is a mathematical implementation diagnostic, not the qtBench public checker or a runtime-resource certification.

```javascript
const structuredClone=x=>JSON.parse(JSON.stringify(x));

function make(M,r){
const L=2-r,U=M-r-2;
let steps=0,maxPath=0;
const ep=(side,o)=>({side,o});
const flip=f=>(s,o)=>{const e=f(1-s,o);return ep(1-e.side,e.o)};
const bij=(f,g)=>(s,o)=>s?ep(0,g(o)):ep(1,f(o));
const comp=(f,g)=>(s,o)=>{
 let which=s, e=ep(s,o),h=0;
 // external left f-side0; external right g-side1
 while(true){
  if(++h>1000000)throw Error("path too long");
  if(which===0){e=f(e.side,e.o);if(e.side===0){maxPath=Math.max(maxPath,h);return e;}which=1;e.side=0;}
  else {e=g(e.side,e.o);if(e.side===1){maxPath=Math.max(maxPath,h);return e;}which=0;e.side=1;}
 }
};
const sum=fs=>(s,o)=>{const e=fs[o[0]](s,o[1]);return ep(e.side,[o[0],e.o])};
const id=bij(x=>x,x=>x);
const cancel=f=>(s,o)=>{let e=ep(s,[0,o]),h=0;while(true){if(++h>1e6)throw Error("cancel long");e=f(e.side,e.o);if(e.o[0]===0){maxPath=Math.max(maxPath,h);return ep(e.side,e.o[1])}e.side=1-e.side;}};
const width=p=>p[0]||0, ht=p=>p.length, wt=p=>p.reduce((a,b)=>a+b,0);
const conj=p=>Array.from({length:width(p)},(_,i)=>p.filter(x=>x>i).length);
const colOut=p=>p.map(x=>x-1).filter(x=>x>0);
const colIn=(p,h)=>Array.from({length:h},(_,i)=>(p[i]||0)+1);
const rowOut=p=>p.slice(1),rowIn=(p,w)=>w?[w,...p]:p.slice();
const sign=c=>c%M===0?1:-1;
const energy=c=>{if(sign(c)===1){let k=c/M;return 2*M*k*k+(2*r-M)*k;}let k=(c+r)/M;return 2*M*k*k-(M+2*r)*k+r;};
const dims=(a,b,c)=>[a-c,b+c];
const rankok=p=>{let q=conj(p);for(let i=0;i<p.length&&p[i]>i;i++){let z=p[i]-q[i];if(z<L||z>U)return false;}return true;};
const rect=(A,B)=>(s,o)=>{
 const [k,p]=o;
 // input tag0 full,1 smaller-both; output 0 width,1 height,2 hook
 if(s===0){
  if(k===1)return ep(1,[1,p]);
  if(A===0)return ep(1,[1,p]);if(B===0)return ep(1,[0,p]);
  if(width(p)<A)return ep(1,[0,p]);if(ht(p)<B)return ep(1,[1,p]);
  return ep(1,[2,colOut(rowOut(p))]);
 }
 if(k===0)return ep(0,[0,p]);
 if(k===1)return ep(0,[A>0&&B>0&&width(p)<A&&ht(p)<B?1:0,p]);
 return ep(0,[0,rowIn(colIn(p,B-1),A)]);
};
const rectS=(a,b)=>(s,o)=>{
 const k=o[0],{c,p}=o[1];const e=rect(a-c,b+c)(s,[k,p]);return ep(e.side,[e.o[0],{c,p:e.o[1]}]);
};
const boundary=(a,b,lo)=>(s,o)=>{
 let {c,p}=o;let A=a-c,B=b+c;
 if(s===1)return ep(0,o);
 if(lo?ht(p)<B:width(p)<A)return ep(1,o);
 let t=lo?-r-c:M-r-c;
 let q=lo?colIn(conj(colOut(p)),b+t):rowIn(conj(rowOut(p)),a-t);
 if(energy(c)+wt(p)!==energy(t)+wt(q)||sign(c)===sign(t))throw Error("boundary weight");
 return ep(0,{c:t,p:q});
};
let cache=new Map(),memo=new Map();
function GS(a,b){
 const key=a+","+b;if(cache.has(key))return cache.get(key);
 let f;
 if(a===0||b===0)f=bij(p=>({c:0,p}),o=>o.p);
 else if(a-b===L-1)f=comp(GS(a,b-1),flip(boundary(a,b,true)));
 else if(a-b===U+1)f=comp(GS(a-1,b),flip(boundary(a,b,false)));
 else {
  let smaller=GS(a-1,b-1);
  f=cancel(comp(comp(comp(rect(a,b),sum([GS(a-1,b),GS(a,b-1),smaller])),flip(rectS(a,b))),sum([id,flip(smaller)])));
 }
 let h=(s,o)=>{steps++;let z=key+"|"+s+"|"+JSON.stringify(o);if(memo.has(z))return structuredClone(memo.get(z));let e=f(s,o);memo.set(z,structuredClone(e));return e;};
 cache.set(key,h);return h;
}
const jMap=bij(({c,p})=>({j:sign(c)===1?2*c/M:1-2*(c+r)/M,p}),({j,p})=>({c:j%2===0?j*M/2:(1-j)*M/2-r,p}));
const E=j=>M*j*(j-1)/2+r*j;
function split(D){
 const {a:A,b:B,c:C}=D;
 const a=A.length,b=B.length,j=a-b;
 const alpha=A.map((x,i)=>(x-r)/M-(a-1-i)).filter(x=>x>0);
 const beta=B.map((x,i)=>(x-(M-r))/M-(b-1-i)).filter(x=>x>0);
 let pi=Array.from({length:b},(_,i)=>a+(beta[i]||0)).filter(x=>x>0).concat(conj(alpha));
 return {j,pi,gamma:C.map(x=>x/M)};
}
function merge({j,pi,gamma}){
 let b=Math.max(0,-j);
 while((pi[b]||0)>=b+1+j)b++;
 let a=b+j, beta=Array.from({length:b},(_,i)=>(pi[i]||0)-a).filter(x=>x>0),alpha=conj(pi.slice(b));
 let A=Array.from({length:a},(_,i)=>r+M*((alpha[i]||0)+a-1-i));
 let B=Array.from({length:b},(_,i)=>M-r+M*((beta[i]||0)+b-1-i));
 return {a:A,b:B,c:gamma.map(x=>x*M)};
}
const add=(p,k)=>[...p,k].sort((a,b)=>b-a);
const remove=(p,k)=>{let q=p.slice();q.splice(q.indexOf(k),1);return q};
const smallest=(...p)=>Math.min(...p.flat());
const J=(s,o)=>{
 // D on left, J on right
 if(s===1)return ep(0,merge({j:o,pi:[],gamma:[]}));
 let {j,pi,gamma}=split(o);
 if(!pi.length&&!gamma.length)return ep(1,j);
 let k=smallest(pi,gamma);
 if(gamma.includes(k)){gamma=remove(gamma,k);pi=add(pi,k)}else{pi=remove(pi,k);gamma=add(gamma,k)}
 return ep(0,merge({j,pi,gamma}));
};
const JP=(s,o)=>{
 let i=s?o.j:o.D;let e=J(s,i);return e.side?ep(1,{j:e.o,p:o.p}):ep(0,{D:e.o,p:o.p});
};
const allowed=k=>![0,r,M-r].includes(k%M);
const prod=(s,o)=>{
 if(s===1)return ep(0,{D:{a:[],b:[],c:[]},p:o});
 let {D,p}=o;D=structuredClone(D);
 let k=smallest(D.a,D.b,D.c,p.filter(x=>!allowed(x)));
 if(k===Infinity)return ep(1,p);
 let name=k%M===0?"c":k%M===r?"a":"b";
 if(D[name].includes(k)){D[name]=remove(D[name],k);p=add(p,k)}else{p=remove(p,k);D[name]=add(D[name],k);}
 return ep(0,{D,p});
};
const full=N=>comp(comp(comp(GS(2*N+1,2*N+1),jMap),flip(JP)),prod);
return {full,rankok,allowed,wt,steps:()=>steps,maxPath:()=>maxPath,memo:()=>memo.size};
}
function* parts(n,m=n){if(!n){yield [];return;}for(let i=Math.min(n,m);i>0;i--)for(let p of parts(n-i,i))yield [i,...p]}
function test(maxN,maxM){
 let nc=0,nr=0,steps=0,maxPath=0,memos=0;
 for(let M=4;M<=maxM;M++)for(let r=1;2*r<M;r++){
  let a=make(M,r);
  for(let N=0;N<=maxN;N++){
   let f=a.full(N),src=new Set(),tar=new Set();
   for(let p of parts(N)){
    if(a.rankok(p)){let e=f(0,p);if(e.side!==1||a.wt(e.o)!==N||!e.o.every(a.allowed))throw Error("bad f "+JSON.stringify([M,r,N,p,e]));let z=f(1,e.o);if(z.side!==0||JSON.stringify(z.o)!==JSON.stringify(p))throw Error("roundtrip f "+JSON.stringify([M,r,N,p,e,z]));tar.add(JSON.stringify(e.o));nc++;}
    if(p.every(a.allowed)){let e=f(1,p);if(e.side!==0||a.wt(e.o)!==N||!a.rankok(e.o))throw Error("bad inverse "+JSON.stringify([M,r,N,p,e]));let z=f(0,e.o);if(z.side!==1||JSON.stringify(z.o)!==JSON.stringify(p))throw Error("roundtrip inv");src.add(JSON.stringify(e.o));nr++;}
   }
  }
  steps+=a.steps();memos+=a.memo();maxPath=Math.max(maxPath,a.maxPath());
 }
 return {nc,nr,steps,maxPath,memos};
}

console.log(test(8,8));
console.log(test(18,12));
```
