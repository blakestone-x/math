"use strict";
function assert(b){if(!b)throw Error("failure")}
let families=0,products=0,assoc=0,brackets=0,central=0;
for(const [p,r,w] of [[2,2,1],[3,2,1],[5,2,1],[7,2,1],[2,3,2],[3,3,2]]){
 const n=p**r,B=[];
 function vec(x){let a=[];for(let i=0;i<r;i++){a.push(x%p);x=Math.floor(x/p)}return a}
 for(let x=0;x<n;x++)for(let z=0;z<=w;z++)B.push({v:vec(x),z,c:1});
 // Prescribed arbitrary alternating tensor entries, scalar coefficients are
 // exact monomials over F_p(u_1,...,u_r), with base F=F_p(u_1^p,...,u_r^p).
 const beta=[];
 for(let i=0;i<r;i++)for(let j=i+1;j<r;j++)for(let z=1;z<=w;z++){
  let v=Array(r).fill(0);if(r>2)v[(i+j+z)%r]=z;
  let c=(r===2?1:i+j+z)%p;if(c)beta.push({i,j,z,v,c});
 }
 const mod=x=>((x%p)+p)%p;
 function multi(a,b){let u=a.v.map((v,i)=>v+b.v[i]),c=mod(a.c*b.c),out=[];if(!c||a.z&&b.z)return out;
  out.push({v:u,z:a.z||b.z,c});if(a.z||b.z)return out;
  for(let {i,j,z,v,c:d} of beta){let k=mod(c*d*a.v[i]*b.v[j]);if(!k)continue;let t=u.map((x,i)=>x+v[i]);t[i]--;t[j]--;assert(t.every(x=>x>=0));out.push({v:t,z,c:k})}
  return out
 }
 const canon=out=>{let a=new Map();for(let {v,z,c} of out){let key=z+":"+v.join(","),d=mod((a.get(key)||0)+c);if(d)a.set(key,d);else a.delete(key)}return [...a.entries()].sort().map(x=>x.join("=")).join(";")};
 const eq=(a,b)=>canon(a)===canon(b);
 const pp=B.map(a=>B.map(b=>multi(a,b)));
 const unit=B[0];assert(eq(multi(unit,unit),[unit]));
 for(let i=0;i<B.length;i++){
  let a=B[i];assert(eq(multi(a,unit),[a])&&eq(multi(unit,a),[a]));
  for(let j=0;j<B.length;j++){
   let b=B[j],ab=pp[i][j],ba=pp[j][i];products++;
   if(a.z||b.z){assert(eq(ab,ba));if(a.z&&b.z)assert(!canon(ab));central++}
   else {
    let terms=[];for(let {i,j,z,v,c:d} of beta){let coeff=mod(d*(a.v[i]*b.v[j]-a.v[j]*b.v[i]));if(coeff){let t=a.v.map((s,k)=>s+b.v[k]+v[k]);t[i]--;t[j]--;terms.push({v:t,z,c:coeff})}}
    assert(eq([...ab,...ba.map(t=>({...t,c:-t.c}))],terms));brackets++;
   }
   for(let k=0;k<B.length;k++){let c=B[k];assert(eq(ab.flatMap(a=>multi(a,c)),pp[j][k].flatMap(b=>multi(a,b))));assoc++}
  }
 }
 families++;
}
console.log({families,products,assoc,brackets,central});
