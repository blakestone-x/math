'use strict';
const assert=require('node:assert/strict');
// Exact calculations in Q[s]/(s^3+s^2-2s-1), s=2 cos(2 pi/7).
function mul(A,B){
 const C=[0,0,0,0,0];for(let i=0;i<3;i++)for(let j=0;j<3;j++)C[i+j]+=A[i]*B[j];
 for(let i=4;i>=3;i--){const q=C[i];C[i-3]+=q;C[i-2]+=2*q;C[i-1]-=q;C[i]=0;}
 return C.slice(0,3);
}
const sub=(a,b)=>a.map((x,i)=>x-b[i]),eq=(a,b)=>a.every((x,i)=>x===b[i]);
// Increasing order c3,c2,c1,c0, by monotonicity of cosine on [0,pi].
const C=[[1,-1,-1],[-2,0,1],[0,1,0],[2,0,0]];
const T=[[0,1,2],[0,1,3],[0,2,3],[1,2,3]].map(S=>{
 const [a,b,c]=S.map(i=>C[i]);return {S,num:sub(b,a),den:sub(c,a)};
});
let inc=0,rev=0;
for(let i=0;i<4;i++)for(let j=0;j<4;j++){
 const x=T[i],y=T[j],z=mul(x.num,y.den);
 if(eq(z,mul(y.num,x.den))){assert.equal(i,j);inc++;}
 if(eq(z,mul(sub(y.den,y.num),x.den)))rev++;
}
assert.equal(inc,4);assert.equal(rev,0);
console.log(JSON.stringify({orderedTriples:T.map(x=>x.S),increasingMatches:inc,reversingMatches:rev}));
