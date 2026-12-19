const assert=require('node:assert/strict');
const gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
const mod=(x,b)=>(x%b+b)%b;
const ds=b=>Array.from({length:b},(_,i)=>i+1).filter(m=>b%m===0);
const units=b=>Array.from({length:b},(_,i)=>i).filter(j=>gcd(j,b)===1);
const wedge=(a,h)=>[a[0]*h[1]-a[1]*h[0],a[0]*h[2]-a[2]*h[0],a[1]*h[2]-a[2]*h[1]];
let marks=0, witnesses=0;
for (const b of [4,6,8,9,10,12]) {
 for(let i=0;i<b;i++)for(let j=0;j<b;j++)for(let k=0;k<b;k++){
  const p=[i,j,k]; if(p.reduce(gcd,b)!==1)continue;
  for(const a of [[1,0,0],[0,1,0],[1,1,0],[2,3,1],[-2,1,3]])for(const ell of ds(b)){
   const c=units(ell).find(c=>p.every((v,l)=>mod(v-c*a[l],ell)===0));
   // For ell=1 the sole unit class is represented by 0.
   const marked=Array.from({length:b},(_,r)=>r).some(r=>p.every((v,l)=>mod(r*v-(b/ell)*a[l],b)===0));
   assert.equal(c!==undefined,marked);
   if(!marked)continue;
   const q=b/ell,h=p.map((v,l)=>(v-c*a[l])/ell);
   const w=wedge(a,p);const exactProjectionOrder=b/w.reduce(gcd,b);
   const directOrder=Array.from({length:b},(_,l)=>l+1).find(r=>w.every(x=>mod(r*x,b)===0));
   assert.equal(exactProjectionOrder,directOrder);
   assert.equal(q%(exactProjectionOrder),0);
   assert.deepEqual(w.map(v=>mod(v,b)),wedge(a,h).map(v=>mod(ell*v,b)));
   if(exactProjectionOrder!==q)continue;
   marks++;
   // A projected generator of exact order m comes from an element of order m
   // in the cyclic quotient, hence its numerator is a unit multiple.
   const wh=wedge(a,h);
   for (const m of ds(q)){
    const actual=new Set();
    for(let r=0;r<q;r++)if(q/gcd(q,r)===m){
     assert.equal((r*m)%q,0);
     actual.add(wh.map(v=>mod((r*m/q)*v,m)).join(','));
    }
    const expected=new Set(units(m).map(c=>wh.map(v=>mod(c*v,m)).join(',')));
    assert.deepEqual([...actual].sort(),[...expected].sort());
    assert.equal(actual.size,units(m).length);
    witnesses++;
   }
  }
 }
}
console.log({marks,witnesses});
