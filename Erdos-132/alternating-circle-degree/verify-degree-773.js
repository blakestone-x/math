"use strict";
const a=i=>(i%2?1n:-1n)*2n**BigInt(i+2), b=i=>(i%2?1n:-1n)*2n**BigInt(9-i);
const A=Array.from({length:8},(_,i)=>a(i)), B=Array.from({length:8},(_,i)=>b(i));
const check=(x)=>{if(!x)throw Error("certificate mismatch")}; 
const ds=[...new Set(A.flatMap((a,i)=>A.slice(i+1).map((b,k)=>(a-b)*(B[i]-B[k+i+1]))))];
const dsset=new Set(ds);const pl=new Set(), p=[],stats={n:0,i:0,m:0};
for(const st of [0,4])for(let i=st;i<st+4;i++)for(let j=i+1;j<st+4;j++)for(let k=j+1;k<st+4;k++){
 const b1=B[j]-B[i],a1=A[j]-A[i],b2=B[k]-B[i],a2=A[k]-A[i],d=b1*a2-b2*a1;
 if(d===0n)throw Error("non-collinear fail");
 for(const di of ds)for(const dj of ds)for(const dk of ds){
  stats.n++;const u=(di-dj)*a2-(di-dk)*a1,v=(di-dk)*b1-(di-dj)*b2,D=d*d;
  if(A.some((a,l)=>a*d===u&&B[l]*d===v))stats.i++;
  else{const dd=A.map((a,l)=>(u-a*d)*(v-B[l]*d));const count=dd.filter(x=>x%D===0n&&dsset.has(x/D)).length;if(count>=6){stats.m++;if(!p.some(x=>x.u* d===u*x.d&&x.v*d===v*x.d))p.push({id:[-2,-1,8,9].find(h=>a(h)*d===u&&b(h)*d===v),u,v,d,count,hidden:dd.filter(x=>x%D!==0n||!dsset.has(x/D)).map(x=>String(x/D))});}}
 }
}
console.log(ds.map(String));console.log(stats);const pmap=new Map(p.map(e=>[e.id,e]));check(pmap.size===4&&!pmap.has(undefined)&&stats.n===2744&&stats.i===40&&stats.m===18);
check(ds.length===7);
const same=(a,b)=>a.join()===b.join();
check(pmap.get(-2).hidden.length===2&&pmap.get(9).hidden.length===2&&pmap.get(-1).hidden.length===1&&same(pmap.get(-1).hidden,pmap.get(8).hidden));
const center=2n**11n,mutual=(a(-1)-a(8))*(b(-1)-b(8));check(!dsset.has(center)&&!dsset.has(mutual)&&center.toString()!==pmap.get(-1).hidden[0]&&mutual.toString()!==pmap.get(-1).hidden[0]);
console.log([...pmap].map(([i,x])=>[i,x.count,x.hidden]));
console.log({center:center.toString(),mutual:mutual.toString()});
