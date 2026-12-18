// Exact finite regression for the full isolated-jump cutoff. Node.js, no dependencies.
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
function firstCollision(order,k) {
  const n=order.length, omit=[], d=new Uint8Array(n+1), ranks=new Uint16Array(n+1), seen=new Map();
  function visit(lo) {
    if(omit.length<k){
      for(let j=lo;j<=n-k+omit.length+1;j++){
        omit.push(j); d[j]=1; const w=visit(j+1); d[j]=0; omit.pop();
        if(w)return w;
      }
      return null;
    }
    const labels=[];
    for(let i=1;i<=n;i++) if(!d[i]) {labels.push(i);ranks[i]=labels.length;}
    const p=order.filter(i=>!d[i]).map(i=>ranks[i]), head=p.indexOf(1);
    const key=String.fromCharCode(...p.slice(head),...p.slice(0,head));
    const normalized=String.fromCharCode(...labels.map(i=>i-labels[0]));
    const previous=seen.get(key); if(previous===undefined)seen.set(key,normalized);
    return previous!==undefined && previous!==normalized ? [previous,normalized] : null;
  }
  return visit(1);
}
function test({q,Q,k,p,P,prefix,cutoff,record}) {
  const [N,D]=slope(prefix), m=k-q+2;
  const norm=(j,num)=>{const e=sub(mul(BigInt(j),N),mul(BigInt(num),D)); return sign(e)>0?e:mul(-1n,e);};
  const L=norm(q,p), ell=norm(Q,P), del=norm(1,0), Lm=sub(L,ell);
  // Fixtures use q=2 and 0<theta<1/2; hence delta=theta.
  assert.equal(q,2); assert(sign(sub(D,mul(2n,N)))>0);
  const eta=sign(sub(ell,Lm))>0?ell:Lm;
  assert(sign(sub(del,add(mul(BigInt(k+1),eta),mul(BigInt(Math.floor(k/q)),L))))>=0);
  const floor=h=>{let b=0; while(sign(sub(mul(BigInt(h),ell),mul(BigInt(b+1),L)))>0)b++; return b;};
  const J=h=>h>0?h*Q+(floor(h)+1)*q:h*Q-floor(-h)*q;
  const M=Math.max(...Array.from({length:m-1},(_,i)=>J(m-i-1)-J(-i-1)));
  assert.equal(M,cutoff);
  assert.equal(M===m*Q+floor(m)*q,record);
  for(let n=M-1;n<=M+1;n++) {
    assert.equal(Boolean(firstCollision(orbit(n,prefix),k)),n===M-1);
  }
  console.log({q,Q,k,cutoff,record,checkedThrough:M+1});
}
for(const f of [
  {q:2,Q:9,k:3,p:1,P:4,prefix:[0,2,4,4],cutoff:29,record:false},
  {q:2,Q:9,k:3,p:1,P:4,prefix:[0,2,4,2],cutoff:29,record:true},
  {q:2,Q:9,k:3,p:1,P:4,prefix:[0,2,4],cutoff:31,record:false},
  {q:2,Q:11,k:4,p:1,P:5,prefix:[0,2,5,2],cutoff:48,record:false},
])test(f);
