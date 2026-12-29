// Independent integer-only, single-slot harmonic correction.
const deg=k=>k===""?0:k.split(",").length;
const arr=k=>k===""?[]:k.split(",").map(Number);
const key=a=>[...a].sort((a,b)=>a-b).join(",");
const rev=k=>key(arr(k).map(x=>-x));
const add=(p,k,v)=>{if(v===0n)return;let w=(p.get(k)||0n)+v;if(w)p.set(k,w);else p.delete(k)}
function plus(p,q,scale=1n){for(let [k,v] of q)add(p,k,scale*v);return p}
function trace(p,k,s,v){add(p,key([...arr(k),s]),v)}
function Hget(H,j){if(!H.has(j))H.set(j,new Map);return H.get(j)}
function build(k,eta,d,L){
 let H=new Map;for(let j=-k;j<=k;j++)H.set(j,new Map);
 if(eta)Hget(H,0).set("",1n);
 for(let [j,p] of d){H.set(j,new Map(p))}
 for(let ell=1;ell<=L;ell++)for(let j=-k;j<=k;j++){let p=Hget(H,j);for(let [r,q] of H)if(r!==j)for(let [a,v] of q)if(deg(a)===ell-1)trace(p,a,j-r,-v)}
 return H;
}
function main(H,L){let p=new Map;for(let [j,h] of H)if(j){let s=j<0?1n:-1n;for(let [a,v] of h){let l=deg(a);if(l+1<=L)trace(p,a,-j,s*v);if(l+2<=L)for(let b=1;b<Math.abs(j);b++){let u=j<0?b:-b;add(p,key([...arr(a),u,-j-u]),s*v)}}}return p}
function deriv(H,L){let p=new Map;for(let [j,h] of H)for(let [a,v] of h){let x=arr(a);for(let i=0;i<x.length;i++){let s=x[i],b=x.filter((_,t)=>i!==t);if(s-j)b.push(s-j);if(b.length<=L)add(p,key(b),BigInt(s)*v)}}return p}
function comp(k,eta,P,L){
 let d=new Map;
 for(let l=3;l<=L;l++){
 let h=build(k,eta,d,l-1),m=main(h,l),e=new Map();for(let [a,v] of P)if(deg(a)===l)add(e,a,v);for(let [a,v] of m)if(deg(a)===l)add(e,a,-v);
 for(let [a,v] of e){let x=arr(a),cand=x.filter(s=>Math.abs(s)>k);if(!cand.length)throw Error("not ideal");if(a===rev(a))throw Error("odd symmetry");let s=a<rev(a)?Math.min(...cand):Math.max(...cand);let b=[...x];b.splice(b.indexOf(s),1);add(Hget(d,-s),key(b),(s>0?1n:-1n)*v)}
 }
 let h=build(k,eta,d,L+2),m=main(h,L),D=deriv(h,L);let e=plus(new Map(m),P,-1n);if(e.size)throw Error("grade match");
 return {h,m,D};
}
let fixtures=[],terms=0,sym=0,ideal=0,comm=0;
function check(k,t){
 let hs=[],rmax=Math.floor((t-4)/2),P=new Map;
 for(let r=0;r<=rmax;r++){let L=t-1-2*r;
 if(r){P=new Map;for(let [a,v] of hs[r-1].D)if(deg(a)<=L){if(deg(a)<3)throw Error("low D");if(!arr(a).some(s=>Math.abs(s)>k))throw Error("target ideal");P.set(a,-v);ideal++}}
 let h=comp(k,r===0?1:0,P,L);hs.push(h);
 for(let [j,p] of h.h)for(let [a,v] of p){if(arr(a).reduce((s,t)=>s+t,0)!==j||h.h.get(-j)?.get(rev(a))!==v)throw Error("coefficient symmetry");sym++}
 for(let p of [h.m,h.D])for(let [a,v] of p){if(arr(a).reduce((s,t)=>s+t,0)||p.get(rev(a))!==-v||deg(a)<3)throw Error("odd symmetry");terms++}
 // independent scalar Laplacian identity, compare low projection of LM to -D
 let m=main(h.h,L+2),D=deriv(h.h,L),lap=new Map;
 for(let [a,v] of m){let x=arr(a);for(let s of [...new Set(x.filter(i=>i>k))]){let p=x.filter(i=>i===s).length,n=x.filter(i=>i===-s).length;if(!n)continue;let y=[...x];y.splice(y.indexOf(s),1);y.splice(y.indexOf(-s),1);if(y.every(i=>Math.abs(i)<=k))add(lap,key(y),BigInt(s*p*n)*v)}}
 for(let [a,v] of D)if(arr(a).every(i=>Math.abs(i)<=k))add(lap,a,v);
 // h built to degree L+2, main through L+2 and deriv through L exact.
 if(lap.size)throw Error("commutator");comm++;
 }
 fixtures.push({k,t,fields:hs.length});
}
for(let k of [1,2,3])for(let t=4;t<=7;t++)check(k,t);
for(let k of [1,2])check(k,8);
console.log(JSON.stringify({fixtures,terms,sym,ideal,comm}));