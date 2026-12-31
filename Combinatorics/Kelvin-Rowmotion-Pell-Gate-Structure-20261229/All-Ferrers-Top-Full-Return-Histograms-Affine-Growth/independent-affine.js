"use strict";
function* shapes(k,m,p=[]){yield p;if(k)for(let x=1;x<=m;x++)yield* shapes(k-1,x,[...p,x])}
function* ideals(L,i=0,m=L[0]||0,p=[]){if(i===L.length){yield p;return}for(let x=0;x<=Math.min(m,L[i]);x++)yield* ideals(L,i+1,x,[...p,x])}
const key=x=>x.join(",");
const gcd=(a,b)=>b?gcd(b,a%b):a;
function makeSweep(L){
 const order=[];for(let r=0;r<L.length;r++)for(let c=1;c<=L[r];c++)order.push([r,c]);
 order.sort((a,b)=>(b[0]+b[1])-(a[0]+a[1]));
 return x=>{x=x.slice();for(const [r,c]of order){if(x[r]===c&&(r===L.length-1||x[r+1]<c))x[r]--;else if(x[r]===c-1&&(r===0||x[r-1]>=c))x[r]++;}return x};
}
function blocked(L,x){const cand=[];for(let r=1;r<L.length;r++){let c=x[r]+1;if(c<=L[r]&&c<=x[r-1])cand.push([r,c]);}return L.map((_,i)=>cand.reduce((b,[j,c])=>j>=i?Math.max(b,c):b,0))}
function weight(x){let n=0;for(let i=0;i<x.length;i++)if(x[i]>(x[i+1]||0))n++;return n}
function H(w,k){let h=Array(k+1).fill(0);for(let x of w)h[x]++;return h}
let tails=0,residues=0,roofs=0,orbits=0,words=0,states=0,emptyChecks=0;
for(const S of shapes(3,3)){
 let sec=[...ideals(S)],Q=makeSweep(S),M=new Map,R=1,k=S.length+1;
 for(let x of sec)if(!M.has(key(x))){
  let path=[],p=x;do{path.push(p);p=Q(p)}while(key(p)!==key(x));
  R=R/gcd(R,path.length)*path.length;
  for(let j=0;j<path.length;j++)M.set(key(path[j]),path.slice(j).concat(path.slice(0,j)));
 }
 if(R>300)continue;tails++;
 function full(a,x){
  let A=makeSweep([a,...S]),p=[a,...x],w=[];
  do{w.push(weight(p));p=A(p);if(w.length>1e7)throw Error("roof guard");}while(p[0]!==a);
  states+=w.length;return {ret:p.slice(1),w};
 }
 function record(a){
  let ret=new Map,e0=Array(k).fill(0),A=makeSweep([a,...S]),steps=0;
  while(e0[0]!==a){e0=A(e0);steps++;if(steps>a)throw Error("empty");}
  if(steps!==a)throw Error("empty time");
  for(let x of sec)ret.set(key(x),full(a,x));
  return{ret,empty:key(e0.slice(1))};
 }
 for(let r=0;r<R;r++){
  const a=(S[0]||0)+1+r,A=record(a),B=record(a+R);
  if(A.empty!==B.empty)throw Error("empty label");emptyChecks++;residues++;
  const seen=new Set;
  for(let x of sec){
   const id=key(x),wa=A.ret.get(id),wb=B.ret.get(id),u=Q(x),v=blocked(S,u),lower=M.get(key(v)),d=a-(u[0]||0)-1;
   let expected=[weight(x)+1,weight(u)];
   for(let j=0;j<d;j++)expected.push(weight(lower[j%lower.length])+1);
   if(String(expected)!==String(wa.w)||key(wa.ret)!==key(wb.ret))throw Error("base roof");
   const growth=[];for(let j=0;j<R;j++)growth.push(weight(lower[(d+j)%lower.length])+1);
   if(String(wa.w.concat(growth))!==String(wb.w))throw Error("chronology");
   roofs++;words+=growth.length;
   if(seen.has(id))continue;
   let p=x,h1=Array(k+1).fill(0),h2=h1.slice(),slope=h1.slice();
   do{let z=key(p);seen.add(z);let j=A.ret.get(z),l=B.ret.get(z),w=H(j.w,k),w2=H(l.w,k),v2=blocked(S,Q(p)),orbit=M.get(key(v2)),dh=H(orbit.map(y=>weight(y)+1),k);
      h1=h1.map((v,i)=>v+w[i]);h2=h2.map((v,i)=>v+w2[i]);slope=slope.map((v,i)=>v+dh[i]*(R/orbit.length));p=j.ret
   }while(key(p)!==id);
   if(h2.some((v,i)=>v!==h1[i]+slope[i]))throw Error("orbit slope");orbits++;
  }
 }
}
console.log({tails,residues,roofs,orbits,chronologicalGrowthLetters:words,literalRoofStates:states,emptyChecks,pass:true});