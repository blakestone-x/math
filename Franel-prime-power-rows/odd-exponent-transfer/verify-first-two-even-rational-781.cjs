"use strict";
function ok(b,m){if(!b)throw Error(m);}
function row(n){
 let b=1n,r=[b];for(let k=1;k<=n;k++){b=b*BigInt(n-k+1)/BigInt(k);r.push(b);}return r;
}
function gcd(a,b){a=a<0n?-a:a;while(b!==0n)[a,b]=[b,a%b];return a;}
function add([a,b],[c,d]){
 const g=gcd(b,d),num=a*(d/g)+c*(b/g),den=b/g*d,h=gcd(num,den);
 return [num/h,den/h];
}
function evaluate(b,m,alt){
 let s=[0n,1n];
 for(let j=0;j<b.length;j++){
  const sign=alt&&j%2?-1n:1n, v=b[j]**BigInt(Math.abs(m));
  s=add(s,m<0?[sign,v]:[sign*v,1n]);
 }
 return s;
}
function isprime(n){if(n<2)return false;for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true;}
function valuation(n,l){let v=0;while(n%l===0n){n/=l;v++;}return v;}
let instances=0,integerArguments=0,primeTerms=0;
for(const p of [3,5,7,11,13,17,19,23,29,31,37,41,43,47]){
 for(let P=p,q=1;P<=550;P*=p,q++){
  const U=P/p;
  for(const a of [1,2]){
   const full=row(a*P-1), small=row(a*U-1);
   if(P>3||a===2){
    let l=a===1?Math.floor(P/2)+1:P+1;
    while(!isprime(l))l++;
    ok(l<(a===1?P:2*P)&&l>small.length-1&&(p-1)%l!==0,"prime interval");
    const start=a*P-l, end=a===1?l:P,L=BigInt(l);
    for(let k=0;k<P;k++){
     ok(valuation(full[k],L)===+(k>=start&&k<end),"prime support");
     primeTerms++;
    }
    ok((end-start)%p!==0,"nonvanishing reduced coefficient");
   }
   if(P<=170){
    const R=2n**BigInt(a*(P-U));
    for(const m of [-3,-2,-1,0,1,2,3,4,5,6,7]){
     const alt=Math.abs(m)%2===1, B=BigInt(Math.abs(m)), scale=R**B;
     const [s,t]=evaluate(full.slice(0,P),m,alt),[u,v]=evaluate(small.slice(0,U),m,alt);
     const delta=m>=0?s*v-u*t*scale:s*v*scale-u*t;
     const root=a===1&&q>=2&&m===1;
     ok((delta===0n)===root,"even integer set");
     integerArguments++;
    }
    instances++;
   }
  }
 }
}
console.log({instances,integerArguments,primeTerms});
