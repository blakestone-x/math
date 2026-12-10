"use strict";
const assert=require("node:assert/strict");
const MAX=420000, mark=new Uint8Array(MAX);for(let d=2;d*d<MAX;d++)if(!mark[d])for(let k=d*d;k<MAX;k+=d)mark[k]=1;
const pow=(a,m,l)=>{let z=1;for(;m;m=Math.floor(m/2),a=a*a%l)if(m%2)z=z*a%l;return z;};
const cut=(U,P)=>{let j=0,z=1;while(z<14*U){z*=2;j++;}let k=0;z=1;while(z<=14*P){z*=2;k++;}return Math.max((7*U+1)/2*j,k);};
const jobs=[], counts=[0,0,0,0,0,0,0];
function batch(U,P,u,v,w,j,l,h,caseidx){
 for(let m=l;m<h;m++){jobs.push([U,P,m,u,v,w]);counts[caseidx]++;}
}
for(let p=11;p<MAX;p++)if(!mark[p]){
 let r=p-1;while(!(r%2))r/=2;
 const vals=[6,15,20].map(a=>pow(a,r,p));if(vals.some(v=>v!==1&&v!==p-1))continue;
 const [u,v,w]=vals.map(x=>x===1?1:-1);
 for(let U=p;U<MAX;U*=p){
  const P=p*U;
  let j=0;
  if(U%4===1){
   if((u===1&&v===1&&w===-1)||(u===-1&&v===-1&&w===1))j=2;
  }else{
   if(u===1&&v===-1&&w===1)j=1;
   else if(v===-1&&w===-1||v===1&&w===1)j=3;
  }
  if(j===1&&U<30)batch(U,P,u,v,w,j,2,3,0);
  if(j===2&&U<40)batch(U,P,u,v,w,j,2,4,1);
  if(j===2&&U<120)batch(U,P,u,v,w,j,4,cut(U,P),2);
  if(j===3&&U<800)batch(U,P,u,v,w,j,2,11,3);
  if(j===3)batch(U,P,u,v,w,j,11,12,4);
  if(j===3&&U<1000)batch(U,P,u,v,w,j,12,cut(U,P),5);
 }
}
function engine(l, second){
 const fact=[1],inv=[],pas=[];
 for(let n=0;n<l;n++){
  if(n)fact.push(fact[n-1]*n%l);inv.push(pow(fact[n],l-2,l));
  const r=[1];for(let k=1;k<n;k++)r.push((pas[n-1][k-1]+pas[n-1][k])%l);
  if(n)r.push(1);pas.push(r);
 }
 const memo=Array.from({length:l-1},()=>new Map());
 function table(n,m){
  const row=memo[(m-1)%(l-1)];if(!row.has(n)){
   const a=[0];for(let k=0;k<=n;k++){
    const c=second?pas[n][k]:fact[n]*inv[k]%l*inv[n-k]%l;
    a.push((a[k]+(k%2?-1:1)*pow(c,m,l))%l);
   }
   row.set(n,a);
  }
  return row.get(n);
 }
 function F(N,x,m){
  if(second){
   let power=1;while(power*l<=N)power*=l;
   function block(n,z,k){
    const a=Math.floor(n/k),b=Math.floor(z/k),t=table(a,m);
    if(k===1)return t[Math.min(a,b)+1];
    const tail=n%k, low=block(tail,k-1,k/l);
    if(b>a)return t[a+1]*low%l;
    const prefix=t[b]*low%l, active=t[b+1]-t[b];
    return (prefix+active*block(tail,z%k,k/l))%l;
   }
   return block(N,x,power);
  }
  const digits=[];for(;N;N=Math.floor(N/l),x=Math.floor(x/l))digits.push([N%l,x%l]);
  let pref=1,suf=1;for(const [a,b] of digits){
   const t=table(a,m);pref=b>a?t[a+1]*suf%l:(t[b]*suf+(t[b+1]-t[b])*pref)%l;
   suf=suf*t[a+1]%l;
  }
  return pref;
 }
 const cache=new Map();
 function weight(T,m,u,v,w){
  const key=[T,m%(l-1),u,v,w].join(",");if(cache.has(key))return cache.get(key);
  const N=7*T-1,z=((2+2*u)*F(N,T-1,m)-2*(u+v)*F(N,2*T-1,m)+(2*v+w)*F(N,3*T-1,m)-w*F(N,4*T-1,m))%l;
  cache.set(key,z);return z;
 }
 return job=>{
  const [U,P,m,u,v,w]=job,R=pow(2,(7*(P-U)*m)%(l-1),l);
  return (weight(P,m,u,v,w)-R*weight(U,m,u,v,w))%l===0;
 };
}
function sieve(second){
 let left=jobs;
 const out=[];for(const l of [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173]){
  left=left.filter(engine(l,second));out.push([l,left.length]);if(!left.length)break;
 }
 return {out,left};
}
const one=sieve(false),two=sieve(true);assert.deepEqual(one,two);
assert.equal(one.left.length,0);
console.log(JSON.stringify({counts,number:jobs.length,first:one.out,second:two.out}));
