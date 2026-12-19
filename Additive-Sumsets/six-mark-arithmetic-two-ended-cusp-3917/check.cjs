"use strict";
const assert=(x)=>{if(!x) throw Error("invariant");};
const d=(r,s)=>r.reduce((a,x,i)=>a+x*s[i],0n);
let charts=0,pairRanks=0,circuitPairs=0,window=0;
for(let M=9;M<=27;M++)for(let a=1;a<M-3;a++)for(let b=a+1;b<M-2;b++)for(let c=b+1;c<M-1;c++)for(let e=c+1;e<M;e++){
  if((a+3*b+7*c+11*e+13*M)%19)continue;
  const W=[0n,BigInt(a),BigInt(b),BigInt(c),BigInt(e),BigInt(M)], active=[1,2,3,4];
  const f=W.map((w,i)=>active.map(k=>i===0?(W[k]-W[5]):i===5?-W[k]:i===k?W[5]:0n));
  for (const [J,K] of [[[0,2,5],[1,3,4]],[[0,1,2],[3,4,5]],[[0,1,4],[2,3,5]]]){
    const circuit=(S)=>{const z=Array(6).fill(0n);const [i,j,k]=S;z[i]=W[j]-W[k];z[j]=W[k]-W[i];z[k]=W[i]-W[j];return z;};
    const x=circuit(J),y=circuit(K);
    assert(x.reduce((a,b)=>a+b,0n)===0n&&d(x,W)===0n&&y.reduce((a,b)=>a+b,0n)===0n&&d(y,W)===0n);
    for(const i of J)for(const j of K){assert(x[i]*y[j]!==0n&&x[j]===0n&&y[i]===0n);circuitPairs++;}
    const sum=active.map((_,k)=>K.reduce((v,j)=>v+f[j][k],0n));assert(sum.some(x=>x!==0n));
    for(const S of [J,K])for(let omit=0;omit<3;omit++){
      const rows=[sum,...S.filter((_,j)=>j!==omit).map(i=>f[i])];
      let minor=false;for(let x=0;x<4;x++){const [i,j,k]=[0,1,2,3].filter(y=>y!==x);const [a,b,c]=rows;
      if(a[i]*(b[j]*c[k]-b[k]*c[j])-a[j]*(b[i]*c[k]-b[k]*c[i])+a[k]*(b[i]*c[j]-b[j]*c[i])!==0n)minor=true;}
      assert(minor);pairRanks++;
    }
    charts++;
  }
}
for(let d=4n;d<=128n;d++){
 const k=4n*d*d;assert(d*d*(2n*k-2n*d+1n)*2n<k*k);
 const x=d/2n,y=d-x;assert(2n*d<=5n*x);
 const numer=d*(d-1n)-x*y;assert(numer<3n*x*y);
 window++;
}
assert(4n*136n<560n);
console.log({charts,pairRanks,circuitPairs,window});
