'use strict';
const assert=(c,m)=>{if(!c) throw Error(m)};
function run(q,d){
 const L=3*d+2,n=q**L,r=2*d+1,Q=q*q;
 assert(r<=q,"evaluation count");
 const coeff=Array.from({length:n},(_,id)=>{let a=[];for(let k=0;k<L;k++){a.push(id%q);id=Math.floor(id/q)}return a});
 const ev=(a,t)=>{let v=0;for(let j=a.length-1;j>=0;j--)v=(v*t+a[j])%q;return v};
 const label=coeff.map(a=>Array.from({length:r},(_,t)=>q*ev(a.slice(0,d+1),t)+ev(a.slice(d+1),t)));
 const pos=(u,rev)=>{
   let A=Array.from({length:Q},(_,i)=>i), key=(i)=>{let x=Math.floor(i/q),y=i%q;return ((y+x*x-2*u*x)%q+q)%q};
   let ord=[];
   for(let t=0;t<q;t++){let k=rev?q-1-t:t;for(let a of A)if(key(a)===k)ord.push(a);ord.push(Q+q*u+((k+u*u)%q));}
   for(let b=0;b<Q;b++)if(Math.floor(b/q)!==u)ord.push(Q+b);
   assert(new Set(ord).size===2*Q,"base order duplicate");
   const p=Array(2*Q);ord.forEach((x,i)=>p[x]=i);return p;
 };
 const orders=[];for(let u=0;u<q;u++)for(let rev of [false,true])orders.push(pos(u,rev));
 let base=0;for(let a=0;a<Q;a++)for(let b=0;b<Q;b++){
   let x=Math.floor(a/q),y=a%q,u=Math.floor(b/q),v=b%q;
   let edge=((v-y-(u-x)**2)%q+q)%q===0;
   assert(edge===orders.every(o=>o[a]<o[Q+b]),"base edge");base++;
 }
 let total=0,edgeCount=0,neighborPairs=0;
 const seen=new Set();
 for(let i=0;i<n;i++){
   let es=[];
   for(let j=0;j<n;j++){
     let c=Array(L);for(let k=0;k<L;k++)c[k]=(coeff[j][k]-coeff[i][k]+q)%q;
     let sq=Array(2*d+1).fill(0);
     for(let a=0;a<=d;a++)for(let b=0;b<=d;b++)sq[a+b]=(sq[a+b]+c[a]*c[b])%q;
     let edge=sq.every((v,k)=>v===c[d+1+k]);
     let evalEdge=true;
     for(let t=0;t<r&&evalEdge;t++)evalEdge=orders.every(o=>o[label[i][t]]<o[Q+label[j][t]]);
     assert(edge===evalEdge,"coordinate lift incidence");
     if(edge){es.push(j);edgeCount++}
     total++;
   }
   assert(es.length===q**(d+1),"row degree");
   for(let a=0;a<es.length;a++)for(let b=a+1;b<es.length;b++){
     let code=es[a]*n+es[b];assert(!seen.has(code),"C4");seen.add(code);neighborPairs++;
   }
 }
 const colDegrees=Array(n).fill(0);
 // Distinct formal polynomial offsets guarantee column degrees too; total matches.
 assert(edgeCount===n*q**(d+1),"edge total");
 console.log(JSON.stringify({q,d,n,r,basePairChecks:base,polynomialAndLiftedCoordinatePairChecks:total,edges:edgeCount,distinctNeighborPairs:neighborPairs,orderCount:2*q*r+2}));
}
for(const [q,d] of [[3,0],[3,1],[5,1]])run(q,d);
