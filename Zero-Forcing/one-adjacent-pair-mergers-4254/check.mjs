const p=new Map([[-1,[1n]],[0,[1n]],[1,[1n,1n]]]);
const plus=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n));
const shift=(a,k)=>Array(k).fill(0n).concat(a);
const mul=(a,b)=>{const r=Array(a.length+b.length-1).fill(0n); for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r;};
for(let i=2;i<=137;i++)p.set(i,plus(p.get(i-1),shift(p.get(i-2),1)));
const P=i=>p.get(i),C=i=>i===0?[2n]:i===1?[1n]:plus(P(i-1),shift(P(i-3),1));
const cmp=(a,b)=>{if(b.some((v,i)=>v>(a[i]??0n)))throw Error("deficit");};
let odd=0,even=0,triple=0;
for(let a=3;a<=45;a+=2){
 for(let b=3;b<=45;b++)for(let d=0;d<=b/2;d++){if(d===1)continue;
  const z= d===0?P(b-1):mul(P(d-1),P(b-d-1)), bonus=shift(mul(P(a-4),z),2);
  cmp(plus(mul(C(a),C(b)),bonus),C(a+b));
  if(b%2)odd++;else{even++;if(!(d%2)&&!(bonus[(a+b+1)/2]>0n))throw Error("majority");}
 }
 for(let b=4;b<=44;b+=2)for(let c=4;c<=44;c+=2){
 const bonus=shift(mul(P(a-4),mul(P(b-1),P(c-1))),2);
 cmp(plus(mul(C(a),mul(C(b),C(c))),bonus),C(a+b+c));
 if(!(bonus[(a+b+c+1)/2]>0n))throw Error("triple majority");triple++;
 }
}
if(odd!==5566||even!==5544||triple!==9702)throw Error(JSON.stringify({odd,even,triple}));
console.log({odd,even,triple});