"use strict";
// Independent direct enumeration of deleted cyclic slot signatures,
// and a truncated-product exact check of the diagonal invariant.
const check=(v,s)=>{if(!v)throw Error(s);};
const gcd=(a,b)=>b?gcd(b,a%b):a;
function good(a,k){
 const m=a.length,pos=[];a.forEach((v,j)=>pos[v]=j);
 for(let v=1;v<=m;v++)for(let w=v+1;w<=m&&w-v<=k;w++){
  const t=Math.abs(pos[v]-pos[w]);if(Math.min(t,m-t)+w-v<k+2)return false;
 }
 return true;
}
function subset(n,r,f,a=[],start=1){
 if(!r){f(a);return;}
 for(let x=start;x<=n-r+1;x++){a.push(x);subset(n,r-1,f,a,x+1);a.pop();}
}
const add=(s,k)=>s.set(k,1+(s.get(k)||0));
const stable=s=>JSON.stringify([...s].sort(([a],[b])=>a<b?-1:a>b?1:0));
function distribution(a,k,i,withCuts){
 const m=a.length,cyclic=new Map(),linear=new Map();let cases=0;
 subset(m-i-1,k-i,E=>{
  const gone=new Set(E);for(let t=0;t<i;t++)gone.add(m-t);
  const first=a.findIndex(v=>!gone.has(v));
  check(first>=0,"empty core");
  let slots=[],curr="";
  for(let j=1;j<=m;j++){
   const v=a[(first+j)%m];
   if(!gone.has(v)){slots.push(curr);curr="";}
   else curr+=v>m-i?String.fromCharCode(65+m-v):"-";
  }
  add(cyclic,[...slots].sort().join("|"));cases++;
  if(withCuts)for(let g=0;g<slots.length;g++){
   const u=slots[g];for(let x=0;x<=u.length;x++){
    const others=slots.filter((_,j)=>j!==g);
    others.push(u.slice(0,x),u.slice(x));
    add(linear,others.sort().join("|"));
   }
  }
 });
 return [stable(cyclic),stable(linear),cases];
}
let seed=80323;const rnd=n=>{seed=seed*48271%2147483647;return seed%n;};
let systems=0,parents=0,cases=0,linearFamilies=0,mut=0;
for(let m=9;m<=29;m+=2)for(let k=1;k<=6;k++){
 const samples=[];
 for(let stride=2;stride<m;stride++){
  if(gcd(m,stride)>1)continue;
  const a=Array.from({length:m},(_,i)=>1+i*stride%m);
  if(good(a,k))samples.push(a);if(samples.length===3)break;
 }
 if(!samples.length)continue;
 let x=samples[0].slice();
 for(let y=0;y<150;y++){
  const a=rnd(m),b=rnd(m);
  [x[a],x[b]]=[x[b],x[a]];
  if(!good(x,k)){[x[a],x[b]]=[x[b],x[a]];continue;}
  if(y%5===0&&!samples.some(z=>z.join()===x.join())){samples.push(x.slice());mut++;}
  if(samples.length>=6)break;
 }
 if(samples.length<2)continue;
 const withCuts=m<=19||k<=3;
 for(let i=1;i<=k;i++){
  const p=samples.map(a=>distribution(a,k,i,withCuts));
  check(p.every(v=>v.join()===p[0].join()),"parent-dependent "+[m,k,i]);
  cases+=p.reduce((sum,z)=>sum+z[2],0);
  if(withCuts)linearFamilies++;
 }
 systems++;parents+=samples.length;
}
const mul=(a,b,K)=>Array.from({length:K+1},(_,j)=>a.slice(0,j+1).reduce((s,x,i)=>s+x*b[j-i],0n));
function H(n,K,w){
 const out=[];for(let d=0;d<=K;d++){
  let p=[1n,...Array(K).fill(0n)];
  for(let j=0;j<n-d;j++)p=mul(p,w,K);
  out.push(p[d]);
 }
 return out;
}
let diag=0;
for(let K=0;K<=6;K++)for(let slots=1;slots<=6;slots++)for(let j=0;j<8;j++){
 const w=[1n,...Array.from({length:K},()=>BigInt(rnd(13)+1))];
 const n=Array.from({length:slots},()=>K+rnd(8)),s=n.reduce((x,y)=>x+y,0);
 const f=ns=>ns.reduce((a,x)=>mul(a,H(x,K,w),K),[1n,...Array(K).fill(0n)]);
 const n2=[s-K*(slots-1),...Array(slots-1).fill(K)];
 check(f(n).join()===f(n2).join(),"diagonal invariant");diag++;
}
console.log(JSON.stringify({systems,parents,mutated:mut,cores:cases,linearFamilies,diag}));

function popcnt(x){x-=x>>>1&0x55555555;x=(x&0x33333333)+(x>>>2&0x33333333);return (((x+(x>>>4))&0x0F0F0F0F)*0x01010101)>>>24;}
function smallComb(n,k){const out=[];subset(n,k,a=>out.push(a.reduce((m,v)=>m|(1<<(v-1)),0)));return out;}
function literalMean(old,k,r){
 const m=old.length,n=m+r,masks=smallComb(n,k);
 let total=0,children=0;
 for(let cut=0;cut<m;cut++){
  const a=new Array(n).fill(0);
  function visit(j){
   if(j<r){
    for(let i=0;i<n;i++)if(!a[i]){a[i]=m+1+j;visit(j+1);a[i]=0;}
    return;
   }
   let cur=cut;const w=a.map(v=>v||old[cur++%m]),D=new Set();
   for(const d of masks){
    const pat=[];for(let v of w){const bit=1<<(v-1);if(!(d&bit))pat.push(v-popcnt(d&(bit-1)));}
    D.add(String.fromCharCode(...pat));
   }
   total+=masks.length-D.size;children++;
  }
  visit(0);
 }
 return {total,children};
}
const smallRows=[];
for(const [m,k,r] of [[8,2,3],[11,2,3],[11,3,2],[13,3,2]]){
 const f=[];
 for(let d=2;d<m/2;d++){
  if(gcd(m,d)!==1)continue;const a=Array.from({length:m},(_,j)=>1+j*d%m);
  if(good(a,k))f.push(a);
 }
 if(m===8&&f.length===0) continue;
 const x=f.slice(0,2).map(a=>literalMean(a,k,r));
 if(k===2)check(x.every(o=>o.total===6*m**4+36*m**3+48*m**2+20*m),"r3 k2 poly");
 if(x.length>1)check(x[0].total===x[1].total,"literal nonuniversal");
 if(x.length)smallRows.push({m,k,r,parents:x.length,total:x[0].total,children:x.reduce((s,o)=>s+o.children,0)});
}
console.log(JSON.stringify({literal:smallRows}));
