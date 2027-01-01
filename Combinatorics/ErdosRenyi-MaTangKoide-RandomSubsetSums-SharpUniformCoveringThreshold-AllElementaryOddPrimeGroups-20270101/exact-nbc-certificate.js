"use strict";
// Exact small-field checks of the samplewise NBC / moving truncation identities.
// Run with node <filename>. All integer arithmetic stays exactly representable.
const assert=(a,m)=>{if(!a)throw Error(m)};
const mod=(a,p)=>((a%p)+p)%p;
const pop=a=>{let n=0;for(;a;a&=a-1)n++;return n};
const bits=(a,k)=>Array.from({length:k},(_,j)=>(a>>j)&1);
function rank(rows,p){
 let a=rows.map(r=>r.slice()),r=0;
 if(!a.length)return 0;
 for(let j=0;j<a[0].length&&r<a.length;j++){
  let t=r;while(t<a.length&&!mod(a[t][j],p))t++;
  if(t===a.length)continue;
  [a[t],a[r]]=[a[r],a[t]];
  let q=1;while(mod(q*a[r][j],p)!==1)q++;
  a[r]=a[r].map(x=>mod(q*x,p));
  for(let i=r+1;i<a.length;i++){
   let c=a[i][j];a[i]=a[i].map((x,l)=>mod(x-c*a[r][l],p));
  }r++;
 }return r;
}
function choose(n,r){if(r<0||n<0||r>n)return 0;let q=1;for(let i=1;i<=r;i++)q=q*(n-i+1)/i;return q}
function run(p,d,k,B){
 const N=p**d,M=2**k-1,L=M*B.length,NS=N**k;
 const normal=Array.from({length:M},(_,j)=>bits(j+1,k));
 const independent=Array(2**M).fill(false),circuits=[];
 independent[0]=true;
 for(let s=1;s<2**M;s++){
  const idx=[];for(let j=0;j<M;j++)if(s>>j&1)idx.push(j);
  independent[s]=idx.length<=k&&rank(idx.map(j=>normal[j]),p)===idx.length;
  if(!independent[s]&&idx.every(j=>independent[s^(1<<j)]))circuits.push(s);
 }
 const C=Array(k+2).fill(0);for(const s of circuits)C[pop(s)]++;
 const digit=x=>Array.from({length:d},(_,j)=>Math.floor(x/p**j)%p);
 const sums=Array(k+1).fill(0);let U=0,tests=0;
 for(let a=0;a<NS;a++){
  let rows=Array.from({length:k},(_,j)=>digit(Math.floor(a/N**j)%N));
  let J=0;
  for(let i=0;i<M;i++){
   let z=0;
   for(let l=0;l<d;l++)z+=mod(normal[i].reduce((s,v,j)=>s+v*rows[j][l],0),p)*p**l;
   if(B.includes(z))J|=1<<i;
  }
  if(!J)U++;
  let broken=circuits.filter(c=>(c&J)===c).map(c=>c^(c&-c));
  let count=Array(k+2).fill(0);
  for(let s=J;;s=(s-1)&J){
   if(independent[s]&&!broken.some(b=>(b&s)===b))count[pop(s)]++;
   if(!s)break;
  }
  let partial=0;
  for(let r=0;r<=k;r++){
   partial+=(-1)**r*count[r];sums[r]+=count[r];
   const diff=(-1)**r*(partial-Number(!J));
   assert(diff>=0&&diff<=count[r+1],"samplewise truncation");tests++;
  }
 }
 const w=sums.map((v,r)=>v*N**r/NS);
 for(let r=0;r<=k;r++){
  assert(Number.isInteger(w[r]),"integral weight");
  let bound=M*choose(B.length,2)*choose(L-2,r-2);
  for(let s=3;s<=r+1;s++)bound+=B.length**s*C[s]*choose(L-s+1,r-s+1);
  assert(choose(L,r)-w[r]>=0&&choose(L,r)-w[r]<=bound,"coefficient bound");
 }
 assert(w.reduce((a,v,r)=>a+(-1)**r*v*N**(k-r),0)===U,"exact void");
 console.log(JSON.stringify({p,d,k,B,samples:NS,circuits:circuits.length,tests,void:U,w}));
}
for(const c of [[3,1,3,[1]],[3,1,4,[1,2]],[5,1,3,[1,3]],[3,2,3,[1,4]],[5,1,4,[2]]])run(...c);
console.log("PASS");
