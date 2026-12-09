"use strict";
function pow(a,b,m){let x=1n;for(a%=m;b;b>>=1n,a=a*a%m)if(b&1n)x=x*a%m;return x;}
function inv(a,m){let x=1n,y=0n,n=m;a=(a%m+m)%m;while(n){let q=a/n;[a,n]=[n,a-q*n];[x,y]=[y,x-q*y];}if(a!==1n)throw Error("nonunit");return (x%m+m)%m;}
function comb(n,j){let a=1n;for(let i=1;i<=j;i++)a=a*BigInt(n-i+1)/BigInt(i);return a;}
function bernoulli(p){
 const B=[1n], m=Number(p);
 for(let n=1;n<=m-3;n++){
  let x=0n;for(let j=0;j<n;j++)x=(x+comb(n+1,j)*B[j])%p;
  B.push((-x*inv(BigInt(n+1),p)%p+p)%p);
 }
 return B[m-3];
}
function unit(a,p){while(a%p===0n)a/=p;return a;}
function v(a,p){let n=0;while(a%p===0n){a/=p;n++;}return n;}
function rows(a,L,p,m){
 let b=1n,n=a*L-1,ret=[],prod=1n,sums=[0n,0n,0n],base=1n;
 for(let k=0;k<=n;k++){
  const j=k%L,i=(k-j)/L,u=unit(b,p)%m;
  if(!j)base=inv(unit(comb(a-1,i),p),m);
  const x=u*base%m;
  prod=prod*(j%2===0?x:inv(x,m))%m;
  for(const [l,r] of [1n,3n,5n].entries())sums[l]=(sums[l]+pow(x,r,m))%m;
  if(j===L-1){ret.push([prod,sums]);prod=1n;sums=[0n,0n,0n];}
  if(k<n)b=b*BigInt(n-k)/BigInt(k+1);
 }
 return ret;
}
let count=0,evals=0;
for(const [p0,as,depth] of [[3,[3,6,9,12,18],4],[5,[5,10,15,25],3],[7,[7,14,21,49],3],[11,[11,22,33],2],[13,[13,26,39],2]]){
 const p=BigInt(p0),B=p===3n?0n:bernoulli(p)*inv(12n,p)%p;
 for(let q=1;q<=depth;q++){
  const P=p**BigInt(q),U=P/p;
  for(const a of as){
   const A=BigInt(a), scale=p**BigInt(3*q+v(A,p)-(p===3n?1:0)), mod=p*scale;
   const R=pow(2n,A*(P-U),mod),ch=rows(a,Number(P),p,mod),old=rows(a,Number(U),p,mod);
   for(let i=0;i<a;i++){
    const b=BigInt(i);
    const c=p===3n?2n+b*b+b:7n*B*(b*b+b+inv(2n,p));
    const expected=scale*unit(A,p)*c;
    const raw=ch[i][0]*inv(old[i][0]*R,mod)%mod;
    const d=(pow(raw,p-1n,mod)-1n)*inv(p-1n,mod)%mod;
    if((d-expected)%mod!==0n)throw Error([p0,q,a,i,"derivative"]);
    count++;
    for(const [l,r] of [1n,3n,5n].entries()){
     if((ch[i][1][l]-pow(R,r,mod)*old[i][1][l]-r*expected)%mod!==0n)throw Error([p0,q,a,i,r]);
     evals++;
    }
   }
  }
 }
}
console.log("PASS: "+count+" literal normalized block derivatives and "+evals+" odd-power evaluations for prime-divisible multipliers.");
