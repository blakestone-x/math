// Exact finite planar-area certificate for the Fradelizi et al Conj3 witness.
// Run: node Fradelizi-Unconditional-Projection-Exact-Checker.js
// All coordinates, turns and areas are BigInt; no geometry libraries.
const assert = require("node:assert/strict");
const rad = [[3n,0n,0n,0n],[0n,3n,1n,0n],[0n,3n,0n,1n]];
const T = x => [x[1]-x[2]-x[3],x[0]+x[1]-x[3]];
const cmp = (a,b) => a[0]<b[0]?-1:a[0]>b[0]?1:a[1]<b[1]?-1:a[1]>b[1]?1:0;
const eq = (a,b) => cmp(a,b)===0;
const turn = (a,b,c)=>(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0]);
const twiceArea = h => h.reduce((s,p,i)=>s+p[0]*h[(i+1)%h.length][1]-p[1]*h[(i+1)%h.length][0],0n);
function points(positive) {
  const p=[];
  for(const r of rad) for(let mask=0;mask<16;mask++){
    const x=r.map((a,i)=>positive?((mask>>i)&1?a:0n):((mask>>i)&1?a:-a));
    p.push(T(x));
  }
  return p.sort(cmp).filter((a,i,p)=>i===0||!eq(a,p[i-1]));
}
function hull(p) {
  const build=arr=>{const q=[];for(const a of arr){
    while(q.length>=2&&turn(q[q.length-2],q[q.length-1],a)<=0n)q.pop();
    q.push(a);
  }return q;};
  const lo=build(p),hi=build(p.slice().reverse());
  return lo.slice(0,-1).concat(hi.slice(0,-1));
}
const P=[[-1n,-1n],[3n,3n],[0n,3n],[-1n,0n]];
const Q=[[-4n,-4n],[0n,-3n],[4n,3n],[4n,4n],[0n,3n],[-4n,-3n]];
for(const [positive,cert,area] of [[true,P,13n],[false,Q,56n]]) {
  const p=points(positive),h=hull(p);
  assert.deepEqual(h,cert);
  for(let i=0;i<cert.length;i++) {
    assert(turn(cert[i],cert[(i+1)%cert.length],cert[(i+2)%cert.length])>0n);
    for(const x of p) assert(turn(cert[i],cert[(i+1)%cert.length],x)>=0n);
    assert(p.some(x=>eq(x,cert[i])));
  }
  assert.equal(twiceArea(h),area);
  console.log((positive?"positive":"full")+" image: "+p.length+" distinct corners; "+h.length+" hull vertices; twice area="+area);
}
assert(twiceArea(Q)>4n*twiceArea(P));
console.log("PASS exact ratio 56/13 > 4");
