// Node.js exact finite replays for the three-point case.
const assert=require("node:assert/strict");
const gcd=(a,b)=>b?gcd(b,a%b):a;
function B2(s){return s<0?0:(s+1)*(s+2)/2;}
let cases=0;
for(let b=2;b<=28;b++)for(let a=1;a<b;a++)for(let h=1;h<=24;h++){
  const B=b/gcd(a,b),counts=new Map();
  for(let i=0;i<=h;i++)for(let j=0;j<=h-i;j++){
    const s=a*i+b*j;counts.set(s,1+(counts.get(s)||0));
  }
  assert.equal(counts.size,B2(h)-B2(h-B));
  const hist=Array(h+3).fill(0);
  for(const r of counts.values())hist[r]++;
  for(let j=1;j<=h+1;j++)
    assert.equal(hist[j],B2(h-(j-1)*B)-2*B2(h-j*B)+B2(h-(j+1)*B));
  cases++;
}
assert.equal(cases,9072);
const exact={40:6766,200:908492,800:59092442};
for(const q of [40,200,800]){
  let n=0;const h=q/2;
  for(let b=2;b<q;b++)for(let a=1;a<b;a++)if(b/gcd(a,b)<=h)n+=q-b;
  assert.equal(n,exact[q]);
  console.log({q,h,collisions:n,total:q*(q-1)*(q-2)/6});
}
console.log("Exact all-fiber histogram replays:",cases);

