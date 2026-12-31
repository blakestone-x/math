// Exact finite certificate: all binary-rank-four support families.
"use strict";
const bitcount=n=>{let c=0;while(n){c+=n&1;n>>>=1}return c};
const parity=n=>bitcount(n)&1;
function assert(x,m){if(!x)throw Error(m)}
const stats=Array.from({length:9},()=>({affineSpanningSets:0,systems:0,rank4:0,geometryExcluded:0,rainbow:0,fano:0}));
function spanSize(rows){
 let S=new Set([0]);for(const r of rows)for(const x of [...S])S.add(x^r);return S.size;
}
function fanoTemplate(rows,labels){
 if(labels.length!==7)return false;
 for(let z=0;z<7;z++){
  let Z=1<<z,through=rows.filter(r=>r&Z);
  if(through.length!==3)continue;
  if((through[0]&through[1])!==Z||(through[0]&through[2])!==Z||(through[1]&through[2])!==Z)continue;
  for(const B of rows){if(B&Z)continue;
   let bi=through.map(r=>r&B);
   if(!bi.every(x=>bitcount(x)===1))continue;
   let ai=through.map((r,j)=>r^Z^bi[j]);
   if(!ai.every(x=>bitcount(x)===1))continue;
   if(new Set([Z,...ai,...bi]).size!==7)continue;
   const allowed=new Set([...through,B,ai[0]|ai[1]|bi[2],ai[0]|ai[2]|bi[1],ai[1]|ai[2]|bi[0]]);
   if(allowed.size===7&&rows.every(r=>allowed.has(r)))return true;
  }
 }
 return false;
}
function rainbow(labels,k){
 let used=Array(k).fill(0),order=[...labels].sort((a,b)=>bitcount(b)-bitcount(a));
 function rec(i){
  if(i===order.length)return true;
  let p=order[i],forbidden=0;
  for(let j=0;j<k;j++)if(p>>j&1)forbidden|=used[j];
  for(let c=1;c<8;c*=2){
   if(forbidden&c)continue;
   for(let j=0;j<k;j++)if(p>>j&1)used[j]|=c;
   if(rec(i+1))return true;
   for(let j=0;j<k;j++)if(p>>j&1)used[j]^=c;
  }
  return false;
 }
 return rec(0);
}
for(let mask=1;mask<256;mask++){
 let S=[];for(let x=0;x<8;x++)if(mask>>x&1)S.push(x|8);
 let k=S.length;
 if(spanSize(S)!==16)continue;
 assert(k>=4&&k<=8,"spanning size");
 const counts=stats[k];counts.affineSpanningSets++;
 let patterns=[];
 for(let l=1;l<16;l++){let p=0;for(let j=0;j<k;j++)if(parity(l&S[j]))p|=1<<j;patterns.push(p)}
 assert(patterns.every(x=>x!==0)&&new Set(patterns).size===15,"column restriction");
 let rem=Array(k).fill(3),labels=[];
 function test(){
  counts.systems++;
  let rows=Array(k).fill(0);
  labels.forEach((p,i)=>{assert(i<24,"max labels");for(let j=0;j<k;j++)if(p>>j&1)rows[j]|=1<<i});
  assert(rows.every(r=>bitcount(r)===3),"row degree");
  if(spanSize(rows)!==16)return;counts.rank4++;
  assert(new Set(rows).size===k,"distinct actual rows");
  for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let l=j+1;l<k;l++)if(bitcount(rows[i]^rows[j]^rows[l])===1){counts.geometryExcluded++;return}
  if(rainbow(labels,k)){counts.rainbow++;return}
  assert(fanoTemplate(rows,labels),"unclassified nonrainbow family");
  counts.fano++;
 }
 function enumerate(i){
  if(i===patterns.length){if(rem.every(x=>x===0))test();return}
  let p=patterns[i],js=[];for(let j=0;j<k;j++)if(p>>j&1)js.push(j);
  let m=Math.min(...js.map(j=>rem[j]));
  for(let c=0;c<=m;c++){
   js.forEach(j=>rem[j]-=c);for(let z=0;z<c;z++)labels.push(p);
   enumerate(i+1);
   for(let z=0;z<c;z++)labels.pop();js.forEach(j=>rem[j]+=c);
  }
 }
 enumerate(0);
}
for(let k=4;k<=8;k++){let s=stats[k];assert(s.rank4===s.geometryExcluded+s.rainbow+s.fano,"classification count")}
assert(stats[4].fano===224&&stats[5].fano===168&&stats[6].fano===56&&stats[7].fano===8&&stats[8].fano===0,"expected classified residual counts");
console.log(JSON.stringify(stats.slice(4)));
