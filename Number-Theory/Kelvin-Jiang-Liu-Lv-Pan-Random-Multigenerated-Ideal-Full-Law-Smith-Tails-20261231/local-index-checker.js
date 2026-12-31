"use strict";
// Exact finite local quotient-index comparison for order Z[2i], p=2.
function v2(x,k){if(x===0)return k;if(x<0)x=-x;let n=0;while(x%2===0&&n<k){x/=2;n++}return n}
let tuples=0,bins=0;
for (let t of [2,3]) for(let k=1;k<=(t===2?5:3);k++){
 const M=2**k,N=M*M,counts=Array(k).fill(0n),V=Array.from({length:N},(_,z)=>{let a=z%M,b=Math.floor(z/M);return [[a,b],[-4*b,a]]});
 function rec(i,vs){if(i===t){let e=k;for(let a=0;a<vs.length;a++)for(let b=a+1;b<vs.length;b++){let p=vs[a],q=vs[b];e=Math.min(e,v2(p[0]*q[1]-p[1]*q[0],k))}if(e<k)counts[e]++;return}for(let v of V)rec(i+1,vs.concat(v))}
 // Determinants with 2^k basis have valuation >=k, hence need not compute for e<k.
 rec(0,[]);let tot=BigInt(N)**BigInt(t),D=2n**BigInt(t);
 for(let e=0;e<k;e++){
 let num=e===0?D-1n:e===1?(D-1n)*(D-2n):2n*(D-1n)*D+(D-1n)*(D-2n);
 let den=e===0?D:e===1?D**3n:D**BigInt(e+2);
 if(counts[e]*den!==tot*num)throw Error(JSON.stringify({t,k,e,observed:String(counts[e])}));bins++}
 tuples+=Number(tot);
 console.log(JSON.stringify({t,k,counts:counts.map(String),total:String(tot),status:"PASS"}));
}
console.log(JSON.stringify({tuples,bins,status:"PASS"}));

