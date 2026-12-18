// Exact finite regression for the one-residue-pair cutoff. Node.js, no dependencies.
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
function tail({prefix,p,q,Q,k,Mwanted,eligibleWanted,arcOnly=false}) {
  const [N,D]=slope(prefix), r=Math.min(p,q-p), A=Math.floor((k-p)/q);
  const qe=error(q,N,D), orient=BigInt(sign(qe));
  const L=abs(qe),ell=abs(error(Q,N,D)),delta=abs(error(p,N,D));
  const mu=sign(sub(ell,sub(L,ell)))>=0?ell:sub(L,ell);
  const sigma=sub(delta,mul(BigInt(A),L));
  const C=mul(BigInt(k+1),mu);
  assert(Q>2*q && p<q && q<=k && k<Q);
  const meshPass=sign(sub(mul(BigInt(k-r+2),mu),sigma))<=0;
  assert(sign(sub(mul(2n,C),D))<=0);
  assert(sign(sub(delta,add(C,mul(BigInt(Math.floor(k/q)),L))))<0); // Not in 3794.
  const eligible=[];
  for(let d=1;d<=k;d++){
    const e=mul(orient,error(d,N,D));
    if(d%q && sign(sub(abs(e),C))<0){
      eligible.push(d); const mod=d%q;
      assert(mod===p||mod===q-p);
      assert(sign(e)===(mod===p?-1:1));
      assert(sign(sub(abs(e),sigma))>=0);
    }
  }
  assert.deepEqual(eligible,eligibleWanted);
  const floor=h=>{let b=0;while(sign(sub(mul(BigInt(h),ell),mul(BigInt(b+1),L)))>0)b++;return b;};
  const J=h=>h>0?h*Q+(floor(h)+1)*q:h*Q-floor(-h)*q;
  const m=k-q+2;
  let M=0,chosen;
  for(let j=1;j<m;j++){const s=J(m-j)-J(-j);if(s>M){M=s;chosen=j;}}
  assert.equal(M,Mwanted);
  let arcMinimum;
  if (arcOnly) {
    assert(!meshPass);
    assert(sign(sub(mul(BigInt(M),sigma),mul(BigInt(k-r+2*A+3),D)))>=0);
    const cyc=orbit(M,prefix).map(i=>{const e=error(i,N,D);return sign(e)<0?add(e,D):e;});
    cyc.push(...cyc.map(e=>add(e,D)));
    arcMinimum=M;
    let j=1;
    for(let i=0;i<M;i++){
      j=Math.max(j,i+1);
      while(j<i+M && sign(sub(sub(cyc[j],cyc[i]),sigma))<=0)j++;
      arcMinimum=Math.min(arcMinimum,j-i-1);
    }
    assert(arcMinimum>=k-r+2);
  } else assert(meshPass);
  const n=M-1,x=-J(-chosen),y=x+q,common=[];
  const order=orbit(n,prefix);
  for(let z=1;z<=n;z++){
    if(x<z&&z<y){common.push(z);continue;}
    if(z===x||z===y)continue;
    const d=z-x;
    const ef=mul(orient,error(Math.abs(d),N,D));
    const clockwise=d>0?ef:mul(-1n,ef);
    if(sign(clockwise)>0 && sign(sub(clockwise,L))<0)common.push(z);
  }
  assert.equal(common.length,k-1);
  function pattern(omitted) {
    const exclude=new Set(omitted),a=Array.from({length:n},(_,i)=>i+1).filter(i=>!exclude.has(i));
    const rank=new Map(a.map((v,i)=>[v,i])), b=order.filter(i=>rank.has(i)).map(v=>rank.get(v)), head=b.indexOf(0);
    return [b.slice(head).concat(b.slice(0,head)),a];
  }
  const [pa,aa]=pattern([...common,x]), [pb,bb]=pattern([...common,y]);
  assert.deepEqual(pa,pb);
  assert.notDeepEqual(aa.map(i=>i-aa[0]),bb.map(i=>i-bb[0]));
  console.log({p,q,Q,k,eligible,M,witnessSize:n,arcMinimum});
}
for(const x of [
  {prefix:[0,2,1,1,1,4],p:5,q:8,Q:37,k:8,Mwanted:82,eligibleWanted:[5]},
  {prefix:[0,2,1,1,1,1,6],p:8,q:13,Q:86,k:13,Mwanted:185,eligibleWanted:[5,8]},
  {prefix:[0,2,1,1,1,1,13],p:8,q:13,Q:177,k:23,Mwanted:2228,eligibleWanted:[5,8,21]},
  {prefix:[0,2,1,1,1,1,1,8],p:13,q:21,Q:181,k:21,Mwanted:383,eligibleWanted:[8,13],arcOnly:true},
])tail(x);

