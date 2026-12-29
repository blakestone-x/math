"use strict";
function assert(x,s){if(!x)throw Error(s);}
let primeFixtures=0,triples=0,pairRows=0,rankChecks=0,carryChecks=0,coordCases=0,coordGood=0;
for(const p of [5,7,11,13,17,19,23,29,31]){
 const f=x=>(x%p+p)%p, inv=x=>{for(let a=1;a<p;a++)if(f(a*x)===1)return a;throw Error("inverse");};
 const cross=(a,b)=>[f(a[1]*b[2]-a[2]*b[1]),f(a[2]*b[0]-a[0]*b[2]),f(a[0]*b[1]-a[1]*b[0])];
 const dot=(a,b)=>f(a[0]*b[0]+a[1]*b[1]+a[2]*b[2]);
 const v=Array.from({length:p},(_,i)=>[1,i,f(i*(i-1)/2)]),rows=[],seen=Array.from({length:p},()=>new Set());
 for(let i=0;i<p;i++)for(let j=i+1;j<p;j++){
  const l=cross(v[i],v[j]),b=l[1],c=l[2];assert(b||c,"nonzero");assert(dot(l,v[i])===0&&dot(l,v[j])===0,"orth");
  const key=b? "1,"+f(c*inv(b)):"0,1";seen[i].add(key);seen[j].add(key);
  let row=Array(2*p).fill(0);row[2*i]=b;row[2*i+1]=c;row[2*j]=f(-b);row[2*j+1]=f(-c);rows.push(row);pairRows++;
  for(let k=j+1;k<p;k++){assert(dot(l,v[k])!==0,"triple");triples++;}
 }
 assert(seen.every(x=>x.size===p-1&&x.size>=3),"local lines");
 let rank=0;for(let j=0;j<2*p;j++){let i=rows.findIndex((a,k)=>k>=rank&&a[j]);if(i<0)continue;[rows[i],rows[rank]]=[rows[rank],rows[i]];let q=inv(rows[rank][j]);rows[rank]=rows[rank].map(x=>f(x*q));for(let k=rank+1;k<rows.length;k++)if(rows[k][j]){let z=rows[k][j];rows[k]=rows[k].map((x,m)=>f(x-z*rows[rank][m]));}rank++;}
 assert(rank===2*p-3,"gluing rank");rankChecks++;
 const carry=(i,j)=>Math.floor((i+j)/p);
 for(let i=0;i<p;i++)for(let j=0;j<p;j++)for(let k=0;k<p;k++){assert(carry(i,j)+carry(f(i+j),k)===carry(j,k)+carry(i,f(j+k)),"cocycle");carryChecks++;}
 primeFixtures++;
}
function* perms(a,k=0){if(k===a.length){yield a.slice();return;}for(let i=k;i<a.length;i++){[a[i],a[k]]=[a[k],a[i]];yield*perms(a,k+1);[a[i],a[k]]=[a[k],a[i]];}}
for(const p of [2,3,5]){const f=x=>(x%p+p)%p, P=[...perms(Array.from({length:p},(_,i)=>i))];let count=0;
for(const a of P)for(const b of P){coordCases++;let c=Array.from({length:p},(_,i)=>f(a[i]+b[0]));let ok=true;for(let i=0;i<p;i++)for(let j=0;j<p;j++)if(c[f(i+j)]!==f(a[i]+b[j]))ok=false;if(ok){coordGood++;count++;const s=f(a[1]-a[0]);assert(s!==0&&a.every((v,i)=>v===f(a[0]+s*i))&&b.every((v,i)=>v===f(b[0]+s*i)),"affine");}}
assert(count===p*p*(p-1),"count");
}
console.log({primeFixtures,triples,pairRows,rankChecks,carryChecks,coordCases,coordGood});

