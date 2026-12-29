'use strict';let seed=32187;const rand=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n,mod=(x,d)=>(x%d+d)%d;function assert(x){if(!x)throw Error("FAIL")}
let ordinary=0,lifted=0,greedyChecks=0,vectorChecks=0,stripChecks=0;
const key=a=>a.join(","), neg=(a,d)=>a.map(x=>mod(-x,d)),diff=(a,b)=>a.map((x,i)=>x-b[i]),zero=a=>a.every(x=>x===0), norm=(a,t)=>t===0?a.reduce((s,x)=>s+Math.abs(x),0):t===1?Math.max(...a.map(Math.abs)):a.reduce((s,x)=>s+x*x,0),center=(a,d)=>a.map(x=>2*x>d?x-d:x);
for(let m=1;m<=3;m++)for(let z=0;z<60;z++){let d=2+rand(12),N=2+rand(19),a=Array.from({length:m},()=>rand(d)),P=Array.from({length:N},(_,i)=>a.map(x=>mod((i+1)*x,d))),S=[...new Map(P.map(x=>[key(x),x])).values()];
for(let t=0;t<3;t++){
let rows=S.map(x=>S.filter(y=>key(y)!==key(x)).map(y=>{let g=diff(y,x).map(v=>mod(v,d)),v=center(g,d);return {g,v,h:norm(v,t)}}).sort((x,y)=>x.h-y.h));
for(let k=1;k<=Math.min(8,S.length-1);k++){let R=Math.max(...rows.map(r=>r[k-1].h)),i0=P.findIndex(x=>rows[S.findIndex(y=>key(y)===key(x))][k-1].h===R);if(2*i0>N-1)i0=N-1-i0;let G=new Map();for(let row of rows)for(let o of row)if(o.h<=row[k-1].h)G.set(key(o.g),o.g);assert(G.size<=4*k*3**m);ordinary++;vectorChecks+=G.size;
let L=Math.floor((N-1)/2),Q=[],seen=new Set();for(let q=1;q<N;q++){let g=a.map(x=>mod(q*x,d)),id=key(g),id2=key(neg(g,d));if(G.has(id)&&!seen.has(id)&&!seen.has(id2)){seen.add(id);seen.add(id2);Q.push({q,g,v:center(g,d)})}}
assert([...G.keys()].every(x=>seen.has(x)));for(let side=0;side<2;side++){let A=Q.filter(x=>(x.q<=L+1?0:1)===side);for(let i=0;i<A.length;i++){let e=0;for(let j=0;j<i;j++)if(norm(diff(A[i].v,A[j].v),t)<R){e++;let q=A[i].q-A[j].q;assert(q<=L&&i0+q<N);let g=diff(P[i0+q],P[i0]).map(x=>mod(x,d));assert(!zero(g)&&norm(center(g,d),t)<R)}assert(e<k);greedyChecks++}}
}
let kmax=4,B=kmax*d, cap=t===2?B*B:B, shifts=[];function gen(A){if(A.length===m){shifts.push(A);return}for(let j=-kmax-1;j<=kmax+1;j++)gen([...A,j*d])}gen([]);
let LR=S.map(x=>{let vals=new Map();for(let y of S)for(let p of shifts){let v=diff(y,x).map((u,i)=>u+p[i]);if(!zero(v)){let h=norm(v,t);if(h<=cap)vals.set(key(v),{v,h})}}return [...vals.values()].sort((a,b)=>a.h-b.h)});
for(let k=1;k<=kmax;k++){let G=new Set();for(let row of LR){assert(row.length>=k);for(let o of row)if(o.h<=row[k-1].h)G.add(key(o.v));else break}assert(G.size<=4*k*3**m);lifted++;vectorChecks+=G.size}
// verify strip at each original index with width N+1/2, using integer q, same distinct lifted vectors
for(let i=0;i<N;i++){let vals=new Set();let x=P[i];for(let q=-i;q<N-i;q++){let y=P[i+q];for(let p of shifts){let v=diff(y,x).map((u,j)=>u+p[j]);if(!zero(v)&&norm(v,t)<=cap)vals.add(key(v))}}let row=LR[S.findIndex(y=>key(y)===key(x))];assert(vals.size===row.length&&row.every(o=>vals.has(key(o.v))));stripChecks++}
}}
console.log({ordinary,lifted,greedyChecks,vectorChecks,stripChecks});
