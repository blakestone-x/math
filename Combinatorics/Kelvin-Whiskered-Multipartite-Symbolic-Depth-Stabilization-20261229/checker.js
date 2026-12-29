'use strict';
let seed=781293;
function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
const pop=x=>{let n=0;while(x){x&=x-1;n++;}return n};
function model(parts){
 const n=parts.reduce((a,b)=>a+b,0),q=parts.length,full=(1<<(2*n))-1;
 let fac=[((1<<n)-1)<<n],group=[],idx=0;
 for(let m of parts){let inds=[];for(let j=0;j<m;j++)inds.push(idx++);group.push(inds);
  for(let h=1;h<(1<<m);h++){let f=fac[0];for(let j=0;j<m;j++)if(h>>j&1){f^=1<<(inds[j]+n);f|=1<<inds[j];}fac.push(f);}
 }
 function degree(a,k){
  let N=0;for(let i=0;i<2*n;i++)if(a[i]<0)N|=1<<i;
  if(pop(N)>q-1)return [0,0];
  let F=[];
  for(const f of fac)if((f&N)===N){
   let sum=0;for(let i=0;i<2*n;i++)if(!(f>>i&1))sum+=a[i];
   if(sum<k)F.push(f^N);
  }
  if(!F.length)return [0,0];
  const faces=new Set();for(const f of F){let s=f;while(true){faces.add(s);if(!s)break;s=(s-1)&f;}}
  const lists=Array.from({length:n+2},()=>[]);
  for(const f of faces)lists[pop(f)].push(f);
  function rank(p){
   if(p<=0||!lists[p].length)return 0;
   const ix=new Map(lists[p-1].map((f,i)=>[f,i])),basis=new Map();
   for(let f of lists[p]){
    let b=0n;for(let i=0;i<2*n;i++)if(f>>i&1)b^=1n<<BigInt(ix.get(f^(1<<i)));
    while(b){const t=b&-b;if(basis.has(t))b^=basis.get(t);else{basis.set(t,b);break;}}
   }return basis.size;
  }
  let low=0,at=0;for(let i=pop(N);i<=q-1;i++){let p=i-pop(N);let h=lists[p].length-rank(p)-rank(p+1);if(h>0){if(i<q-1)low++;else at++;}}
  return [low,at];
 }
 return {n,q,degree,group};
}
let profiles=0,checks=0,at=0,witnesses=0;
const P=[[1,1],[1,2],[1,1,1],[2,2],[1,3],[1,1,2],[1,1,1,1],[2,3],[1,2,2],[1,1,3],[2,2,2],[1,1,2,2],[1,1,1,3],[3,3]];
for(const p of P){
 const {n,q,degree,group}=model(p),m=Math.max(...p),r=Math.max(2,q-p.filter(x=>x===1).length),K=(r-1)*m+1;
 for(let k=1;k<=K+2;k++){
  function test(a){const [low,eq]=degree(a,k);if(low||eq&&k<K)throw Error(JSON.stringify({p,k,a,low,eq}));checks++;if(eq)at++;}
  if(n<=3){let a=Array(2*n),lim=k+1;function rec(i){if(i===a.length){test(a);return;}for(let v=-1;v<=k;v++){a[i]=v;rec(i+1);}}rec(0);}
  else for(let z=0;z<3000;z++)test(Array.from({length:2*n},()=>rnd(k+2)-1));
  if(k>=K){
   const rem=q-r,chosen=new Set();for(let j=0;j<q&&chosen.size<rem;j++)if(p[j]===1)chosen.add(j);
   let a=Array(2*n).fill(0);let first=-1;
   for(let j=0;j<q;j++){if(chosen.has(j)){a[n+group[j][0]]=-1;continue;}for(let i of group[j])a[i]=1;a[group[j][0]]+=m-p[j];if(first<0)first=group[j][0];}
   a[first]+=k-K;a[n+first]+=k-K;
   const [low,eq]=degree(a,k);if(low||!eq)throw Error('construction fail');witnesses++;
  }
 }
 profiles++;
}
console.log(JSON.stringify({profiles,checks,equalityDegrees:at,witnesses}));

