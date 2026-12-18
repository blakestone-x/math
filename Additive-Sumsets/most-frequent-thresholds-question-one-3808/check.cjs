const assert=require("node:assert/strict");
function distinct(a,h) {let s=new Set([0]);for(let j=0;j<h;j++){const t=new Set();for(const y of s)for(const x of a)t.add(x+y);s=t;}return s.size;}
function sizes(h,q){const s=new Set();for(let a=1;a<=q;a++)for(let b=a+1;b<=q;b++)for(let c=b+1;c<=q;c++)s.add(distinct([a,b,c],h));return s;}
for(let h=2;h<=15;h++){
 const top=(h+1)*(h+2)/2;
 assert(!sizes(h,h+1).has(top));
 const want=Array.from({length:h},(_,j)=>top-j*(j+1)/2).sort((a,b)=>a-b);
 for(let q=h+2;q<=h+4;q++)assert.deepEqual([...sizes(h,q)].sort((a,b)=>a-b),want);
}
console.log("Exact k=3 transition and triangle losses checked for h=2..15.");

