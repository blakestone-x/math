"use strict";
function rosters(){
 const ar=k=>Array.from({length:k},(_,i)=>i), choose=(A,k)=>k===0?[[]]:A.flatMap((v,i)=>choose(A.slice(i+1),k-1).map(T=>[v,...T]));
 const N=ar(6), got=[];
 for(const affected of [...N.map(x=>[x,x]),...choose(N,2)]){
  const runs=N.map(i=>1+affected.filter(x=>x===i).length), begins=[],atoms=[];let index=0;
  for(const r of runs){begins.push(index);atoms.push(ar(r).map(_=>index++));}
  if(index!==8)throw Error("count");
  const starts=atoms.flatMap(A=>A.slice(1));
  const assignments=[];
  for(const g of ar(343)){
   const seed=[g%7,Math.floor(g/7)%7,Math.floor(g/49)],cats=[];let n=0;
   for(let i=0;i<8;i++)cats.push(i===0||starts.includes(i)?seed[n++]:(6-cats[i-1]));
   assignments.push(cats);
  }
  for(const sel of choose(N,3)){
   let ok=false;
   for(const cats of assignments){
    if(sel.some(i=>runs[i]===1?cats[atoms[i][0]]!==1:atoms[i].some(j=>cats[j]!==0)))continue;
    const ss=N.map(i=>sel.includes(i)?[-1]:runs[i]===1?[Math.sign(cats[atoms[i][0]]-3)]:atoms[i].some(j=>cats[j]>=3)?[1]:[-1,0,1]);
    for(const a of ss[0])for(const b of ss[1])for(const c of ss[2])for(const d of ss[3])for(const e of ss[4])for(const f of ss[5]){
     const s=[a,b,c,d,e,f];
     if(s.slice(0,5).some((x,i)=>(x<0&&s[i+1]<=0)||(x<=0&&s[i+1]<0)))continue;
     if([0,1].some(k=>[0,2,4].every(j=>s[j+k]<=0)&&[1,3].every(j=>s[j+k]>=0)))continue;
     ok=true;
    }
   }
   if(ok)got.push([affected.map(x=>x+1),sel.map(x=>x+1)]);
  }
 }
 return got;
}
const Q=(n,d=1)=>[BigInt(n),BigInt(d)], add=([a,b],[c,d])=>[a*d+b*c,b*d],
 sub=([a,b],[c,d])=>[a*d-b*c,b*d], mul=([a,b],[c,d])=>[a*c,b*d],
 div=([a,b],[c,d])=>[a*d,b*c], gt=([a,b],[c,d])=>a*d>b*c, sq=x=>mul(x,x);
const ck=(v,k)=>{if(!v)throw Error(k);}, pow=(a,n)=>n===0?Q(1):mul(a,pow(a,n-1));
function run(){
 const c0=Q(63,200),D0=Q(11093,10000),z=Q(123,125);
 ck(gt(sub(add(sub(Q(1),sq(c0)),div(pow(c0,4),Q(12))),div(pow(c0,6),Q(360))),div(Q(1),D0)),"diam bound");
 ck(gt(sub(Q(1),sq(mul(div(D0,Q(2)),c0))),sq(z)),"near square root");
 ck(gt(add(add(Q(1),Q(1,81)),mul(Q(2,9),z)),sq(D0)),"near minimum");
 const K0=Q(123,1250), b0=Q(8,81), b1=Q(997,10000), c1=Q(8,25), rho=Q(22181,100000);
 ck(gt(sub(sq(c0),div(pow(c0,4),Q(12))),K0)&&gt(div(K0,Q(2)),sq(rho)),"lower K and rho");
 ck(gt(sub(Q(1),sq(c1)),mul(Q(9),b1)),"band b floor");
 ck(gt(sub(Q(1,9),Q(1,972)),mul(Q(2),sq(sub(Q(1,3),b0)))),"monotone narrow atom cap");
 const U=sub(Q(355,113),mul(Q(4),add(add(rho,div(pow(rho,3),Q(6))),mul(Q(3,40),pow(rho,5)))));
 const L=add(sub(mul(Q(6),c0),b1),div(K0,sub(c0,b1)));
 ck(gt(L,U)&&gt(Q(23,10),U)&&gt(Q(229,100),U),"strict budgets");
 ck(gt(sub(sq(c1),div(pow(c1,4),Q(12))),Q(203,2000))&&gt(add(sub(mul(Q(6),c1),b0),div(Q(203,2000),sub(c1,b0))),U),"outer c budget");
 ck(gt(mul(Q(12,7),Q(215,216)),Q(17,10))&&gt(add(Q(1911,1000),mul(Q(4),b0)),Q(23,10)),"phase slope");
 ck(gt(add(Q(84,100),add(div(mul(Q(3),Q(12,125)),Q(21,100)),b0)),Q(23,10)),"small t budget");
 ck(gt(mul(mul(Q(2),Q(12,125)),Q(29,5)),sq(Q(21,20)))&&gt(add(Q(21,10),mul(Q(2),b0)),Q(229,100)),"Cauchy budget");
 const rows=rosters();
 const canonical=new Set(rows.map(([a,s])=>s.join("")==="136"?a.join(""):a.map(i=>7-i).reverse().join("")));
 const keys=[...canonical].sort().join(",");
 ck(rows.length===14&&keys==="24,25,44,45,46,55,56","exact angle-sign rosters");
 return "Exact strict angle bounds checked.\n14 labeled negative-angle rosters.\nSeven reflected profiles: "+keys+".\n";
}
if(typeof console!=="undefined")console.log(run().trimEnd());
