"use strict";
const assert=require("node:assert/strict");
function prime(n){if(n<2)return false;for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true;}
function pow(b,e,p){let r=1;for(;e;e>>=1,b=b*b%p)if(e&1)r=r*b%p;return r;}
function vp(n,l){let s=0;for(;n;n=Math.floor(n/l))s+=Math.floor(n/l);return s;}
let checked=0, exceptional=0, supportChecks=0;
for(let a=4;a<=254;a++){
 if(a%2 && a>127)continue;
 let L=a%2?a:a+2, H=L+(a%2?1:2);
 for(let p=a+1;p*L<=6550;p++)if(prime(p))for(let P=p;P*L<=6550;P*=p){
  let ell=Math.floor(P*L/2)+1;
  while(ell*2<P*H&&!prime(ell))ell++;
  if(ell*2>=P*H){
   assert.deepEqual([a,p,P],[45,59,59]);ell=61;exceptional++;
  }
  const n=a*P-1,U=P/p;
  assert(prime(ell)&&ell*ell>n&&ell>a*U-1&&ell>p);
  let T=[],b=1n;
  for(let i=0;i<a;i++){T.push(Number(b%BigInt(p)));b=b*BigInt(a-1-i)/BigInt(i+1);}
  let byBlock=Array.from({length:a},()=>[0,0]);
  for(let j=0;j<=n;j++){
   const v=vp(n,ell)-vp(j,ell)-vp(n-j,ell);assert(v===0||v===1);
   if(v){const i=Math.floor(j/P),k=j%P;byBlock[i][0]++;byBlock[i][1]+=(k%2?-1:1);}
  }
  for(let e=0;e<p-1;e++){
   const w=byBlock.reduce((r,d,i)=>(r+d[e%2]*pow(T[i],e,p))%p,0);
   if(e%2 && a%4===2)continue;
   assert(w!==0, JSON.stringify({a,p,P,ell,e}));
   if(ell!==61 || a!==45 || P!==59){
    const mid=a%2?(a-1)/2:a/2, val=a%2?T[mid]:T[mid-2];
    const expect=e%2?(a%2?(mid%2?-1:1)*pow(T[mid],e,p):2*pow(T[mid],e,p)):2*ell*pow(val,e,p);
    assert((w-expect)%p===0);
   }
   supportChecks++;
  }
  checked++;
 }
}
assert.equal(checked,2982);assert.equal(exceptional,1);
console.log(JSON.stringify({checked,exceptional,supportChecks}));
