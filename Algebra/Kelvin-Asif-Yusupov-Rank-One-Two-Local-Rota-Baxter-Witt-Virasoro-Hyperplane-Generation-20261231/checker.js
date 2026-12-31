'use strict';
const assert=(x)=>{if(!x)throw Error('failed')};
const add=(A,B)=>{const c=new Map(A);for(const [i,[a,b]] of B){let [u,v]=c.get(i)||[0n,0n];c.set(i,[u+a,v+b])}return c};
const scale=(A,c,d=0n)=>new Map([...A].map(([i,[a,b]])=>{assert(b*d===0n);return [i,[a*c,b*c+a*d]]}));
const bracket=(A,B)=>{let c=new Map();for(const [i,[a,b]] of A){for(const[j,[u,v]]of B){assert(b*v===0n);c=add(c,new Map([[i+j,[(i-j)*a*u,(i-j)*(a*v+b*u)]]]))}}return c};
function same(A,B){const C=add(A,scale(B,-1n));return [...C.values()].every(([a,b])=>a===0n&&b===0n)}
for (let r=2n;r<=5n;r++){
 const x=new Map([[-r,[1n,0n]],[0n,[-1n,0n]]]);
 const Y=new Map([[r+1n,[r,0n]],[1n,[-(2n*r+1n),0n]],[0n,[r+1n,-(2n*r+1n)]]]);
 const lhs=add(add(bracket(x,Y),scale(Y,-(r+1n))),scale(x,r*(r+1n),-r*(2n*r+1n)));
 const rhs=new Map([[1n-r,[(r+1n)*(2n*r+1n),0n]],[0n,[-(r+1n)*(2n*r+1n),(2n*r+1n)**2n]]]);
 assert(same(lhs,rhs));
 for(let n=0;n<2;n++){const count=n===0?r-1n:r; const step=n===0?r:r-1n;let index=2n*r-1n;for(let j=0n;j<count;j++){assert(index>step);index+=step} assert(index===2n*r-1n+r*(r-1n))}
}
for(let a=0;a<26;a++){for(let b=0;b<26;b++){if(a!==b){let i=BigInt(a-13),j=BigInt(b-13); if(i===j)continue; const c=BigInt(a+1),d=BigInt(b+1); const L=(i,c)=>add(new Map([[i,[1n,0n]]]),new Map([[0n,[-c,0n]]]));const u=L(i,c),v=L(j,d);assert(same(add(add(bracket(u,v),scale(u,d*i)),scale(v,-c*j)),scale(L(i+j,c*d),i-j)))}}}
console.log('PASS 4 bracket identities, 8 paths and 650 multiplicative identities');
