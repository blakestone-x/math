// Independent exact terminating-grid audit; run with Node.js.
// Expected: {cases:434,pts:2128378,atoms:2240,varChecks:434}
let cases=0,pts=0,atoms=0,varChecks=0;
for(let r=2;r<=8;r++) for(let n=1;n<=5;n++) for(let mask=0;mask<2**n;mask++){
 const sg=Array.from({length:n},(_,j)=>(mask>>j)&1?-1:1),N=r**n;
 const direct=new Map();
 for(let a=0;a<N;a++){
  let D=0;
  for(let j=0;j<n;j++){const den=r**(n-j),b=a%den;D+=sg[j]*(2*b<den?1:-1)}
  direct.set(D,(direct.get(D)||0n)+1n);pts++;
 }
 let dp=new Map([["1,0",1n]]);
 for(let j=n-1;j>=0;j--){
  const q=new Map();
  for(const [k,c] of dp){
   const [next,D]=k.split(",").map(Number);
   for(const v of [-1,1]){
    const m=r%2?(r+v*next)/2:r/2,z=v+","+(D+sg[j]*v);
    q.set(z,(q.get(z)||0n)+c*BigInt(m));
   }
  }
  dp=q;
 }
 const dist=new Map();
 for(const [k,c] of dp){const D=Number(k.split(",")[1]);dist.set(D,(dist.get(D)||0n)+c)}
 for(const [D,c] of direct){if(dist.get(D)!==c)throw Error("bad law");atoms++}
 if(direct.size!==dist.size)throw Error("extra atoms");
 let sum=0n,sq=0n;
 for(const [D,c] of direct){sum+=BigInt(D)*c;sq+=BigInt(D*D)*c}
 const M=BigInt(N),R=BigInt(r);let z=0n,V=0n;
 for(let j=0;j<n;j++){
  z=BigInt(sg[j])*R**BigInt(j)+(r%2?z:0n);
  V+=z*z*R**BigInt(2*(n-1-j));
 }
 V*=r%2?R*R-1n:R*R;
 if(sq*M-sum*sum!==V)throw Error("bad variance");
 varChecks++;cases++;
}
console.log({cases,pts,atoms,varChecks});
