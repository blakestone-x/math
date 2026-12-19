// First-window small-denominator supplement: exact last-collision witnesses (Node.js).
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
function quadCutoff({prefix,p,q,Q,k,r,mode}) {
  const [Num,Den]=slope(prefix);
  function swapScale(d,e){
    const L=abs(error(d,Num,Den)), ell=abs(error(e,Num,Den)), m=k-d+2;
    const floor=h=>{let b=0;while(sign(sub(mul(BigInt(h),ell),mul(BigInt(b+1),L)))>0)b++;return b;};
    const J=h=>h>0?h*e+(floor(h)+1)*d:h*e-floor(-h)*d;
    let M=0,x=0;
    for(let j=1;j<m;j++){const candidate=J(m-j)-J(-j);if(candidate>M){M=candidate;x=-J(-j);}}
    return {M,x,L};
  }
  const u=swapScale(q,Q),v=r?swapScale(r,p):null,w=swapScale(p,q);
  
  const W=(mode==='low'?[u,w]:mode==='dual'?[u,v]:[u,v,w]).reduce((best,f)=>f.M>best.M?f:best), N=W.M, d=W===u?q:W===v?r:p, n=N-1,y=W.x+d;
  const sigma=w.L;
  const h0=Math.max(Math.floor(k/2)+1,k-(q-r)+2);
  const cyc=orbit(N,prefix).map(i=>{const e=error(i,Num,Den);return sign(e)<0?add(e,Den):e;});
  cyc.push(...cyc.map(e=>add(e,Den)));
  function minimum(length) {
    let out=N,j=1;
    for(let i=0;i<N;i++){
      j=Math.max(j,i+1);
      while(j<i+N && sign(sub(sub(cyc[j],cyc[i]),length))<=0)j++;
      out=Math.min(out,j-i-1);
    }
    return out;
  }
  const minCount=minimum(sigma), minL=minimum(u.L), m=p+(k-q)+2;
  assert(minCount>=k-p+1); assert(minL>=k-q+1);
 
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
  return {prefix,p,q,Q,k,r,Mq:u.M,Mr:v?.M,Mp:w.M,N,arcMinimum:minCount,minL,hard:2*minCount<=m,required:h0,winningDisplacement:d,witnessSize:n};
}
let count=0;
for(const a of [1,2,3,7]) for(const tail of [[1,1],[1,8],[2,1],[7,1]]){
  for(const [pre,p,q,r,fixed] of [
    [[0,2],1,2,0,"low"], [[0,3],1,3,0,"low"], [[0,5],1,5,0,"low"],
    [[0,2,1],2,3,1,"high"], [[0,3,1],3,4,1,"high"], [[0,4,1],4,5,1,"high"],
    [[0,2,1,1],3,5,2,"middle"], [[0,3,1,1],4,7,3,"middle"], [[0,2,1,1,1],5,8,3,"middle"],
    [[0,4,1,1],5,9,4,"middle"], [[0,3,1,1,1],7,11,4,"middle"]
  ]){
    const mode=fixed==="high" ? (a===1?"tri":"dual"):fixed==="middle"?"tri":fixed;
    for(let s=0;s<p;s++){quadCutoff({prefix:[...pre,a,...tail],p,q,Q:a*q+p,k:q+s,r,mode}); count++;}
  }
}
console.log({windows:count});
