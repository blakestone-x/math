// Exact combinatorial audit of the lane realization in Theorem 2.
const assert=(b,s)=>{if(!b)throw Error(s)};
function realize(r,d,word,b){
 const L=word.length,init=Array.from({length:r},(_,i)=>i<b?1:-1);
 let state=init.slice(),a=[];
 for(const e of word){let j=state.indexOf(-e);assert(j>=0,"walk");a.push(j);state[j]=e}
 const counts=()=>Array.from({length:r},(_,i)=>a.filter(j=>j===i).length);
 function suffixSwap(i,j){
  let s=init.slice(),z=0;
  for(;z<a.length && s[i]!==s[j];z++) s[a[z]]*=-1;
  assert(s[i]===s[j],"pair equality");
  for(;z<a.length;z++){if(a[z]===i)a[z]=j;else if(a[z]===j)a[z]=i}
 }
 if(d%2===0){
  for(;;){let c=counts(),i=c.findIndex(x=>x%2===1);if(i<0)break;
   let j=c.findIndex((x,k)=>x%2===1&&init[k]!==init[i]);assert(j>=0,"even partner");suffixSwap(i,j)}
 }else{
  for(;;){let c=counts(),i=c.findIndex(x=>x>0&&x%2===0);if(i<0)break;
   let j=c.findIndex((x,k)=>x%2===0&&init[k]!==init[i]);assert(j>=0,"odd partner");suffixSwap(i,j)}
  for(;;){let c=counts(),i=c.findIndex(x=>x>=3),j=c.findIndex((x,k)=>x===0&&init[k]===init[i]),k=c.findIndex((x,k)=>x===0&&init[k]===-init[i]);if(i<0||j<0||k<0)break;
   let e=a.map((x,z)=>x===i?z:-1).filter(z=>z>=0);a[e[1]]=k;a[e[2]]=j}
 }
 if(d%2===0||L>=r){
  for(;;){let c=counts(),i=c.indexOf(Math.max(...c)),j=c.indexOf(Math.min(...c));if(c[i]-c[j]<4)break;
   let s=init.slice(),start=-1,found=false;
   for(let z=0;z<a.length;z++){let v=a[z];if(v!==i&&v!==j)continue;
    if(s[i]===s[j])start=z;
    s[v]*=-1;
    if(s[i]===s[j]&&start>=0){if(a[start]===i&&a[z]===i){a[start]=j;a[z]=j;found=true;break}start=-1}
   }
   assert(found,"balancing excursion")
  }
 }
 let c=counts();state=init.slice();
 for(let z=0;z<L;z++){assert(state[a[z]]===-word[z],"final assignment validity");state[a[z]]=word[z]}
 assert(c.every(x=>x<=d),"degree");
 if(d%2===0||L>=r){assert(c.every(x=>x%2===d%2),"parity");assert(Math.max(...c)-Math.min(...c)<=2,"balance")}
 else{assert(c.filter(x=>x===1).length===L&&c.every(x=>x<=1),"inactive");assert(c.filter((x,i)=>x===0&&init[i]===1).length===c.filter((x,i)=>x===0&&init[i]===-1).length,"inactive opposite")}
}
let N=0,odd=0,even=0;
for(let r=1;r<=5;r++)for(let d=2;d<=6;d++)
for(let L=r*d%2;L<=Math.min(r*d,14);L+=2)for(let b=0;b<=r;b++){
 function go(word,p){
  if(word.length===L){if(p===(d%2?r-b:b)){realize(r,d,word,b);N++;if(d%2)odd++;else even++}return}
  if(p>0)go([...word,-1],p-1);if(p<r)go([...word,1],p+1)
 }go([],b)
}
console.log("PASS",N,"feasible ordered words with specified starting inertia;",even,"even-grade;",odd,"odd-grade.")