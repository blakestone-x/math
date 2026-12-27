// Exact finite certificate for C4 x C2, all 256 pair-supported permutations.
// Elements a+4b encode (a mod 4,b mod 2); pairing exponent mod 4.
"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)};
const V=[0,1,2,3,4,5,6,7], J=[0,1,4,5],X=[0,1,4,7],R=[2,3,6,7],Y=[2,3,5,6];
const sub=(a,b)=>(a%4-b%4+4)%4+4*((a>>2)^(b>>2));
const dot=(a,b)=>(a%4*(b%4)+2*(a>>2)*(b>>2))%4;
const ok=(i,j,x,y)=>dot(sub(i,j),sub(x,y))!==0;
function perms(a){return !a.length?[[]]:a.flatMap((x,i)=>perms(a.filter((_,j)=>j!==i)).map(q=>[x,...q]))}
let table=[];
for(let b of perms(X)){
 if(!J.every((i,k)=>J.slice(0,k).every((j,l)=>ok(i,j,b[k],b[l]))))continue;
 let poss=R.map(i=>Y.filter(x=>J.every((j,l)=>ok(i,j,x,b[l]))));
 assert(poss.some(a=>a.length===0),"extendible");
 table.push([b,poss]);
}
assert(table.length===8,"partial count");
let P=[];
for(let p of perms(V))if(V.every((i,k)=>V.slice(0,k).every(j=>ok(i,j,p[i],p[j]))))P.push(p);
assert(P.length===256,"support count");
let eqs=0;
for(let i of V)for(let j of V)if(i<j)for(let x of V)for(let y of V)if(x<y){
 let c=P.filter(p=>p[i]===x&&p[j]===y||p[i]===y&&p[j]===x).length;
 let q=dot(sub(i,j),sub(x,y)),num=q===0?0:q===2?4:2;
 assert(c*64===num*P.length,"pair law");
 eqs++
}
assert(eqs===784,"equation count");
if(typeof console!=="undefined")console.log({table,permutations:P.length,eqs});
