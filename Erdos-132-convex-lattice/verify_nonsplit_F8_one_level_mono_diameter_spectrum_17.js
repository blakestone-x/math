'use strict';
const assert=require('node:assert/strict'),E=Array.from({length:64},(_,i)=>i);
function mul(a,b){let z=0;while(b){if(b&1)z^=a;a<<=1;if(a&64)a^=67;b>>=1;}return z;}
const M=E.map(a=>E.map(b=>mul(a,b)));
for(const a of E)for(const b of E)for(const c of E){
 assert.equal(M[a][b],M[b][a]);assert.equal(M[M[a][b]][c],M[a][M[b][c]]);assert.equal(M[a][b^c],M[a][b]^M[a][c]);}
for(const a of E.slice(1)){assert.equal(M[a][1],a);assert(M[a].includes(1));}
function pow(a,n){let z=1;while(n){if(n&1)z=M[z][a];a=M[a][a];n>>=1;}return z;}
const F=E.filter(a=>a&&pow(a,8)===a),N=E.map(a=>pow(a,9));
assert.deepEqual(F,[1,14,15,22,23,24,25]);
const fib=F.map(a=>E.filter(x=>N[x]===a));assert(fib.every(a=>a.length===9));
const Tr=x=>{let y=0;for(let i=0;i<6;i++){y^=x;x=M[x][x];}assert(y===0||y===1);return y;};
const U=fib.map(f=>fib.map(g=>{
 const A=g.map(t=>f.reduce((s,x)=>s+(Tr(M[x][t])?-1:1),0));assert(A.every(x=>x===A[0]));return A[0];
}));
assert.deepEqual(U,[[5,1,-3,-3,1,-3,1],[1,1,1,5,-3,-3,-3],[-3,1,-3,1,-3,1,5],[-3,5,1,-3,1,1,-3],[1,-3,-3,1,1,5,-3],[-3,-3,1,1,5,-3,1],[1,-3,5,-3,-3,1,1]]);
for(let i=0;i<7;i++)for(let j=0;j<7;j++){
 assert.equal(U.reduce((s,r)=>s+r[i]*r[j],0),64*(i===j)-9);
 assert.equal(U.reduce((s,r)=>s+r[i],0),-1);
}
const orbit=x=>[x,M[x][x],pow(x,4)].sort((a,b)=>a-b);
assert.deepEqual(orbit(14),[14,23,25]);assert.deepEqual(orbit(15),[15,22,24]);
const data=[];
for(const [m,w] of [[14,[1,0,0,0,2,0,3]],[15,[1,0,0,0,0,0,0]]]){
 const baseline=F.map(a=>a===1?4:a===m?36:18);
 const z0=F.map((r,q)=>153+2*U.reduce((s,x,i)=>s+x[q]*baseline[i],0));
 const C=U.map(r=>r.reduce((s,x,i)=>s+x*w[i],0));
 const upper=w.reduce((s,x,i)=>s+x*z0[i],0)+12*Math.max(...C),min=9*w.reduce((a,b)=>a+b,0);
 assert(upper<min);data.push({m,w,z0,C,upper,min});
}
assert.deepEqual(data.map(x=>[x.upper,x.min]),[[38,54],[-71,9]]);
console.log(JSON.stringify({F,U,data}));
