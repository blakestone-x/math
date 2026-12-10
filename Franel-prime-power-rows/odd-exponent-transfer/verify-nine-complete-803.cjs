'use strict';
const assert=require('node:assert/strict');
const MAX=60000, composite=new Uint8Array(MAX);
for(let d=2;d*d<MAX;d++)if(!composite[d])for(let k=d*d;k<MAX;k+=d)composite[k]=1;
function pow(x,n,p){let z=1;for(;n;n=Math.floor(n/2),x=x*x%p)if(n%2)z=z*x%p;return z;}
const signs=Array.from({length:16},(_,i)=>[1,...Array.from({length:4},(_,k)=>((i>>k)&1)?1:-1)]);
const jobs=[],counts=[0,0,0],js=[0,0,0,0,0];
function add(U,P,m,s,sg,cat){jobs.push([U,P,m,s,sg]);counts[cat]++;}
for(let p=11;p<MAX;p++)if(!composite[p]){
 for(let m=2;m<=4;m++)if((m===2&&p<60000)||(m===3&&p<61)||(m===4&&p<17))
   for(let s=0;s<2;s++)for(const sg of signs)add(1,p,m,s,sg,0);
 let o=p-1;while(o%2===0)o/=2;
 const v=[8,28,56,70].map(x=>pow(x,o,p));const real=v.every(a=>a===1||a===p-1);
 const sg=[1,...v.map(a=>a===1?1:-1)];
 let j=0;for(let i=0;i<4;i++)if(sg[i]!==sg[4]*(i%2?-1:1))j=i+1;
 for(let U=p;U<16000;U*=p){const P=p*U;
  if(U<300)for(let m=2;m<60;m++)for(const t of signs)add(U,P,m,0,t,1);
  if(!real||!j)continue;
  let b=1, lg=0;while(b<18*U){b*=2;++lg;}
  const M=9*U*lg+2;
  // No higher exponents need be visited after the relevant first positive-rate range.
  const cap=j===1&&U>=12?3:j===2&&U>=60?3:j===3&&U>=200?5:j===4&&U>=2100?15:j===4&&U>=190?30:M;
  for(let m=2;m<Math.min(cap,M);++m){
    const first=j===1?(m===2?650:12):j===2?(m===2?12:60):j===3?(m<=4?50:200):m<=14?16000:m<=29?2100:190;
    if(U<first){add(U,P,m,1,sg,2);++js[j];}
  }
 }
}
function engine(l,mode){
 const pas=[], fac=[1], inv=[1];
 for(let n=0;n<l;n++){
  const row=[1];for(let k=1;k<n;k++)row.push((pas[n-1][k-1]+pas[n-1][k])%l);
  if(n){row.push(1);fac.push(fac[n-1]*n%l);inv.push(pow(fac[n],l-2,l));}
  pas.push(row);
 }
 const tab=new Map(), cached=new Map();
 function partial(n,m,s){
  const key=(m*2+s)*l+n;if(tab.has(key))return tab.get(key);
  const a=[0];for(let k=0;k<=n;k++){
    const c=mode?pas[n][k]:(fac[n]*inv[k]%l)*inv[n-k]%l;
    a.push((a[k]+(s&&k%2?-1:1)*pow(c,m,l))%l);
  }tab.set(key,a);return a;
 }
 function F(N,k,m,s){
  if(mode){
   let place=1;while(place*l<=N)place*=l;
   function rec(n,k,v){const h=Math.floor(n/v),d=Math.floor(k/v),a=partial(h,m,s);
    if(v===1)return a[Math.min(h,d)+1];
    const full=rec(n%v,v-1,v/l);
    if(d>h)return a[h+1]*full%l;
    return (a[d]*full+(a[d+1]-a[d])*rec(n%v,k%v,v/l))%l;
   }return rec(N,k,place);
  }
  let full=1,t=1;for(;N;N=Math.floor(N/l),k=Math.floor(k/l)){
   const h=N%l,d=k%l,a=partial(h,m,s);
   t=d>h?a[h+1]*full%l:(a[d]*full+(a[d+1]-a[d])*t)%l;
   full=full*a[h+1]%l;
  }return t;
 }
 function row(T,m,s){
  const key=(T*2+s)*l+m;
  if(cached.has(key))return cached.get(key);
  const out=[];let prev=0;
  for(let j=1;j<=5;j++){
   const next=F(9*T-1,j*T-1,m,s);
   out.push((j===5?1:2)*(s&&j%2===0?-1:1)*(next-prev));
   prev=next;
  }cached.set(key,out);return out;
 }
 return ([U,P,m,s,sg])=>{
  const t=(m-1)%(l-1)+1, a=row(U,t,s),b=row(P,t,s);
  const R=pow(2,(9*(P-U)%(l-1))*t,l);
  let z=0;for(let j=0;j<5;j++)z+=sg[j]*(b[j]-R*a[j]);
  return z%l===0;
 };
}
function replay(mode){let left=jobs;const counts=[];
 for(let l=101;l<1000;l++)if(!composite[l]){
  left=left.filter(engine(l,mode));counts.push([l,left.length]);if(!left.length)break;
 }
 assert.equal(left.length,0);return counts;
}
const a=replay(0), b=replay(1);assert.deepEqual(a,b);
console.log(JSON.stringify({counts,js,total:jobs.length,sieve:a}));
