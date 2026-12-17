"use strict";
// Polynomial variables are delta=k-1, U, V, packed with radix 100.
// Max degrees are <100 in each variable (visible below under the checked support).
function coefficientTable(){
const C=x=>new Map([[0,BigInt(x)]]), X=e=>new Map([[e,1n]]);
const a=(p,q)=>{const r=new Map(p);for(let [k,v] of q){let w=(r.get(k)??0n)+v;if(w===0n)r.delete(k);else r.set(k,w)}return r}
const b=(p,q)=>a(p,m(C(-1),q));
const m=(...p)=>p.reduce((u,v)=>{const r=new Map();for(let [i,x]of u)for(let[j,y]of v){let k=i+j,w=(r.get(k)??0n)+x*y;if(w===0n)r.delete(k);else r.set(k,w)}return r},C(1));
const one=C(1),two=C(2),three=C(3),four=C(4),k=a(one,X(1)),U=X(100),V=X(10000);
const f=u=>{const n=a(one,m(k,u)),d=m(k,a(one,u)),nn=m(n,n),dd=m(d,d),nd=m(n,d);const Q=b(m(k,a(dd,nn)),m(two,nd)),An=b(m(two,k,nd),a(dd,nn)),G=b(m(three,An,a(d,n)),m(four,Q,d)),D=b(m(b(m(two,k),one),d),n),L=b(m(two,k,Q),m(n,b(m(k,k),one),a(d,n))),J=m(b(d,n),a(m(two,d),n));return {n,d,dd,Q,G,D,L,J}};
const F=f(U),H=f(V);
const z=a(a(m(F.D,H.G,F.Q,F.d,H.d),m(H.D,F.G,H.Q,H.d,F.d)),a(m(two,F.L,H.J,H.Q,F.dd),m(two,H.L,F.J,F.Q,H.dd)));
return [...z.entries()].map(([e,v])=>[e%100,Math.floor(e/100)%100,Math.floor(e/10000),v.toString()]);
}
const tbl=coefficientTable();
const byDeg={};for(const [j,k,l,s] of tbl){const x=BigInt(s);if(x<=0n)throw Error("nonpositive coefficient: "+[j,k,l]);byDeg[j]=(byDeg[j]??0)+1;if(j>=100||k>=100||l>=100)throw Error("packing overflow");}
if(tbl.length!==222||!tbl.some(([j,k,l,c])=>j===3&&k===0&&l===0&&c==="48"))throw Error("unexpected degree census");
console.log("PASS: 222 positive coefficients, including 48*(k-1)^3; no negative terms.");
console.log(JSON.stringify(byDeg));
