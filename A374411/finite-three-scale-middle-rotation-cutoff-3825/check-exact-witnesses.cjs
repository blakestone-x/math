// Finite three-scale corridor: exact last-collision witnesses (Node.js).
const assert = require("node:assert/strict");
// Represent a+b phi, phi=(1+sqrt(5))/2, by BigInt pairs.
const sign=([a,b])=>{
  const x=2n*a+b, y=b;
  if(!x) return y>0n?1:y<0n?-1:0;
  if(!y || (x>0n)===(y>0n)) return x>0n?1:-1;
  return (x*x>5n*y*y ? x : y)>0n?1:-1;
};
const sub=([a,b],[c,d])=>[a-c,b-d], mul=(h,[a,b])=>[h*a,h*b];
const add=([a,b],[c,d])=>[a+c,b+d];
function slope(prefix) {
  let N=[0n,1n], D=[1n,0n]; // tail phi
  for(const x of [...prefix].reverse()) [N,D]=[[BigInt(x)*N[0]+D[0],BigInt(x)*N[1]+D[1]],N];
  assert(sign(D)>0); return [N,D];
}
function orbit(n,prefix) {
  const [N,D]=slope(prefix);
  const arr=[];
  for(let i=1;i<=n;i++) {
    const u=mul(BigInt(i),N);
    let l=0,r=i+1;
    while(r-l>1){const m=(r+l)>>1;if(sign(sub(u,mul(BigInt(m),D)))>=0)l=m;else r=m;}
    const e=sub(u,mul(BigInt(l),D));
    assert(sign(e)>0 && sign(sub(e,D))<0);
    arr.push([i,e]);
  }
  return arr.sort((a,b)=>sign(sub(a[1],b[1]))).map(([i])=>i);
}

function error(d,N,D) {
  const u=mul(BigInt(d),N);
  let lo=0,hi=d+1;
  while(hi-lo>1){const m=(lo+hi)>>1;if(sign(sub(u,mul(BigInt(m),D)))>=0)lo=m;else hi=m;}
  const e=sub(u,mul(BigInt(lo),D));
  return sign(sub(mul(2n,e),D))>0?sub(e,D):e;
}
const abs=x=>sign(x)>0?x:mul(-1n,x);
function quadCutoff({prefix,p,q,Q,k,r,S,t,Mq,Mr,Mp,H}) {
  const [Num,Den]=slope(prefix);
  function swapScale(d,e){
    const L=abs(error(d,Num,Den)), ell=abs(error(e,Num,Den)), m=k-d+2;
    const floor=h=>{let b=0;while(sign(sub(mul(BigInt(h),ell),mul(BigInt(b+1),L)))>0)b++;return b;};
    const J=h=>h>0?h*e+(floor(h)+1)*d:h*e-floor(-h)*d;
    let M=0,x=0;
    for(let j=1;j<m;j++){const candidate=J(m-j)-J(-j);if(candidate>M){M=candidate;x=-J(-j);}}
    return {M,x,L};
  }
  const u=swapScale(q,Q),v=swapScale(r,S);
  
  const Pp=swapScale(p,q), T=swapScale(t,r), W=[u,v,Pp].reduce((x,y)=>x.M>=y.M?x:y), N=W.M, d=W===u?q:W===v?r:p, n=N-1,y=W.x+d; assert(N>T.M);
  const A=Math.floor((k-p)/q), sigma=sub(abs(error(p,Num,Den)),mul(BigInt(A),u.L));
  const h0=Math.max(Math.floor(k/2)+1,k-(q-r)+2);
  const cyc=orbit(N,prefix).map(i=>{const e=error(i,Num,Den);return sign(e)<0?add(e,Den):e;});
  cyc.push(...cyc.map(e=>add(e,Den)));
  let minCount=N,j=1;
  for(let i=0;i<N;i++){
    j=Math.max(j,i+1);
    while(j<i+N && sign(sub(sub(cyc[j],cyc[i]),sigma))<=0)j++;
    minCount=Math.min(minCount,j-i-1);
  }
  
  assert(3*minCount>k); assert(2*minCount+r-2>k); assert(q+minCount-Math.floor(k/r)>k);
  const order=orbit(n,prefix), orient=sign(error(d,Num,Den)), common=[];
  for(let z=1;z<=n;z++){
    if(W.x<z&&z<y){common.push(z);continue;}
    if(z===W.x||z===y)continue;
    const a=z-W.x, e=mul(BigInt(orient*Math.sign(a)),error(Math.abs(a),Num,Den));
    if(sign(e)>0&&sign(sub(e,W.L))<0)common.push(z);
  }
  assert.equal(common.length,k-1);
  function pattern(omitted){
    const om=new Set(omitted),a=Array.from({length:n},(_,i)=>i+1).filter(z=>!om.has(z)), ranks=new Map(a.map((z,i)=>[z,i]));
    const cyc=order.filter(z=>ranks.has(z)).map(z=>ranks.get(z)),h=cyc.indexOf(0);
    return [cyc.slice(h).concat(cyc.slice(0,h)),a.reduce((j,z)=>j+z,0)];
  }
  const [P,U]=pattern([...common,W.x]),[R,V]=pattern([...common,y]);
  assert.deepEqual(P,R);assert.equal(U-V,d);assert(n-k>d);
  return {prefix,p,q,Q,k,r,S,Mq:u.M,Mr:v.M,Mp:Pp.M,Mt:T.M,N,arcMinimum:minCount,required:h0,winningDisplacement:d,witnessSize:n};
}
const tests=[
 [{prefix:[0,4,3,1,1,1],p:17,q:30,Q:47,k:30,r:13,S:17,t:4},[124,479,620,436,15,619]],
 [{prefix:[0,8,1,1,1,1],p:17,q:26,Q:43,k:26,r:9,S:17,t:8},[112,431,405,284,11,430]],
 [{prefix:[0,4,3,1,1,1],p:17,q:30,Q:47,k:42,r:13,S:17,t:4},[928,787,1099,620,27,1098]],
];
for(const [setup,expected] of tests){
  const z=quadCutoff(setup);
  assert.deepEqual([z.Mq,z.Mr,z.Mp,z.Mt,z.arcMinimum,z.witnessSize],expected);
  console.log(z);
}

const sweep={total:0,oldGateFails:0,oldFiniteFails:0,win:{p:0,q:0,r:0}};
for(let t=2;t<=5;t++) for(let v=1;v<=3;v++){
  const r=t*v+1;
  if(r<5)continue;
  const p=r+t,q=p+r;
  for(const a of [1,2,5]) for(const s of [0,p-1]){
    const z=quadCutoff({prefix:[0,t,v,1,1,a],p,q,Q:a*q+p,k:q+s,r,S:p,t});
    sweep.total++;
    sweep.oldGateFails+=z.arcMinimum<z.required;
    sweep.oldFiniteFails+=r<=4*t;
    const w=z.winningDisplacement===q?"q":z.winningDisplacement===p?"p":"r";
    sweep.win[w]++;
  }
}
assert.deepEqual(sweep,{total:60,oldGateFails:12,oldFiniteFails:60,win:{p:23,q:28,r:9}});
console.log(sweep);
