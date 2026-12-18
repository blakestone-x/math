// Exact finite regression for the large-jump theorem. Node.js, no dependencies.
const assert = require("node:assert/strict");
// Represent a+b phi, phi=(1+sqrt(5))/2, by BigInt pairs.
const sign=([a,b])=>{
  const x=2n*a+b, y=b;
  if(!x) return y>0n?1:y<0n?-1:0;
  if(!y || (x>0n)===(y>0n)) return x>0n?1:-1;
  return (x*x>5n*y*y ? x : y)>0n?1:-1;
};
const sub=([a,b],[c,d])=>[a-c,b-d], mul=(h,[a,b])=>[h*a,h*b];
const empty=[0n,0n];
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
    const key=p.slice(head).concat(p.slice(0,head)).join(",");
    const normalized=labels.map(i=>i-labels[0]).join(",");
    const previous=seen.get(key); if(previous===undefined)seen.set(key,normalized);
    return previous!==undefined && previous!==normalized ? [previous,normalized] : null;
  }
  return visit(1);
}
for(const {q,Q,p} of [
  {q:2,Q:5,p:[0,2,2]}, {q:3,Q:7,p:[0,3,2]},
  {q:4,Q:13,p:[0,4,3]}, {q:3,Q:10,p:[0,3,3,3]},
]) {
  const cutoff=2*Q+q;
  for(let n=cutoff-1;n<=cutoff+2;n++) {
    const order=orbit(n,p);
    assert.equal(Boolean(firstCollision(order,q)),n===cutoff-1);
  }
  console.log("Exact order and all deletion patterns passed",q,Q,cutoff);
}
