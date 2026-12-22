// Universal nonic e=4 catalecticant rank certificate.
// Primitive projective classes modulo 16; one each of the three mod-2 classes fixed.
// All operations are integers < 2^16; Node.js standard library only.
"use strict";
const M=16,m=9,e=4;
const assert=(b,s)=>{if(!b)throw Error(s||"assertion")};
function inv(a){for(let z=1;z<M;z+=2)if(a*z%M===1)return z;throw Error("nonunit");}
const choose=[1,9,36,84,126,126,84,36,9,1];
const mul=choose.map(x=>{let v=0;while(x%2===0){x/=2;v++;}assert(v<=2);return (1<<(2-v))*inv(x%M)%M;});
const roots=Array.from({length:M},(_,a)=>[1,a]).concat(Array.from({length:M/2},(_,a)=>[2*a,1]));
const cls=roots.map(([a,b])=>a%2?b%2:2);
let count=0, histogram={};
function rank(a){
  let c=[1];
  for(const i of a){const [x,y]=roots[i],b=Array(c.length+1).fill(0);
    for(let j=0;j<c.length;j++){b[j]=(b[j]+x*c[j])%M;b[j+1]=(b[j+1]+y*c[j])%M;}c=b;}
  const h=c.map((x,i)=>x*mul[i]%M);
  const A=Array.from({length:6},(_,r)=>h.slice(r,r+5));
  for(let k=0;k<5;k++){
    let i0=-1,j0=-1,u0=M;
    for(let i=k;i<6;i++)for(let j=k;j<5;j++){const x=A[i][j],v=x&-x;if(x&&v<u0){u0=v;i0=i;j0=j;}}
    if(i0<0)return k;
    [A[k],A[i0]]=[A[i0],A[k]];
    for(let i=0;i<6;i++)[A[i][k],A[i][j0]]=[A[i][j0],A[i][k]];
    const v=inv(A[k][k]/u0);
    for(let i=k+1;i<6;i++){assert(A[i][k]%u0===0);const r=A[i][k]/u0*v%M;
      for(let j=k;j<5;j++){assert(A[k][j]%u0===0);A[i][j]=(A[i][j]-r*A[k][j]+M*M)%M;}
      assert(A[i][k]===0);}
  }
  return 5;
}
function rec(a,min,nc){
  if(a.length===m){const r=rank(a);histogram[r]=(histogram[r]||0)+1;count++;assert(r===5,"singular residue: "+a);return;}
  for(let x=min;x<roots.length;x++)if(nc[cls[x]]<4){nc[cls[x]]++;a.push(x);rec(a,x,nc);a.pop();nc[cls[x]]--;}
}
rec([0,1,M],0,[1,1,1]);
assert(count===297216);
console.log(JSON.stringify({status:"PASS",modulus:M,normalized:count,histogram}));

