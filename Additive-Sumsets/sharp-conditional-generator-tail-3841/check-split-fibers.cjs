"use strict";
const assert=require("node:assert/strict");
const floor=(a,b)=>{assert(a%1===0&&b%1===0&&b>0);return (a-(a%b))/b-(a<0&&a%b!==0?1:0);};
const ceil=(a,b)=>-floor(-a,b);
const cmp=([a,b],[c,d])=>a*d-b*c;
let witnesses=0, latticeVectors=0, instances=0;
for(const d of [3,5,7,11]) for(let x=1;x<d;x++) for(let y=x+1;y<d;y++) for(const R of [2,3,5,8,13]){
  instances++;
  // v=(1/R,1/R), w=(-R/2,R/2); multiply lifts by 2Rd to work integrally.
  const T=(a,b)=>[-(d-x)*a-(d-y)*b,d*a,d*b,-x*a-y*b];
  const V=T(2,2), W=T(-R*R,R*R);
  const roots=W.map((u,i)=>V[i]>0?[-u,V[i]]:[u,-V[i]]);
  const a=[roots[0],roots[3]].sort(cmp), b=[roots[1],roots[2]].sort(cmp);
  const low=cmp(a[0],b[0])>0?a[0]:b[0], high=cmp(a[1],b[1])<0?a[1]:b[1];
  let count=0;
  for(let n=-R*R;n<=R*R;n++){
    latticeVectors++;
    const U=W.map((u,i)=>u+n*V[i]);
    const group=s=>V.filter((_,i)=>s*U[i]>0);
    const split=v=>v.some(x=>x<0)&&v.some(x=>x>0);
    const isSplit=split(group(1))&&split(group(-1));
    assert.equal(isSplit, cmp([n,1],low)>0&&cmp([n,1],high)<0);
    if(!isSplit)continue;
    count++;witnesses++;
    const H=U.reduce((sum,x)=>sum+Math.max(x,0),0), A=U.map(x=>Math.max(x,0));
    const hit=[];
    // For an orthant point of total H, the difference of interior coordinates is in [-H,H].
    // U_2-U_1=2dR^2, V_2-V_1=0. Then bound j from the first interior coordinate.
    const base=A[2]-A[1], step=U[2]-U[1];
    for(let i=ceil(-H-base,step);i<=floor(H-base,step);i++){
      const p=A[1]+i*U[1];
      for(let j=ceil(-p,V[1]);j<=floor(H-p,V[1]);j++)
        if(A.every((a,k)=>a+i*U[k]+j*V[k]>=0))hit.push([i||0,j||0]);
    }
    assert.deepEqual(hit,[[-1,0],[0,0]]);
  }
  assert.equal(count,Math.max(0,ceil(...high)-floor(...low)-1));
}
console.log({instances,latticeVectors,witnesses});

