// Exact small semidirect-group order-sum diagnostic; no exhaustive classification claim.
const gcd=(a,b)=>b?gcd(b,a%b):a;
const mod=(a,m)=>((a%m)+m)%m;
function factors(m){let p=[];for(let l=3;l*l<=m;l+=2)if(m%l===0){let z=1;while(m%l===0){m/=l;z*=l;}p.push(z);}if(m>1)p.push(m);return p;}
function pow(x,k,m){let z=1%m;while(k--){z=mod(z*x,m)}return z;}
function sumC(m){let s=0;for(let j=0;j<m;j++)s+=m/gcd(m,j);return s;}
function elementOrder(m,act,t,ptype,h){
 let u=0,v=0;
 for(let j=1;j<=4*m;j++){
   u=mod(u+act[v]*h,m);v=ptype==="C4"?(v+t)%4:(v^t);
   if(u===0&&v===0)return j;
 }
 throw Error("order");
}
let cases=0,elements=0,cyclicFaithful=0,kleinFaithful=0,nontrivKernel2=0,trivial=0;
for(let m=1;m<=151;m+=2){
 const ps=factors(m);
 const F=new Map();for(let t of ps)F.set(t,sumC(t));
 for(let a=0;a<m;a++)if(gcd(a,m)===1&&pow(a,4,m)===1%m){
  let acts=Array.from({length:4},(_,t)=>pow(a,t,m));
  let total=0,pred=0;for(let t=0;t<4;t++){
   let d=4/gcd(t,4),z=d;
   for(let p of ps)z*=acts[t]%p===1?F.get(p):p;pred+=z;
   for(let h=0;h<m;h++){total+=elementOrder(m,acts,t,"C4",h);elements++}
  }
  if(total!==pred)throw Error("C4");cases++;
  if(a===1%m)trivial++;else if(pow(a,2,m)===1%m)nontrivKernel2++;else cyclicFaithful++;
 }
 const roots=[];for(let a=0;a<m;a++)if(gcd(a,m)===1&&pow(a,2,m)===1%m)roots.push(a);
 for(let a of roots)for(let b of roots){
  let acts=[1%m,a,b,mod(a*b,m)];let total=0,pred=0;
  for(let t=0;t<4;t++){let d=t===0?1:2,z=d;for(let p of ps)z*=acts[t]%p===1?F.get(p):p;pred+=z;
   for(let h=0;h<m;h++){total+=elementOrder(m,acts,t,"V4",h);elements++}}
  if(total!==pred)throw Error("V4");cases++;
  let z=new Set(acts).size;if(z===1)trivial++;else if(z===2)nontrivKernel2++;else kleinFaithful++;
 }
}
console.log(JSON.stringify({cases,elements,cyclicFaithful,kleinFaithful,nontrivKernel2,trivial}));
