"use strict";
const assert=require("node:assert/strict");
function prime(n){for(let d=2;d*d<=n;d++)if(n%d===0)return false;return n>=2;}
function binrow(N){const r=[1n];for(let j=0;j<N;j++)r.push(r[j]*BigInt(N-j)/BigInt(j+1));return r;}
const sig=[];for(const u of [-1,1])for(const v of [-1,1])for(const w of [-1,1])sig.push([u,v,w]);
const jobs=[];
for(let p=11;p<3000;p++)if(prime(p))for(let s=0;s<=1;s++)for(const [u,v,w] of sig){
 jobs.push({U:1,P:p,s,u,v,w,m:2});
 if(p<47)jobs.push({U:1,P:p,s,u,v,w,m:3});
}
const q1=jobs.length;
for(let p=11;p<200;p++)if(prime(p))for(let U=p;U<200;U*=p){
 const h=(7*U-1)/2,k=(U+1)/2;let c=1n,x=1n;
 for(let j=1;j<=k;j++){c*=BigInt(h-j+1);x*=BigInt(h+j);}
 for(let m=2;48n*BigInt(U)*(BigInt(h)+1n)**2n*c**BigInt(m)>=x**BigInt(m);m++)
  for(const [u,v,w] of sig)jobs.push({U,P:p*U,s:0,u,v,w,m});
}
const unsigned=jobs.length-q1;
function sieve(list){
 const stages=[];let left=list;
 for(const l of [101,103,107,109,113,127,131]){
  const pow=(a,m)=>{let z=1;for(;m;m>>=1,a=a*a%l)if(m&1)z=z*a%l;return z;};
  const ft=[1];for(let i=1;i<l;i++)ft.push(ft[i-1]*i%l);
  const iv=ft.map(x=>pow(x,l-2));
  const choose=(n,k)=>{let z=1;for(;n;n=Math.floor(n/l),k=Math.floor(k/l)){const a=n%l,b=k%l;if(b>a)return 0;z=z*ft[a]%l*iv[b]%l*iv[a-b]%l;}return z;};
  const memo=new Map();
  function vals(T,m,s){const key=T+":"+m+":"+s;if(memo.has(key))return memo.get(key);
   const a=[0,0,0,0],N=7*T-1;
   for(let j=0;j<4*T;j++){let x=pow(choose(N,j),m);if(s&&(j%T)%2)x=-x;const i=Math.floor(j/T);a[i]=(a[i]+x)%l;}
   memo.set(key,a);return a;
  }
  left=left.filter(({U,P,m,s,u,v,w})=>{
   const [a,b,c,d]=vals(P,m,s),[A,B,C,D]=vals(U,m,s);
   return (2*(a+u*b+v*c)+w*d-pow(2,7*(P-U)*m)*(2*(A+u*B+v*C)+w*D))%l===0;
  });
  stages.push([l,left.length]);if(!left.length)break;
 }
 return {stages,left};
}
const first=sieve(jobs.slice(0,q1)),second=sieve(jobs.slice(q1));
assert.equal(first.left.length,0);assert.equal(second.left.length,0);
for(let m=2;m<=3;m++){
 const a=sig.map(([u,v,w])=>Math.abs(2+2*u*6**m+2*v*15**m+w*20**m));
 assert.equal(Math.min(...a),m===2?20:816);
}
const small=[];
for(let p=11;p<73;p++)if(prime(p)){
 const b=binrow(7*p-1),norm=1n<<BigInt(7*p-1),mass=b.slice(2*p,3*p).reduce((a,b)=>a+b,0n);
 assert(8n*mass<norm);small.push(p);
}
const c11=binrow(76)[38];assert(10n*c11<2n**76n);
assert(20n**2n*(14n*3000n-1n)>4096n**2n);
assert(816n*7n*47n>64n**3n);
assert(3n*2n*(15n**4n+6n**4n+1n)<2n*20n**4n);
const X=7n**7n,Y=128n*3n**3n*4n**4n;
assert(73n*15n*X**72n<8n*Y**72n);
assert(74n*X<73n*Y);
assert(121n*20n*X**110n<Y**110n);
assert(1000n*X**110n<Y**110n);
assert(122n**11n*X**10n<121n**11n*Y**10n);
assert(2n*11n*3n**11n*(5n**11n+2n**11n)<4n**11n*5n**11n);
assert(2n*11n*2n**11n<5n**11n);
const X2=7n**7n,Y2=128n*2n**2n*5n**5n,Y1=128n*6n**6n;
assert(2n*11n*X2**10n<Y2**10n);
assert(11n*X2**10n<Y1**10n);
assert(12n*X2<11n*Y2);
assert(49n*768n*200n**3n<7n**12n*49n*2n);
console.log(JSON.stringify({q1,unsigned,depthOne:first.stages,higherUnsigned:second.stages,smallMassChecks:small.length,central11:String(c11)}));
