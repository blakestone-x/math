// Exact checker for a faithful nonadditive H(2,4) unit framework in R^3.
// No approximations. Scaled coordinates Z=15 F/a, a=1/(2 sqrt(2)).
// Thus unit distance in F means squared distance 1800 in Z.
// Each coordinate Z represented as integer pair [A,B] for A+B sqrt(3).
"use strict";
const E = [[1n,1n,1n],[1n,-1n,-1n],[-1n,1n,-1n],[-1n,-1n,1n]];
function cross(a,b){
 return [a[1]*b[2]-a[2]*b[1],a[2]*b[0]-a[0]*b[2],a[0]*b[1]-a[1]*b[0]];
}
function pos(i,j){
 const x=E[i],y=E[j],z=cross(y,x);
 return i===j ? x.map(v=>[26n*v,0n]) : x.map((v,k)=>[9n*(v+y[k]),4n*z[k]]);
}
function dist2(A,B){
 let u=0n,v=0n;
 for(let k=0;k<3;k++){
  const x=A[k][0]-B[k][0],y=A[k][1]-B[k][1];
  u+=x*x+3n*y*y; v+=2n*x*y;
 }
 return [u,v];
}
const P=[];
for(let i=0;i<4;i++)for(let j=0;j<4;j++)P.push({i,j,z:pos(i,j)});
let tested=0,edges=0,nonedges=0,collisions=0;
for(let a=0;a<16;a++)for(let b=a+1;b<16;b++){
 const A=P[a],B=P[b],[u,v]=dist2(A.z,B.z);
 const adj=A.i===B.i||A.j===B.j, unit=u===1800n&&v===0n;
 if(u===0n&&v===0n)collisions++;
 if(adj!==unit) throw Error("Unit-distance mismatch for tuples "+a+","+b+" with squared form "+u+"+"+v+" sqrt(3)");
 tested++; if(adj)edges++;else nonedges++;
}
if(collisions!==0||edges!==48||nonedges!==72||tested!==120)throw Error("Unexpected counts");
let mixed=false; const add=[],sub=[];
for(let i=1;i<4;i++)for(let j=1;j<4;j++)for(let k=0;k<3;k++)for(let z=0;z<2;z++)
 if(pos(i,j)[k][z]-pos(i,0)[k][z]-pos(0,j)[k][z]+pos(0,0)[k][z]!==0n)mixed=true;
if(!mixed)throw Error("Position unexpectedly additive");
console.log("PASS: all "+tested+" pairs; "+edges+" edges, "+nonedges+" nonedges, "+collisions+" collisions; nonzero mixed difference.");
