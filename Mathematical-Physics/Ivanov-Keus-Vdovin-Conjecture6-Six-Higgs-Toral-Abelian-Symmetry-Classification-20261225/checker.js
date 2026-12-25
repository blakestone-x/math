// Run with Node.js; exact integer plus independent modular rank checks.
// All group arrays are finite direct products in mixed-radix encoding.
'use strict';
const assert=require('node:assert/strict');
const P=10007;
function rankInteger(A,d){
  const B=A.map(r=>r.map(BigInt));let k=0;
  for(let c=0;c<d&&k<B.length;c++){
    const j=B.findIndex((r,i)=>i>=k&&r[c]!==0n);
    if(j<0)continue;
    [B[j],B[k]]=[B[k],B[j]];
    for(let i=k+1;i<B.length;i++){
      const a=B[k][c],b=B[i][c];
      if(b===0n)continue;
      for(let l=c;l<d;l++) B[i][l]=a*B[i][l]-b*B[k][l];
    }k++;
  }return k;
}
const mod=x=>((x%P)+P)%P;
function inv(x){
  for(let j=1;j<P;j++)if(mod(x*j)===1)return j;
  throw Error('nonunit');
}
function rankModular(A,d){
  const B=A.map(r=>r.map(mod));let k=0;
  for(let c=0;c<d&&k<B.length;c++){
    const j=B.findIndex((r,i)=>i>=k&&r[c]!==0);
    if(j<0)continue;
    [B[j],B[k]]=[B[k],B[j]];
    let z=inv(B[k][c]);
    for(let l=c;l<d;l++)B[k][l]=mod(B[k][l]*z);
    for(let i=k+1;i<B.length;i++){
      const b=B[i][c];
      for(let l=c;l<d;l++) B[i][l]=mod(B[i][l]-b*B[k][l]);
    }k++;
  }return k;
}
function points(moduli){
  let a=[[]];for(const p of moduli)a=Array.from({length:p},(_,j)=>a.map(x=>[...x,j])).flat();
  return a;
}
function relationRows(S,moduli){
  const N=S.length,B=new Map();
  // Each unordered pair including repeats gives its barycentric count vector.
  for(let i=0;i<N;i++)for(let j=i;j<N;j++){
    const key=S[i].map((x,k)=>(x+S[j][k])%moduli[k]).join(',');
    const v=Array(N).fill(0); v[i]++;v[j]++;
    if(!B.has(key))B.set(key,[]);B.get(key).push(v);
  }
  const A=[];
  for(const b of B.values())for(let i=1;i<b.length;i++)
    A.push(b[i].map((x,j)=>x-b[0][j]).slice(1));
  return A;
}
function hist(moduli,base,N){
  const all=points(moduli),out=Array(N).fill(0);
  function walk(S,next){
    if(S.length<N){for(let i=next;i<all.length;i++)walk([...S,all[i]],i);return}
    const A=relationRows(S,moduli),a=rankInteger(A,N-1),b=rankModular(A,N-1);
    assert.equal(a,b);out[a]++;
  }walk(base,0);return out;
}
const cases=[
  [[3,3,3],[[0,0,0],[1,0,0],[0,1,0],[0,0,1]],[0,25,194,132,27,0]],
  [[5,5],[[0,0],[1,0],[0,1]],[0,15,587,1768,555,0]],
  [[3,9],[[0,0],[0,1],[1,0]],[0,125,1230,1700,599,0]],
  [[3,9],[[0,0],[0,1],[1,1]],[0,125,1230,1700,599,0]],
  [[3,9],[[0,0],[0,1],[1,2]],[0,105,1112,1849,588,0]],
];
let total=0;
for(const [moduli,base,expect] of cases){
  const h=hist(moduli,base,6);assert.deepEqual(h,expect);total+=h.reduce((a,b)=>a+b,0);
  console.log(JSON.stringify({moduli,base,ranks:h}));
}
assert.equal(total,14265);
let exceptional=[];
function invFacts(L,prod,cost){
  for(let m=L.at(-1)??2;m*prod<=32;m++){
    if(L.length&&m%L.at(-1)!==0)continue;
    let r=[...L,m],c=cost;
    let x=1;while(x<m){x*=2;c++}
    if(c>5)exceptional.push(r);
    invFacts(r,m*prod,c);
  }
}
invFacts([],1,0); assert.deepEqual(exceptional,[[3,3,3],[3,9],[5,5]]);
console.log('PASS',total,'normalized tuples; three exceptional groups',JSON.stringify(exceptional));
