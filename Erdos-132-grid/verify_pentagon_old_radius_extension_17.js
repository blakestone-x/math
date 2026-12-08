'use strict';
// Exact pentagon-color clique and extension check, no external inputs.
const assert=require('node:assert/strict');
function gcd(a,b){if(a<0n)a=-a;if(b<0n)b=-b;while(b)[a,b]=[b,a%b];return a;}
function q(a,b=0,d=1){[a,b,d]=[a,b,d].map(BigInt);assert(d!==0n);if(d<0n)[a,b,d]=[-a,-b,-d];const g=gcd(gcd(a,b),d);return [a/g,b/g,d/g];}
const a=(x,y)=>q(x[0]*y[2]+y[0]*x[2],x[1]*y[2]+y[1]*x[2],x[2]*y[2]);
const n=x=>q(-x[0],-x[1],x[2]), u=(x,y)=>a(x,n(y));
const m=(x,y)=>q(x[0]*y[0]+5n*x[1]*y[1],x[0]*y[1]+x[1]*y[0],x[2]*y[2]);
const inv=x=>q(x[0]*x[2],-x[1]*x[2],x[0]**2n-5n*x[1]**2n);
const div=(x,y)=>m(x,inv(y)),dbl=x=>a(x,x),zero=x=>x[0]===0n&&x[1]===0n;
const eq=(x,y)=>String(x)===String(y);
const s=q(5,-1,2),t=q(5,1,2),D=q(5,1,8),r=[s,t];
const norm=([x,y])=>a(m(x,x),m(D,m(y,y)));
const dist=(x,y)=>norm([u(x[0],y[0]),u(x[1],y[1])]);
const V=[
 [[1],[0]],[[-1,1,4],[1]],[[-1,-1,4],[-1,1,2]],
 [[-1,-1,4],[1,-1,2]],[[-1,1,4],[-1]]
].map(z=>z.map(x=>q(...x)));
for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)
 assert.deepEqual(dist(V[i],V[j]),j-i===1||j-i===4?s:t);
// Enumerate all two-color masks on K4 using the Gram matrix based at vertex 0.
const pairs=[];for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)pairs.push([i,j]);
function det(G){
 const v=(a,b,c)=>m(m(G[0][a],G[1][b]),G[2][c]);
 return u(a(a(v(0,1,2),v(1,2,0)),v(2,0,1)),a(a(v(2,1,0),v(1,0,2)),v(0,2,1)));
}
const good=[];
for(let b=0;b<64;b++){
 const W=Array.from({length:4},()=>Array(4).fill(q(0)));
 for(let j=0;j<6;j++){const [i,k]=pairs[j];W[i][k]=W[k][i]=r[b>>j&1];}
 const G=Array.from({length:3},(_,i)=>Array.from({length:3},(_,j)=>u(a(W[0][i+1],W[0][j+1]),W[i+1][j+1])));
 if(zero(det(G)))good.push(b);
}
const masks=new Set();
function perm(l){
 if(l.length===4){let b=0;for(let j=0;j<6;j++){const [i,k]=pairs[j];if(eq(dist(V[l[i]],V[l[k]]),t))b|=1<<j;}masks.add(b);return;}
 for(let i=0;i<4;i++)if(!l.includes(i))perm([...l,i]);
}
perm([]);
assert.deepEqual(good,[...masks].sort((x,y)=>x-y));
assert.equal(good.length,12);
// For an outsider seeing at least three anchors at old radii, fix any
// such triple and all 2^3 radius choices, solve exactly, and deduplicate.
const newPoints=new Set();
let assignments=0;
for(let i=0;i<4;i++)for(let j=i+1;j<4;j++)for(let k=j+1;k<4;k++){
 const [A,B,C]=[V[i],V[j],V[k]];
 const a1=dbl(u(B[0],A[0])),b1=m(D,dbl(u(B[1],A[1]))),a2=dbl(u(C[0],A[0])),b2=m(D,dbl(u(C[1],A[1])));
 const det=u(m(a1,b2),m(a2,b1));assert(!zero(det));
 for(let z=0;z<8;z++){
  assignments++;
  const x=r[z&1],y=r[z>>1&1],w=r[z>>2&1];
  const c1=a(u(norm(B),norm(A)),u(x,y)),c2=a(u(norm(C),norm(A)),u(x,w));
  const X=[div(u(m(c1,b2),m(c2,b1)),det),div(u(m(a1,c2),m(a2,c1)),det)];
  if(!eq(dist(X,A),x)||!eq(dist(X,B),y)||!eq(dist(X,C),w))continue;
  if(V.slice(0,4).some(Y=>String(Y)===String(X)))continue;
  newPoints.add(String(X));
 }
}
assert.equal(assignments,32);
assert.deepEqual([...newPoints],[String(V[4])]);
console.log(JSON.stringify({maskCount:64,realizableMasks:good,assignments,outsiders:[...newPoints]}));
