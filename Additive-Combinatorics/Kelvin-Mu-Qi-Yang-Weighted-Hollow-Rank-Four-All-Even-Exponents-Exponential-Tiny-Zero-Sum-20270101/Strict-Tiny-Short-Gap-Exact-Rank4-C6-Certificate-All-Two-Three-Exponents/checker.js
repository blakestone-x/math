"use strict";
// Exact rank-four length-six zero-sum upper-bound certificate.
const assert=(b)=>{if(!b)throw Error("certificate mismatch")};
const V=[];
for(let i=0;i<3;i++)for(const a of [1,2])for(const b of [1,2]){
  const v=[0,0,0,b];v[i]=a;V.push(v);
}
for(const a of [1,2])for(const b of [1,2])for(const c of [1,2])V.push([a,b,c,0]);
const key=v=>v.reduce((a,x)=>a*3+x,0);
const add=(v,w)=>v.map((x,i)=>(x+w[i])%3);
const I=V.map((_,i)=>i), C=new Set(V.map(key));
assert(C.size===20);
const pairs=Array.from({length:81},()=>[]);
for(let i=0;i<20;i++)for(let j=i+1;j<20;j++)pairs[key(add(V[i],V[j]))].push([i,j]);
const secantHist={};
for(let i=0;i<81;i++){
 let v=[Math.floor(i/27),Math.floor(i/9)%3,Math.floor(i/3)%3,i%3];
 let k=key(v.map(x=>2*x%3)), P=pairs[k];
 if(C.has(i))assert(P.length===0);
 else {assert(P.length>=3);secantHist[P.length]=(secantHist[P.length]||0)+1;}
 assert(new Set(P.flat()).size===2*P.length);
}
const layouts=[];
let total=0,safeCount=0,flagCount=0;const flagHist={};
for(let a=0;a<17;a++)for(let b=a+1;b<18;b++)for(let c=b+1;c<19;c++)for(let d=c+1;d<20;d++){
 const L=[a,b,c,d],S=new Set(L),H=I.filter(i=>!S.has(i));
 total++;
 const options=L.map(l=>H.map(h=>[h,pairs[key(add(V[l],V[h]))].filter(([i,j])=>i!==l&&j!==l)]).filter(([h,Q])=>Q.every(([i,j])=>S.has(i)||S.has(j))));
 if(options.some(o=>!o.length))continue;
 safeCount++;
 let ok=0;
 for(let mask=0;mask<16;mask++){
  const A=new Set(L.filter((_,i)=>(mask>>i)&1));
  if(options.every((o,i)=>o.filter(([h,Q])=>Q.every(([u,v])=>A.has(u)||A.has(v))).length>=1+((mask>>i)&1)))ok++;
 }
 if(ok){flagCount++;flagHist[ok]=(flagHist[ok]||0)+1;layouts.push([L,H,options.map(o=>o.map(([h])=>H.indexOf(h)))]);}
}
const patterns=[];
function pat(i,n,c,sum){
 if(n===0){if(sum.every(x=>x===0))patterns.push(c.slice());return;}
 for(let j=i;j<20;j++){c[j]++;pat(j,n-1,c,add(sum,V[j]));c[j]--;}
}
pat(0,6,Array(20).fill(0),[0,0,0,0]);
let totalH=0,firstLightCandidates=0,firstLightSurvivors=0,layoutsSolved=0;
const heavyCountHist={};
for(const [L,H,safe] of layouts){
 const forbid=[],lightPatterns=[];
 for(const c of patterns){
  if(L.some(i=>c[i]>2)||H.some(i=>c[i]>5))continue;
  const F=H.map((h,i)=>c[h]%2?i:-1).filter(i=>i>=0);
  const ls=L.map(i=>c[i]);
  if(ls.every(x=>x===0))forbid.push(F);
  else if(ls[0]>0&&ls.slice(1).every(x=>x===0))lightPatterns.push([F,ls[0]]);
 }
 const remain=Array.from({length:16},(_,i)=>i),order=[];
 while(remain.length){
  let best=remain.map(i=>[i,forbid.filter(F=>F.includes(i)).reduce((s,F)=>s+8**F.filter(x=>order.includes(x)).length,0)]).sort((a,b)=>b[1]-a[1])[0][0];
  order.push(best);remain.splice(remain.indexOf(best),1);
 }
 const pos=Array(16);order.forEach((v,i)=>pos[v]=i);
 const checks=Array.from({length:16},()=>[]);
 for(const F of forbid){
  const Q=F.map(x=>pos[x]).sort((a,b)=>a-b),last=Q.pop();
  assert(last!==undefined);checks[last].push(Q);
 }
 const vals=[];let count=0,survivors=0;
 function leaf(){
  count++;
  const p=H.map((_,i)=>vals[pos[i]]);
  const lp=lightPatterns.map(([F,l])=>[F.reduce((x,i)=>x^p[i],0),l]);
  for(let a=0;a<safe[0].length;a++)for(let b=a;b<safe[0].length;b++){
   firstLightCandidates++;
   const u=p[safe[0][a]],v=p[safe[0][b]];
   if(lp.some(([x,l])=>l===1?(x===u||x===v):x===(u^v)))continue;
   survivors++;firstLightSurvivors++;
  }
 }
 // Normalize first label to zero and each first vector outside the
 // span of preceding labels to the next standard basis vector.
 function dfs(i,used,span){
  if(i===16){leaf();return;}
  let banned=used;
  for(const Q of checks[i]){let x=0;for(const j of Q)x^=vals[j];banned|=1<<x;}
  for(let v=0;v<Math.min(16,span+1);v++){
   if(banned&(1<<v))continue;
   vals[i]=v;dfs(i+1,used|(1<<v),v===span?2*span:span);
  }
 }
 vals[0]=0;dfs(1,1,1);
 assert(survivors===0);
 totalH+=count;heavyCountHist[count]=(heavyCountHist[count]||0)+1;layoutsSolved++;
}
const out={cap:C.size,secantHist,layoutsTotal:total,safeCount,flagCount,flagHist,quotientPatterns:patterns.length,layoutsSolved,totalH,heavyCountHist,firstLightCandidates,firstLightSurvivors};
console.log(JSON.stringify(out));
assert(total===4845&&safeCount===780&&flagCount===60&&patterns.length===2160&&layoutsSolved===60&&totalH===8640&&firstLightSurvivors===0);
console.log("PASS: no length-88 zero-sum-free-in-length-six sequence survives");