function belowCrossing() {
  const prefix=[0,2,1,1,1,1,1,4], q=21, p=13, Q=97, k=21, r=q-p, M=2*Q+q, n=230,x=1,y=x+r;
  const [N,D]=slope(prefix), e=error(r,N,D), es=sign(e), w=abs(e);
  assert(n>=M);
  const overlap=[];
  for(let z=1;z<=n;z++){
    if(x<z&&z<y){overlap.push(z);continue;}
    if(z===x||z===y)continue;
    const d=z-x;
    const phase=mul(BigInt(es),error(d,N,D));
    if(sign(phase)>0&&sign(sub(phase,w))<0)overlap.push(z);
  }
  assert(overlap.length<=k-1);const original=overlap.length;
  for(let z=1;overlap.length<k-1;z++)if(z!==x&&z!==y&&!overlap.includes(z))overlap.push(z);
  const order=orbit(n,prefix);
  const data=omit=>{
    const u=new Set(omit), labels=Array.from({length:n},(_,i)=>i+1).filter(i=>!u.has(i));
    const rank=new Map(labels.map((z,i)=>[z,i]));
    const cycle=order.filter(z=>rank.has(z)).map(z=>rank.get(z)), v=cycle.indexOf(0);
    return [cycle.slice(v).concat(cycle.slice(0,v)),labels.reduce((a,b)=>a+b,0)];
  };
  const [A,S]=data([...overlap,x]),[B,T]=data([...overlap,y]);
  assert.deepEqual(A,B);assert.equal(S-T,r);assert(n-k>r);
  console.log({n,k,q,Q,isolatedFormula:M,earlierSwap:r,mandatoryCommonDeletions:original});
}
belowCrossing();
function dualCutoff({prefix,p,q,Q,k,r,S,Mq,Mr,H}) {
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
  assert.equal(u.M,Mq);assert.equal(v.M,Mr);
  const N=Math.max(Mq,Mr), d=(Mq>=Mr)?q:r, W=(Mq>=Mr)?u:v, n=N-1,y=W.x+d;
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
  assert.equal(minCount,H);
  assert(minCount>=h0);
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
  console.log({p,q,Q,k,r,S,Mq,Mr,N,arcMinimum:minCount,required:h0,winningDisplacement:d,witnessSize:n});
}
dualCutoff({prefix:[0,2,1,1,1,1,1,4],p:13,q:21,Q:97,k:21,r:8,S:13,Mq:215,Mr:299,H:12});

dualCutoff({prefix:[0,2,1,1,1,1,1,8],p:13,q:21,Q:181,k:21,r:8,S:13,Mq:383,Mr:307,H:17});
dualCutoff({prefix:[0,2,1,1,1,1,1,1],p:13,q:21,Q:34,k:33,r:8,S:13,Mq:665,Mr:487,H:22});
dualCutoff({prefix:[0,2,1,1,1,1,1,1],p:13,q:21,Q:34,k:32,r:8,S:13,Mq:610,Mr:474,H:21});
