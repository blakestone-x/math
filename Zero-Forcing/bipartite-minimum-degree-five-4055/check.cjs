"use strict";
const assert=require("node:assert/strict");
const N=450;
const C=Array.from({length:N},(_,i)=>Array(i+1).fill(0n));
C[0][0]=1n;
for(let n=1;n<N;n++)for(let j=0;j<=n;j++)C[n][j]=(C[n-1][j]??0n)+(C[n-1][j-1]??0n);
const choose=(n,k)=>C[n]?.[k]??0n;
let union=0, deletion=0;
for(let n=6;n<N;n++)for(let k=1;1000*k<=349*n;k++){
 const path=choose(n-k-1,k),all=choose(n,k);
 if(5n*BigInt(n)*choose(n-6,k-5)<=all-path){union++;continue;}
 const z=6n*choose(n,6);let found=false;
 for(let l=k;l<=n;l++){
  const v=5n*choose(l,5)*BigInt(n-l)+6n*choose(l,6);
  const den=BigInt(l-k+1)*z, num=den-BigInt(n)*v;
  if(num>0n&&num*all>=den*choose(l,k)*path){found=true;break;}
 }
 assert(found);
 deletion++;
}
assert.equal(union,25651);assert.equal(deletion,9380);
console.log({union,deletion});
const S=10n**28n,L=34n;
const floor=(n,d)=>n>=0n?n/d:-((-n+d-1n)/d),ceil=(n,d)=>-floor(-n,d);
const add=([a,b],[c,d])=>[a+c,b+d];
const scale=([a,b],n,d=1n)=>n>=0n?[floor(n*a,d),ceil(n*b,d)]:[floor(n*b,d),ceil(n*a,d)];
function lu(a,b){
 assert(a>=b&&a<=2n*b);let x=0n,y=0n,u=a-b,v=a+b;
 for(let j=0n;j<L;j++){const i=2n*j+1n,num=2n*S*u**i,den=i*v**i;x+=floor(num,den);y+=ceil(num,den);}
 return [x,y+ceil(18n*S,8n*(2n*L+1n)*3n**(2n*L+1n))];
}
const l2=lu(2n,1n);
function log(a,b){
 assert(a>0n&&b>0n);
 let e=0n;
 while(a<b){a*=2n;e--;}
 while(a>=2n*b){b*=2n;e++;}
 return add(scale(l2,e),lu(a,b));
}
const E=(a,b)=>add(scale(log(b-2n*a,b),b-2n*a,b),scale(log(b-a,b),-2n*(b-a),b));
const D=(r,s,p,q)=>add(scale(log(r*q,s*p),r,s),scale(log((s-r)*q,s*(q-p)),s-r,s));
for(const [a,b,c,d,p,q] of [[1n,12n,18n,100n,23n,100n],[18n,100n,265n,1000n,40n,100n]]){
 const t=log(q**6n-p**5n*(5n*q-4n*p),q**6n);
 for(const x of [add(t,E(a,b)),add(t,D(c,d,p,q))]){assert(250n*x[0]>S);console.log(x[0].toString());}
}
for(const [a,b,p] of [[265n,283n,292n],[283n,303n,316n],[303n,326n,345n],[326n,349n,378n]]){
 const q=1000n,n=450n;
 const h=add(E(a,q),add(scale(log(a,p),a,q),scale(log(p-a,p),p-a,q)));
 assert(h[0]*1000n>7n*S);console.log(h[0].toString());
 const den=q**6n*(n-5n),num=p**5n*((5n*q-4n*p)*(n-5n)+20n*(q-p));
 assert(20n*q*num<19n*(p-b)*den);
}
assert(1000n*(29n*50n**4n+2n*21n**5n+5n*29n*21n**4n)<698n*50n**5n);
let f=1n,b=1n;
for(let j=1n;j<=5n;j++){f*=j;b*=20n;}
let e=0n,fj=1n;
for(let j=0n;j<=5n;j++){if(j)fj*=j;e+=63n**j*20n**(5n-j)*(f/fj);}
assert(e>20n*b*f);
console.log("PASS");
