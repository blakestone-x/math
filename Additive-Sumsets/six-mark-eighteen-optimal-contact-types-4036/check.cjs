const assert=require('node:assert/strict');
const qs=[[[0,0,0,0],[0,0,2,2],[0,2,1,1],[0,2,3,3]],[[0,0,0,0],[0,0,2,2],[0,2,0,2],[0,2,2,0]]];
const cmp=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const expand=q=>q.reduce((L,k)=>L.flatMap(v=>(k===2?[-2,2]:[k===3?-1:k]).map(x=>v.concat(x))),[[]]);
for(const Q of qs){
 for(const a of Q)for(const b of Q)assert(Q.some(q=>cmp(q,a.map((x,i)=>(x+b[i])%4))));
 const forced=Q.flatMap(expand).filter(q=>q.reduce((s,x)=>s+Math.abs(x),0)===4);
 assert(forced.every(q=>q[0]===0));
 for(let i=1;i<=3;i++){
  for(let j=i+1;j<=3;j++)assert.deepEqual(new Set(forced.map(q=>Math.sign(q[i]*q[j])).filter(Boolean)),new Set([-1,1]));
  const counts=[0,1,2,3].map(k=>Q.filter(q=>q[i]===k).length);
  assert.equal(counts[0],counts[2]);assert.equal(counts[1],counts[3]);
 }
}
const det=A=>A.length===1?A[0][0]:A[0].reduce((s,x,i)=>s+(-1)**i*x*det(A.slice(1).map(r=>r.filter((_,j)=>i!==j))),0);
const rows=[[1,0,0],[ -1,0,0],[0,1,0],[0,-1,0],[0,0,1],[0,0,-1]];
for(let a=0;a<6;a++)for(let b=0;b<a;b++)if((a>>1)!==(b>>1)){
 const full=[0,1,2].find(i=>i!==(a>>1)&&i!==(b>>1));
 for(let k=0;k<6;k++) assert.equal(Math.abs(det(rows.map((r,i)=>[+(i===k),...r]).filter((_,i)=>i!==a&&i!==b))),+((k>>1)===full));
}
// Exact rational-grid checks of uncapped/capped antipodal and quarter averages
// throughout the range, with all positions and distances scaled by 120.
const D=120, dist=x=>{const y=(x% (2*D)+2*D)%(2*D);return Math.min(y,2*D-y);};
for (let A=0;A<=D;A++)for(let x=0;x<2*D;x++){
 assert(Math.max(A,dist(x))+Math.max(A,dist(x+D))<=D+A);
 const sum=[0,D/2,D,3*D/2].reduce((t,d)=>t+Math.max(A,dist(x+d)),0);
 const upper=A<=D/2?2*D+A:D+3*A;
 assert(sum<=upper);
}
console.log('PASS: two canonical groups, all forced signs, six phase multiplicities, all twelve projected determinant deletions and cap grids');
