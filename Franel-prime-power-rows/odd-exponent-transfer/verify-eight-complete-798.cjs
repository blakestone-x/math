"use strict";
const assert=require("node:assert/strict");
const prime=n=>{for(let d=2;d*d<=n;d++)if(n%d===0)return false;return n>=2;};
const pow=(x,k,p)=>{let z=1;for(;k;k=Math.floor(k/2),x=x*x%p)if(k%2)z=z*x%p;return z;};
function group(p){for(let g=2;g<p;g++){let a=new Map(),x=1;do{a.set(x,a.size);x=x*g%p;}while(x!==1);if(a.size===p-1)return [g,a];}}
let jobs=[];
for(let U=11;U<50;U++)if(prime(U)){let c=1n,x=1n;
for(let j=3*U;j<4*U;j++){c*=BigInt(j);x*=BigInt(8*U-j);}
for(let m=2;BigInt(48*U*(4*U+1)**2)*c**BigInt(m)>=x**BigInt(m);m++)
for(let r=0;r<U-1;r+=2)jobs.push([U,m,r]);}
const initial=jobs.length, history=[];
let x=1n;for(let j=0;j<43;j++)x=x*BigInt(87-j)/BigInt(j+1);
assert(100n*x<9n*2n**87n);
assert(16384n*x<1468n*2n**87n);
assert(128n*44n*x<6n*87n*2n**87n);
assert(11n*7n**10n<9n**10n);
assert(65536n*9n<84375n*7n);
const used=new Map();
for(let round=0;round<12&&jobs.length;round++){
 const cache=new Map();
 jobs=jobs.filter(([p,m,r])=>{
  let l=used.get(p)||p;
  if(!cache.has(p)){
    do{l++;}while((l-1)%(p-1)||!prime(l));used.set(p,l);
    const [g]=group(l),[,logs]=group(p),w=pow(g,(l-1)/(p-1),l);
    const f=[1];for(let i=1;i<l;i++)f.push(f[i-1]*i%l);
    const inv=f.map(x=>pow(x,l-2,l));
    cache.set(p,{l,logs,w,f,inv,mem:new Map()});
  }
  const z=cache.get(p);l=z.l;
  function profile(T){const key=T+":"+m;if(z.mem.has(key))return z.mem.get(key);
    const N=8*T-1,F=Array(4).fill(0);
    for(let k=0;k<4*T;k++){
      let n=N,j=k,v=1;
      while(n){const a=n%l,b=j%l;if(a<b){v=0;break;}
       v=v*z.f[a]%l*z.inv[b]%l*z.inv[a-b]%l;n=Math.floor(n/l);j=Math.floor(j/l);
      }
      const i=Math.floor(k/T);F[i]=(F[i]+pow(v,m,l))%l;
    }
    z.mem.set(key,F);return F;
  }
  const A=profile(p*p),B=profile(p),R=pow(2,8*(p*p-p)*m,l),bb=[1,7,21,35];
  let v=0;for(let i=0;i<4;i++)v=(v+pow(z.w,r*z.logs.get(bb[i]%p),l)*(A[i]-R*B[i]))%l;
  return v===0;
 });
 history.push(jobs.length);
}
assert.equal(jobs.length,0);
console.log(JSON.stringify({initial,history}));
