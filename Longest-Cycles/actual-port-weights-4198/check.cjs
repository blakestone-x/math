const assert=require('node:assert/strict');
const A=['z','a2','a3','a4','l1','l2','l3','l4','l5'];
const B=['b0','b1','p1','p2','q1','u1','u2','v1','v2','q2'];
const P=B.flatMap((b,i)=>i<A.length?[b,A[i]]:[b]);
const E=[['z','a2','l1'],['z','a2','l2'],['a2','a3','l3'],['a3','a4','l4'],['a4','z','l5'],['u2','v1','b0'],['u2','v1','b1'],['u1','u2','p1'],['u1','u2','p2'],['v1','v2','q1'],['v1','v2','q2']];
const route='b0,t5,u2,l2,t1,z,b1,t6,v1,l3,t2,a2,t0,l1,q1,t9,v2,l4,t3,a3,p1,t7,u1,t8,p2,a4,t4,l5,q2'.split(',');
const adj=(u,v)=>u[0]==='t'?!!E[Number(u.slice(1))]?.includes(v):v[0]==='t'?!!E[Number(v.slice(1))]?.includes(u):Math.abs(P.indexOf(u)-P.indexOf(v))===1;
assert.equal(route[0],P[0]);assert.equal(route.at(-1),P.at(-1));assert.equal(route.length,29);assert.equal(new Set(route).size,29);assert(P.every(v=>route.includes(v)));assert(route.slice(1).every((v,i)=>adj(route[i],v)));
assert(E.every(N=>N.every((u,i)=>N.slice(i+1).every(v=>!adj(u,v)))));
const shared=new Set(['z','a2','a3','a4','u1','u2','v1','v2']);
assert(P.slice(1).every((v,i)=>!shared.has(v)||!shared.has(P[i])));
assert(!E.some(N=>N.includes('b0')&&N.includes('b1')));
function parityOrientations(edges,shared,marked){
const kept=[];
for(let mask=0;mask<(1<<edges.length);mask++){
const heads=edges.map((e,i)=>e[(mask>>i)&1]);
if(shared.every(v=>(heads.filter(h=>h===v).length%2)===(v===marked?0:1)))kept.push(heads);
}
return kept;
}
const aa=parityOrientations(E.slice(0,5),A.slice(0,4),'z');
const bb=parityOrientations(E.slice(5),['u1','u2','v1','v2'],null);
assert.equal(aa.length,4);assert.equal(bb.length,8);
for(const h of bb)assert.equal(h[0],h[1]);
console.log('Validated 29-vertex endpoint path, 32 A and 64 B orientation masks, all 32 joint feasible orientations, no adjacent insertion and forced one-port loop.');
