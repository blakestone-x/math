"use strict";
const check=(b,m)=>{if(!b)throw Error(m);};
const abs=a=>a<0n?-a:a;
function ig(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a;}
function k(a,b=0n,d=1n){
 [a,b,d]=[BigInt(a),BigInt(b),BigInt(d)]; check(d!==0n,"field division by zero");
 if(d<0n)[a,b,d]=[-a,-b,-d];
 const g=ig(ig(a,b),d);return [a/g,b/g,d/g];
}
const z=k(0),o=k(1),rr=k(0,1);
const kz=a=>a[0]===0n&&a[1]===0n, kn=a=>[-a[0],-a[1],a[2]];
const ka=(a,b)=>k(a[0]*b[2]+b[0]*a[2],a[1]*b[2]+b[1]*a[2],a[2]*b[2]);
const ks=(a,b)=>ka(a,kn(b));
const km=(a,b)=>k(a[0]*b[0]+2n*a[1]*b[1],a[0]*b[1]+a[1]*b[0],a[2]*b[2]);
const ki=a=>k(a[0]*a[2],-a[1]*a[2],a[0]*a[0]-2n*a[1]*a[1]);
const kd=(a,b)=>km(a,ki(b));
function trim(a){while(a.length&&kz(a.at(-1)))a.pop();return a;}
const p=a=>kz(a)?[]:[a], C=x=>p(k(x)), r=p(rr), t=[z,o];
const pn=a=>a.map(kn);
const pa=(a,b)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>ka(a[i]??z,b[i]??z)));
const ps=(a,b)=>pa(a,pn(b));
function px(a,x){return trim(a.map(y=>km(x,y)));}
function pm(a,b){
 if(!a.length||!b.length)return [];
 const v=Array(a.length+b.length-1).fill(z);
 for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)v[i+j]=ka(v[i+j],km(a[i],b[j]));
 return trim(v);
}
const pq=a=>pm(a,a);
function rem(a,b){
 let d=a.slice();
 while(d.length>=b.length){const j=d.length-b.length,m=kd(d.at(-1),b.at(-1));
   for(let i=0;i<b.length;i++)d[i+j]=ks(d[i+j],km(b[i],m));
   trim(d);
 }
 return d;
}
function gcd(a,b){while(b.length)[a,b]=[b,rem(a,b)];return a.length?px(a,ki(a.at(-1))):[];}
const txt=a=>a.map(x=>x.join("/")).join(",");
const sc=(a,n,d=1)=>px(a,k(n,0,d));
const chart=(v)=>{let m=new Map;for(let x of v)m.set(x,(m.get(x)??0)+1);return [...m].map(x=>x.join(":")).sort().join(",");};
let standard=[];
for(const nu of [1,-1])for(const zeta of [1,-1]){
 const y=sc(pa(ps(sc(r,2),pq(t)),sc(t,2*nu)),1,4);
 const m=pa(C(4),sc(pq(t),2));
 const dy=pq(ps(sc(y,zeta),t));
 const x=px(ps(ps(pa(C(7),pq(ps(C(1),y))),m),dy),ki(k(-2,2)));
 const diam=ps(pa(pq(pa(x,r)),dy),C(8));
 for(const mu of [1,-1])for(const sig of [1,-1]){
   const oldN=pa(ps(C(4),sc(r,2)),pa(pq(t),sc(t,2*mu)));
   const eqN=ps(pa(pq(ps(x,C(1))),pq(pa(C(1),sc(y,sig)))),oldN);
   const g=gcd(diam,eqN);standard.push(txt(g));
   check(["1/0/1","0/-2/1,-2/0/1,1/0/1","0/-2/1,2/0/1,1/0/1"].includes(txt(g)),"unknown standard factor");
 }
}
const stdReceipt=chart(standard);
check(stdReceipt==="0/-2/1,-2/0/1,1/0/1:2,0/-2/1,2/0/1,1/0/1:2,1/0/1:12","standard multiplicities");
console.log("standard-nonaxial mate: 16 exact gcds: 12 unit, 2 t^2-2t-2sqrt(2), 2 t^2+2t-2sqrt(2)");
let axial=[];
for(const b of [1,-1])for(const mu of [1,-1])for(const nu of [1,-1])for(const xi of [1,-1]){
 const BB=pa(sc(r,2),C(2*b)), CC=pn(pa(pq(t),sc(t,2*mu))); // a²+BB a+CC=0
 const qa=(A,B)=>[pa(A[0],B[0]),pa(A[1],B[1])], qn=A=>A.map(pn), qs=(A,B)=>qa(A,qn(B)),
       qc=A=>[A,[]], qI=i=>qc(C(i));
 const qm=(A,B)=>{
   const DD=pm(A[1],B[1]);
   return [ps(pm(A[0],B[0]),pm(DD,CC)),ps(pa(pm(A[0],B[1]),pm(A[1],B[0])),pm(DD,BB))];
 };
 const sq=A=>qm(A,A);
 const norm=A=>pa(ps(pq(A[0]),pm(BB,pm(A[0],A[1]))),pm(CC,pq(A[1])));
 const A=[r,C(1)],Y=[sc(t,(mu-nu),2),C(-b)];
 let X=qs(A,qc(sc(t,b*mu))); if(xi===-1)X=qa(X,[sc(Y[0],b),sc(Y[1],b)]);
 const D=qs(qa(sq(qa(X,A)),sq(Y)),qI(8));
 const G=qs(qa(sq(qs(X,qI(b))),sq(qa(qI(1),Y))),qa(sq(qs(A,qI(b))),qI(1)));
 const h=gcd(norm(D),norm(G));axial.push(txt(h));
 check(["0/0/1,1/0/1","0/0/1,0/-2/1,1/0/1","0/0/1,0/2/1,1/0/1"].includes(txt(h)),"unknown axial factor");
}
const axReceipt=chart(axial);
check(axReceipt==="0/0/1,0/-2/1,1/0/1:2,0/0/1,0/2/1,1/0/1:2,0/0/1,1/0/1:12","axial multiplicities");
console.log("axial-nonstandard mate: 16 exact resultant gcds: 12 t, 2 t(t-2sqrt(2)), 2 t(t+2sqrt(2))");
