const p=[[1n],[1n,1n]], add=(a,b)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n)), sh=(a,k)=>Array(k).fill(0n).concat(a);
for(let i=2;i<=160;i++)p.push(add(p[i-1],sh(p[i-2],1)));
const c=i=>i===0?[2n]:i===1?[1n]:i===2?[1n,2n]:add(p[i-1],sh(p[i-3],1));
function mul(a,b){ const r=Array(a.length+b.length-1).fill(0n); for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r; }
function ok(a,b){if(b.some((x,i)=>x>(a[i]??0n)))throw Error('bad bound');}
let pairs=0,singletons=0,small=0;
for(let a=9;a<=89;a+=2){
  const q=sh(p[a-4],2);
  for(let b=9;b<=89;b+=2){ok(mul(q,c(b)),sh(c(Math.abs(a-b)).map(x=>4n*x),Math.min(a,b)));pairs++;}
  for(let E=a+1;E<=120;E+=2){ok(mul(q,c(E)),sh(c(E-a).map(x=>4n*x),a));singletons++;}
}
for(let d=1;d<=130;d++){ok(p[d+4],sh(c(d).map(x=>2n*x),2));small++;}
const result={pairs,singletons,small};
console.log(result);
