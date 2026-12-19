"use strict";
const A=[[2,3,2],[2,-2,-3],[1,2,-2]];
const contacts=[[0,0,1],[0,1,0],[1,-1,0],[1,-1,1],[1,0,0],[1,0,1]];
const kink=[0,1,1];
const dot=(a,b)=>a.reduce((t,v,i)=>t+v*b[i],0);
const mul=(M,v)=>M.map(r=>dot(r,v));
const cross=([a,b,c],[d,e,f])=>[b*f-c*e,c*d-a*f,a*e-b*d];
const det=M=>dot(M[0],cross(M[1],M[2]));
const inc=(A,D)=>A.map((r,i)=>r.map((x,j)=>x+D[i][j]));
const scale=(A,s)=>A.map(r=>r.map(x=>s*x));
const signed=(x,y,z)=>[x,y,z,z,x+y];
const norm2=v=>signed(...v).reduce((a,x)=>a+Math.abs(x),0);
const A1=[[3,-1,-7],[0,0,0],[-3,1,0]];
let checks=0;
function assert(c){if(!c)throw Error("Failed check "+checks);checks++}
assert(det(A)===35);
for(const m of contacts){
  const [x,y,z]=mul(A,m), before=signed(x,y,z);
  const [X,Y,Z]=mul(inc(scale(A,25),A1),m);
  const after=[25*X,25*Y,25*Z,25*Z+Y,25*X+24*Y];
  assert(before.every((v,j)=>v*after[j]>0));
  assert(norm2([x,y,z])===10);
  assert(after.reduce((u,v)=>u+Math.abs(v),0)===6250);
}
const [X,Y,Z]=mul(inc(scale(A,25),A1),kink);
assert(X===117&&Y===-125&&Z===1); // scaled kink (5-8s,-5,s)
assert(norm2(mul(A,kink))===10);
for(const s of [-1,0,1]){
  // The middle row is constant; a match at three points proves the degree-two identity.
  assert(det(inc(A,scale(A1,s)))===35+12*s+28*s*s);
}
const cofactor=[cross(A[1],A[2]),cross(A[2],A[0]),cross(A[0],A[1])];
const cofactorT=cofactor[0].map((_,i)=>cofactor.map(v=>v[i]));
for(let n=0;n<9;n++){
  const D=A.map((r,i)=>r.map((_,j)=>+(3*i+j===n)));
  const residuals=contacts.map(m=>{
    const b=signed(...mul(A,m)), v=signed(...mul(D,m));
    return dot(b.map(Math.sign),v);
  });
  assert(dot([4,4,3,3,4,3],residuals)===2*cofactor.flat()[n]);
}
const chart2=([d,e,f])=>{
  const z=d-e-f,w=-d+e-f;
  return [[-2*d-z,-w,2*d+2*z-2*f],[2*d,2*e,2*f],[z,w,-2*f]];
};
const quad2=([d,e,f])=>11*d*d+2*e*e+10*f*f-7*d*e+d*f-4*e*f;
const Q4=[[22,-7,1],[-7,4,-4],[1,-4,20]];
assert(Q4[0][0]===22&&22*4-49===39&&det(Q4)===480);
for(let d=-4;d<=4;d++)for(let e=-4;e<=4;e++)for(let f=-4;f<=4;f++){
  const v=[d,e,f], C=chart2(v), A2=scale(A,2);
  const p=det(inc(A2,C)),q=det(inc(A2,scale(C,-1))),r=det(inc(A2,scale(C,2)));
  assert(p+q===560+8*quad2(v));
  assert(r-280-16*quad2(v)===8*(p-280-4*quad2(v)));
}
// A degree-three homogeneous determinant identity checked on this tensor grid
// also follows by interpolation (the degree in each variable is at most three).
const key=v=>v.join(",");
const con=new Set([...contacts,kink].flatMap(v=>[key(v),key(v.map(z=>-z))]));
for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
  const m=[a,b,c];if(m.some(Boolean))assert(norm2(mul(A,m))>=(con.has(key(m))?10:12));
}
const F=[];
for(let sign=0;sign<32;sign++){
  const a=[1,2,4,8,16].map(x=>sign&x?1:-1);
  F.push([a[0]+a[4],a[1]+a[4],a[2]+a[3]]);
}
let feasible=0;
for(let i=0;i<32;i++)for(let j=i+1;j<32;j++)for(let k=j+1;k<32;k++){
  const B=[F[i],F[j],F[k]],d=det(B); if(!d)continue;
  const R=[cross(B[1],B[2]),cross(B[2],B[0]),cross(B[0],B[1])];
  const v=R[0].map((_,l)=>2*Math.sign(d)*(R[0][l]+R[1][l]+R[2][l]));
  if(F.every(f=>dot(f,v)<=2*Math.abs(d))){
    feasible++;
    for(const row of cofactorT)assert(Math.abs(dot(row,v))<=10*Math.abs(d));
  }
}
console.log({checks,feasibleVertexTriples:feasible});
