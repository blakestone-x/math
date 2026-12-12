'use strict';
const assert=require('node:assert/strict');
const rows=require('./complete-markings.json');
const K=(a,b)=>a<b?17*a+b:17*b+a;
function rank(m){const R=new Map();for(const [L,r] of [[m.U,8],[m.D,7],[m.T,6]])for(const [a,b] of L)R.set(K(a,b),r);
 for(let i=0;i<8;i++)for(let h=0;h<9;h++){if(m.P[i]>>h&1)R.set(K(h,9+i),7);if(m.siteT[i]>>h&1)R.set(K(h,9+i),6);}
 for(const [i,j] of m.inner)R.set(K(i+9,j+9),6);
 return R;
}
const refl=x=>x===0||x===9?x:x<9?9-x:26-x;
for(const [dm,tm,ms] of rows)for(const [i,m] of ms.entries()){
 const R=rank(m);const q=x=>dm>=199?refl(x):x;
 const r=(a,b)=>R.get(K(q(a),q(b)))??5;
 function swap(a,b,x,y){
  const p=r(a,x),q=r(b,x);
  assert.equal(p,r(b,y));assert.equal(q,r(a,y));
  assert.ok(Math.max(p,q)>Math.max(r(a,b),r(x,y),Math.min(p,q)));
 }
 const fixed=(a,b,x)=>{assert.equal(r(a,x),r(b,x));assert.ok(r(a,x)>=6);};
 // Reflections on four named axes have the following forced swaps and fixed sites.
 fixed(4,5,0);swap(4,5,12,14);                    // 0-12 = 0-14
 swap(5,6,0,1);swap(5,6,2,13);fixed(5,6,14);    // 0-14 = 1-14; 0-13 = 1-2
 fixed(5,10,1);swap(5,10,2,14);                  // 1-2 = 1-14 => 0-12 = 0-13
 swap(12,13,3,5);                                // 0 is fixed by deduced equality
 assert.equal(r(0,3),7);assert.equal(r(0,5),8); // contradiction by the reflection
 console.log(JSON.stringify({dm,tm,i,contradiction:'d=D'}));
}
