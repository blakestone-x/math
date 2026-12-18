// Exact 16-outcome doubling obstruction for K8, no numerical entropy.
const assert=require("node:assert/strict");
const a=[];
for(let u=0;u<4;u++)for(let v=0;v<4;v++)a.push([u,v,1<<u,1<<v,u^v,(1<<u)^(1<<v)]);
function entropy16(key){const m=new Map();for(const x of a){const k=JSON.stringify(key(x));m.set(k,1+(m.get(k)||0));}let s=0;
for(const n of m.values()){assert((n&(n-1))===0);s+=n*(4-(31-Math.clz32(n)));}return s;
}
const i1=entropy16(x=>[x[0],x[4]])+entropy16(x=>[x[5],x[4]])-entropy16(x=>[x[0],x[5],x[4]])-entropy16(x=>x[4]);
const i2=entropy16(x=>[x[4],x[5]])+entropy16(x=>[x[2],x[5]])-entropy16(x=>[x[4],x[2],x[5]])-entropy16(x=>x[5]);
assert.equal(i1,12);assert.equal(i2,0);
for(let b=0;b<2;b++){
 const rplus=x=>(b*x[4]) | (x[5]<<2);
 assert.equal(entropy16(x=>[rplus(x),x[4],x[5]]),entropy16(rplus));
}
console.log({outcomes:a.length,i1Sixteenths:i1,i2Sixteenths:i2,bothRowTypes:true});
