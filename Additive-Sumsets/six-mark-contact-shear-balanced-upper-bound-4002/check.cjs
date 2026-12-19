// Run with node; finite proof checks for the balanced six-mark shear.
"use strict";
const assert=require("node:assert/strict");
const H=(a,b)=>Math.max(Math.abs(a),Math.abs(b),Math.abs(a+b));
const N=([a,b,c,d])=>H(a,b)+H(c,d);
const dot=(u,v)=>u.reduce((s,x,i)=>s+x*v[i],0);
const mx=(A,x)=>A.map(r=>dot(r,x));
const E1=[[-23,1,-92,-75],[-1,-24,75,-17],[0,-79,0,0],[79,79,0,0]];
const B=[[28993,3087,-4423,-4242],[-3087,25906,4242,-181],[-79,-4345,29289,-3318],[4345,4266,3318,32607]];
const F=[[0,1,1,1],[1,1,-1,-1],[0,-1,-1,-1],[0,-1,0,1],[1,0,0,-1],[1,1,1,0],[1,1,-1,-1],[1,1,0,1],[0,-1,1,0],[1,0,-1,0],[1,1,1,0],[1,0,0,-1],[1,0,1,1],[0,-1,0,1],[1,0,-1,0]];
const forms=[[1,0],[0,1],[1,1],[-1,0],[0,-1],[-1,-1]];
const allowed=forms.flatMap(a=>forms.map(b=>[...a,...b]));
assert(F.every(f=>allowed.some(g=>f.every((z,j)=>z===g[j]))));
let veto=0,at5=[],at6=0;
for(let a=-6;a<=6;a++)for(let b=-6;b<=6;b++)for(let c=-6;c<=6;c++)for(let d=-6;d<=6;d++){
 const x=[a,b,c,d], k=N(x);if(k===0||k>6||x.find(z=>z!==0)<0)continue;
 const member=(a+24*b+4*c+17*d)%79===0;
 if(k<5){veto++;assert(!member);}
 else if(member){if(k===5)at5.push(x);else at6++;}
}
assert.equal(veto,330);assert.equal(at5.length,15);assert.equal(at6,0);
assert.equal(E1.reduce((s,r,j)=>s+r[j],0),-47);
at5.forEach((x,i)=>{
 assert.equal(dot(F[i],x),5);assert.equal(dot(F[i],mx(E1,x)),0);
 assert.equal(dot(F[i],mx(B,x)),150000);assert.equal(N(mx(B,x)),150000);
});
const E=B.map((r,i)=>r.map((z,j)=>z-(i===j?30000:0)));
const V=[[1,0],[1,-1],[0,-1],[-1,0],[-1,1],[0,1]].flatMap(([a,b])=>[[a,b,0,0],[0,0,a,b]]);
assert.equal(Math.max(...V.map(x=>N(mx(E,x)))),8439);
assert(7*(30000-8439)>150000);
function det(A){return A.length===1?A[0][0]:A[0].reduce((s,v,j)=>s+(j%2?-1n:1n)*v*det(A.slice(1).map(r=>r.filter((_,i)=>i!==j))),0n);}
const delta=det(B.map(r=>r.map(BigInt)));
assert.equal(delta,767090011230233488n);
assert.equal(79n*delta*31640625000000000000n,625n*30000n**4n*3787506930449277847n);
console.log("PASS: 330 exclusions, 15 contacts, empty shell 6, operator bound and determinant.");

const A=[[0n,1n,2n,4n],[-4n,2n,-1n,-4n],[0n,-1n,-3n,-1n],[1n,2n,2n,1n]];
const C=B.map(row=>A[0].map((_,j)=>row.reduce((z,v,i)=>z+BigInt(v)*A[i][j],0n)));
const Y=[[-1n,-2n,2n,1n]];
for(let k=0;k<3;k++)Y.push(C[0].map((_,j)=>Y.at(-1).reduce((s,v,i)=>s+v*C[i][j],0n)));
assert.deepEqual(Y[1],[267867n,-133963n,-90296n,135504n]);
assert.equal(det(Y),33503923107224952815335985434608n);
assert.equal(det(C),79n*delta);
console.log("PASS: optional primitive-family cyclic determinant.");
