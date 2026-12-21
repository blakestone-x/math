const add=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n));
const sh=(a,k)=>Array(k).fill(0n).concat(a);
const mul=(a,b)=>{let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c;};
const p=[[1n],[1n,1n]];
for(let i=2;i<62;i++)p[i]=add(p[i-1],sh(p[i-2],1));
const c=i=>i===0?[2n]:i===2?[1n,2n]:add(p[i-1],sh(p[i-3],1));
let checks=0;
function verify(a,b){ if (b.some((x,i)=>(a[i]??0n)<x)) throw Error('coefficient failure'); ++checks; }
for(let a=7;a<=61;a+=2)for(let b=7;b<=61;b+=2){
  const bonus=sh(p[a-4],2), delta=sh(c(Math.abs(a-b)),Math.min(a,b));
  verify(mul(bonus,p[b-1]),delta.map(x=>2n*x));
  for(let d=2;d<=(b-1)/2;d++)verify(mul(bonus,mul(p[d-1],p[b-d-1])),delta);
}
if(checks!==12936)throw Error('wrong test count');
console.log(`PASS ${checks} comparisons`);
