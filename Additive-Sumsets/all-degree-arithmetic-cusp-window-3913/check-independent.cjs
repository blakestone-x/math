"use strict";
const gcd=(x,y)=>y?gcd(y,x%y):Math.abs(x);
const gcdArray=(x,b)=>x.reduce((z,q)=>gcd(z,q),b);
function vec(b,r,visit){const x=Array(r).fill(0);function rec(j){if(j===r)return visit(x);for(let a=0;a<b;a++){x[j]=a;rec(j+1);}}rec(0);}
const divs=(b)=>Array.from({length:b},(_,i)=>i+1).filter(i=>b%i===0);
const localCount=(b,h,r)=>{let z=1n;for(let p=2;p<=b;p++){let e=0,j=0;while(b%p===0){b/=p;e++;}if(!e)continue;while(h%p===0){h/=p;j++;}const P=BigInt(p),E=BigInt(e),J=BigInt(j),K=BigInt(r);z*=j<e?(P**(J+E*(K-1n))-P**(J+(E-1n)*(K-1n))):(P**(E*K)-P**((E-1n)*K));}return z;};
let cases=0,weights=0,tuples=0,averages=0;
for(const r of [2,3,4])for(let b=2;b<=(r===2?65:r===3?27:13);b++){
 const D=divs(b), nums=new Map(D.map(h=>[h,0n])), counts=new Map(D.map(h=>[h,0n]));
 let primitive=0n;
 vec(b,r,x=>{
   const g=gcdArray(x,b);counts.set(g,counts.get(g)+1n);
   if(g===1){primitive++;for(const h of D)if((h*x[0])%b===0)nums.set(h,nums.get(h)+1n);}
   tuples++;
 });
 for(const h of D)if(nums.get(h)!==localCount(b,h,r))throw Error('local weight count');
 const inc=new Map();
 for(const h of D){
   let v=nums.get(h);for(const k of D)if(k<h&&h%k===0)v-=inc.get(k);
   inc.set(h,v);
   if(v<0n||v>BigInt(h)*BigInt(b)**BigInt(r-1))throw Error("increment positivity and ceiling");
   weights++;
 }
 let exact=0n,average=0n;
 for(const h of D){
   exact+=inc.get(h)*(BigInt(b/h)**BigInt(r));
   average+=counts.get(h)*nums.get(h);
   cases++;
 }
 if(exact!==average||average!==primitive*(BigInt(b)**BigInt(r-1)))throw Error("average identity");
 averages++;
}
console.log({cases,weights,tuples,averages});