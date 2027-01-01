// Exact rational arithmetic checks for the spectral grouping formulas.
"use strict";
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a}
function rat(a,b=1n){if(b<0n){a=-a;b=-b}if(!b)throw Error("zero denominator");let g=gcd(a,b);return [a/g,b/g]}
const add=(x,y)=>rat(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const neg=x=>[-x[0],x[1]], mul=(x,y)=>rat(x[0]*y[0],x[1]*y[1]);
function pow(x,k){return k<0?rat(1n,x**BigInt(-k)):rat(x**BigInt(k))}
const eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
function poly(c,n){let x=0n;for(let i=c.length-1;i>=0;i--)x=x*BigInt(n)+BigInt(c[i]);return x}
function orig(A,n){return A.reduce((z,[x,p])=>z+poly(p,n)*x**BigInt(n),0n)}
let checks=0;function ck(x){checks++;if(!x)throw Error("check "+checks)}
function grouped(A,B,n,m,a,b){
  let t=Math.floor(n/b),r=n-b*t,k=m-a*t,G=new Map();
  function put(root,coef,offset,power,sign){
    let raw=root**BigInt(power),g=abs(raw),z=mul(rat(BigInt(sign)*coef),pow(root,offset));
    z=mul(z,pow(raw/g,t));G.set(g,add(G.get(g)||rat(0n),z));
  }
  for(let [x,p] of A)put(x,poly(p,n),r,b,1);
  for(let [x,p] of B)put(x,poly(p,m),k,a,-1);
  let sum=rat(0n);
  for(let [g,z] of G)sum=add(sum,mul(z,pow(g,t)));
  ck(eq(sum,rat(orig(A,n)-orig(B,m))));
  return G;
}
const fixtures=[
 {A:[[4n,[1]],[3n,[1]]],B:[[2n,[1]],[1n,[1]]],a:2,b:1},
 {A:[[-4n,[1]]],B:[[2n,[1]]],a:2,b:1},
 {A:[[2n,[0,1]]],B:[[2n,[1]]],a:1,b:1},
 {A:[[8n,[1,1]],[-1n,[3,2]]],B:[[4n,[2,1]],[1n,[7]]],a:3,b:2}
];
for(let {A,B,a,b} of fixtures)for(let n=0;n<=25;n++)for(let m=0;m<=50;m++)grouped(A,B,n,m,a,b);
let nonlinear=[];
for(let k=0;k<=10;k++){let n=2**k,m=n+k;let G=grouped(fixtures[2].A,fixtures[2].B,n,m,1,1);ck([...G.values()].every(x=>x[0]===0n));nonlinear.push([n,m]);}
for(let n=1;n<=30;n++){
 let G=grouped(fixtures[0].A,fixtures[0].B,n,2*n,2,1);ck(G.get(4n)[0]===0n);ck(orig(fixtures[0].A,n)-orig(fixtures[0].B,2*n)===3n**BigInt(n)-1n);
 let H=grouped(fixtures[1].A,fixtures[1].B,n,2*n,2,1);ck((H.get(4n)[0]===0n)===(n%2===0));
}
ck(orig([[2n,[1]],[3n,[1]]],1)===orig([[5n,[1]]],1));
console.log(JSON.stringify({checks,nonlinear,finiteIncidentalPair:[1,1],fixtures:4,status:"PASS"},null,2));
