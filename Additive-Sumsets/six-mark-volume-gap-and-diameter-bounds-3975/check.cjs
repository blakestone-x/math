'use strict';
// Balanced six-mark volume witness. Verify the integer HNF lattice
// has no nonzero vector of gauge <4, then divide its basis by four.
const H=(x,y)=>Math.max(Math.abs(x),Math.abs(y),Math.abs(x+y));
let low=0,inL=0,contacts=0;
const member=(x,y,z,w)=>{const z3=z-w;if(z3%3)return false;const a3=z3/3;const z2=y-a3;if(z2%2)return false;return (x-z2-a3-3*w)%6===0;};
for(let x=-4;x<=4;x++)for(let y=-4;y<=4;y++)for(let z=-4;z<=4;z++)for(let w=-4;w<=4;w++){
 if(!(x||y||z||w))continue;
 const N=H(x,y)+H(z,w);
 if(N<4){low++;if(member(x,y,z,w))inL++;}
 if(N===4&&member(x,y,z,w))contacts++;
}
if(inL!==0||contacts===0||6*2*3!==36)throw Error('invalid witness');
console.log(JSON.stringify({lowNonzero:low,inL,contacts,index:36,scaledCovolume:'9/64'}));

{
'use strict';
const A=[[6,2,1,3],[0,2,1,0],[0,0,3,1],[0,0,0,1]];
const y=[-2,-3,2,1], u=[0,0,1,1], sum=a=>a.reduce((s,x)=>s+x,0), dot=(a,b)=>sum(a.map((x,i)=>x*b[i]));
const det=a=>a.length===1?a[0][0]:sum(a[0].map((x,i)=>(i%2?-1:1)*x*det(a.slice(1).map(r=>r.filter((_,j)=>j!==i)))));
const adj=A.map((_,i)=>A.map((_,j)=>( (i+j)%2?-1:1)*det(A.filter((_,k)=>k!==j).map(r=>r.filter((_,k)=>k!==i)))));
const rowMul=(y,A)=>A[0].map((_,i)=>dot(y,A.map(r=>r[i])));
const w=rowMul(y,A), p=rowMul(w,A), q=rowMul(p,A);
if(det(A)!==36||det([y,w,p,q])!==48||String(w)!=='-12,-10,1,-3')throw Error('cyclic-row determinant');
const test=[[1,0],[0,1],[1,-1],[-1,0],[0,-1],[-1,1]];
for(const v of test)for(const x of [[...v,0,0],[0,0,...v]])if(adj.some(r=>Math.abs(dot(r,x))>36))throw Error('gauge/inverse bound');
const upper=w.map((v,i)=>v-u[i]),lower=w.map((v,i)=>-v+u[i]-1);
if((4+sum(upper.map(Math.abs))+sum(lower.map(Math.abs)))/2!==27)throw Error('error norm');
console.log({det:det(A),w,krylovDet:det([y,w,p,q]),errorBound:27,gaugeInverse:'<=1'});

}
