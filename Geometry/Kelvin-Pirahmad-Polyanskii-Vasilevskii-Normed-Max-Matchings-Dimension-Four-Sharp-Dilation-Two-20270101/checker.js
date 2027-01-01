'use strict';
let cnt=0,cert=0,enumerated=0,first=null;
for(let n=5;n<=64;n++){
 let S=[];
 for(let i=0;i<n;i++){
  let a=Array(n).fill(0),b=Array(n).fill(0);
  a[i]=19;a[(i+1)%n]=21;
  b[i]=20;b[(i+1)%n]=-1;b[(i+2)%n]=20;b[(i+3)%n]=1;
  S.push(a,b);
 }
 if(new Set(S.map(x=>x.join(','))).size!==2*n||S.some(x=>x.reduce((s,v)=>s+v,0)!==40))throw Error('points');
 const D=(a,b)=>Math.max(...a.map((x,k)=>Math.abs(x-b[k])));
 for(let i=0;i<2*n;i++)for(let j=i+1;j<2*n;j++){
  let d=D(S[i],S[j]),chosen=(i%2===0&&j===i+1);
  if(chosen?d!==22:d>21)throw Error('distance');
  cnt++;
 }
 let num=39*n-80,den=22*n;
 if(num<=den)throw Error('ratio');
 for(let i=0;i<n;i++){
  let c=S[2*i].map((x,k)=>x+S[2*i+1][k]),vals=c.map(v=>Math.abs(n*v-80));
  if(Math.max(...vals)!==num)throw Error('center');
  cert++;
 }
 if(n===5){
  function* mat(a){if(!a.length){yield [];return}
   for(let j=1;j<a.length;j++)for(let tail of mat(a.slice(1,j).concat(a.slice(j+1))))yield [[a[0],a[j]],...tail]
  }
  let best=-1,k=0;
  for(const m of mat(Array.from({length:10},(_,i)=>i))){
   let w=m.reduce((s,[i,j])=>s+D(S[i],S[j]),0);enumerated++;
   if(w>best){best=w;k=1}else if(w===best)k++;
  }
  if(best!==110||k!==1)throw Error('matching');
  first={scaledWeight:best,maximizers:k,ratio:'115/110'};
 }
}
if(!(5n*22n**40n<23n**40n&&5n*21n**40n<22n**40n))throw Error('norm comparison');
console.log(JSON.stringify({dimensions:'4..63',allPairs:cnt,centers:cert,matchingEnumerated:enumerated,first,p40Comparisons:'PASS'}));
