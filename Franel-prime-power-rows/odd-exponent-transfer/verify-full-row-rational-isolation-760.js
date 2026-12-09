"use strict";
const assert=require("node:assert/strict");
function prime(n){if(n<2)return false;for(let j=2;j*j<=n;j++)if(n%j===0)return false;return true;}
function pow(b,e,p){let a=1;for(;e;e>>=1,b=b*b%p)if(e&1)a=a*b%p;return a;}
function val(n,l){let v=0;while(n){n=Math.floor(n/l);v+=n;}return v;}
function row(n,p){const out=[1];for(let j=1;j<=n;j++)out.push(out[j-1]*(n+1-j)%p*pow(j,p-2,p)%p);return out;}
let profiles=0,entries=0,branches=0,usable=0,topEven=0,missing=0;
for(let p=3;p<=67;p+=2)if(prime(p))for(let q=1;q<=3;q++){
 const P=p**q;if(P>3000)continue;
 for(let a=1;a<p;a++)for(const side of [-1,1]){
  if(side===1&&a===1)continue;
  const n=a*P-1;
  let l;
  if(side===-1){for(let j=P-1;j*(a+1)>a*P;j--)if(prime(j)&&j*j>n&&(p-1)%j){l=j;break;}}
  else {for(let j=P+1;j*(a-1)<a*P;j++)if(prime(j)&&j*j>n){l=j;break;}}
  if(!l){missing++;continue;}
  const d=Math.abs(P-l),t=row(a-1,p),ts=Array(a).fill(0),us=Array(a).fill(0),vn=val(n,l);
  for(let b=0;b<a;b++)for(let k=0;k<P;k++){
   const j=b*P+k,v=vn-val(j,l)-val(n-j,l);
   const w=side===-1?+(k>=(a-b)*d&&k<l-b*d):+(k<b*d||k>=P-(a-b-1)*d);
   assert.equal(v,w); entries++;
   if(v){ts[b]++;us[b]+=k%2?-1:1;}
  }
  for(let e=0;e<p-1;e++){
   let c=0,z=0;
   for(let b=0;b<a;b++){const w=pow(t[b],e,p);c=(c+w)%p;z=(z+w*((e&1)?us[b]:ts[b]))%p;}
   const L=(e&1)?(side===-1?1:0):(side===-1?l-a*d:(a-1)*d);
   assert.equal(z,c*L%p);branches++;
   if(z){usable++;if(side===1&&a===p-1&&e%2===0)topEven++;}
  }
  profiles++;
 }
}
console.log(JSON.stringify({profiles,entries,branches,usable,topEven,missing}));
function sums(n,m){let c=1n,s=1n;for(let k=1;k<=n;k++){c=c*BigInt(n+1-k)/BigInt(k);s+=c**BigInt(m);}return s;}
let strictPositive=0;
for(let p=3;p<=19;p+=2)if(prime(p))for(let a=1;a<p;a++)for(let q=1;q<=2;q++){
 const P=p**q,U=P/p,n=a*P-1,np=a*U-1;
 for(let m=2;m<=7;m++){assert(sums(n,m)<sums(np,m)*(1n<<BigInt((n-np)*m)));strictPositive++;}
}
console.log(JSON.stringify({strictPositive}));
