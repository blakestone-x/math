"use strict";
// Independent enumeration of primitive rows, then divisor increments from scratch.
const gcd=(a,b)=>b?gcd(b,a%b):a;
let moduli=0,strata=0,rowsVisited=0,weightRepairs=0;
for(let k=2;k<=4;k++)for(let b=2;b<=(k===2?90:k===3?40:18);b++) {
 const ds=[];for(let h=1;h<=b;h++)if(b%h===0)ds.push(h);
 const first=Array(b).fill(0);
 function visit(prefixGcd,x1,left) {
  if(left===0){rowsVisited++;if(prefixGcd===1)first[x1]++;return;}
  for(let x=0;x<b;x++)visit(gcd(prefixGcd,x),x1,left-1);
 }
 for(let x=0;x<b;x++)visit(gcd(b,x),x,k-1);
 const J=first.reduce((x,y)=>x+y,0);
 const raw=new Map(),inc=new Map();
 for(const g of ds) {
  let count=0;for(let x=0;x<b;x+=b/g)count+=first[x];
  raw.set(g,count);
  const diff=count-ds.filter(h=>h<g&&g%h===0).reduce((a,h)=>a+inc.get(h),0);
  if(diff<0||diff>g*b**(k-1))throw Error(JSON.stringify({k,b,g,diff,count}));
  inc.set(g,diff);strata++;
 }
 // LHS multiplied by b^(2k-1), keeping all comparison arithmetic integral.
 let lhs=0n;for(const h of ds)lhs+=BigInt(inc.get(h))*BigInt(b/h)**BigInt(k);
 if(lhs!==BigInt(J)*BigInt(b)**BigInt(k-1))throw Error(JSON.stringify({k,b,J,lhs:String(lhs)}));
 // A fixed dimension-two thick divisor modulus really does need the primitive weight:
 // raw gcd incidence summed over all residue vectors exceeds the primitive normalization.
 if(k===2&&ds.length>2){
  const naive=ds.reduce((s,h)=>{
   let ph=0;for(let i=0;i<h;i++)if(gcd(h,i)===1)ph++;
   return s+ph*(b/h)**k;
  },0);
  if(naive*b**(k-1)>Number(lhs))weightRepairs++;
 }
 moduli++;
}
if(moduli!==145||!weightRepairs)throw Error("coverage");
console.log({moduli,strata,rowsVisited,weightRepairs});
