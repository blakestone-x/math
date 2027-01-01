// Exhaustive Cameron-Preece k-AP prime-modulus search, k>=4 below fixed cap.
// All arithmetic uses safe exact integers: cap <= 118819, products < 1.5e10.
"use strict";
function run(L){
 if(L>118819||L<2)throw Error("range");
 let sp=new Int32Array(L+1);for(let p=2;p<=L;p++)if(!sp[p])for(let j=p;j<=L;j+=p)if(!sp[j])sp[j]=p;
 let found=[],primeCount=0,counts={},pairs={},partitions={};
 const gcd=(a,b)=>b?gcd(b,a%b):a;
 function pow(a,b,p){let x=1;while(b>0){if(b%2)x=x*a%p;a=a*a%p;b=Math.floor(b/2)}return x}
 function fac(n){let pp=[];while(n>1){let p=sp[n],a=1;while(n%p===0){n/=p;a*=p}pp.push([p,a])}return pp}
 for(let p=3;p<=L;p++)if(sp[p]===p){primeCount++;let f=fac(p-1);if(f.length<4)continue;let g=2;while(f.some(([q])=>pow(g,(p-1)/q,p)===1))g++;
 let cache=new Map(),blocks=[],iv=Array(f.length);for(let d=1;d<f.length;d++)iv[d]=pow(d,p-2,p);
 function gens(m){if(cache.has(m))return cache.get(m);let h=pow(g,(p-1)/m,p),x=1,a=[];for(let i=1;i<m;i++){x=x*h%p;if(gcd(i,m)===1)a.push(x)}cache.set(m,a);return a}
 function ord(a,m){return a!==0&&a!==1&&pow(a,m,p)===1&&f.every(([q])=>m%q!==0||pow(a,m/q,p)!==1)}
 function check(ms,k){partitions[k]++;ms=ms.slice().sort((a,b)=>a-b);let A=gens(ms[0]),B=gens(ms[1]);
  for(let i=0;i<Math.ceil(k/2);i++)for(let j=0;j<k;j++)if(j!==i&&!(i===(k-1)/2&&j>(k-1)/2)){
   let diff=j-i,inv=iv[Math.abs(diff)];if(diff<0)inv=p-inv;let rest=Array.from({length:k},(_,i)=>i).filter(z=>z!==i&&z!==j);
   for(let a of A)for(let b of B){pairs[k]++;let d=((b-a+p)*inv)%p,x=(a-i*d+p*k)%p,rem=ms.slice(2),ap=Array.from({length:k},(_,z)=>(x+z*d)%p),orders=Array(k).fill(0);orders[i]=ms[0];orders[j]=ms[1];
    for(let z of rest){let pos=rem.findIndex(m=>ord(ap[z],m));if(pos<0)break;orders[z]=rem[pos];rem.splice(pos,1)}
    if(!rem.length)found.push({p,g,ap,d,orders})
   }
  }
 }
 function dfs(i,k){if(i===f.length){if(blocks.length===k)check(blocks,k);return}if(blocks.length+f.length-i<k)return;let a=f[i][1];for(let j=0;j<blocks.length;j++){blocks[j]*=a;dfs(i+1,k);blocks[j]/=a}if(blocks.length<k){blocks.push(a);dfs(i+1,k);blocks.pop()}}
 for(let k=4;k<=f.length;k++){counts[k]=(counts[k]||0)+1;partitions[k]??=0;pairs[k]??=0;dfs(0,k)}
 }
 return {L,primeCount,counts,partitions,pairs,found};
}

const p=118819,A=[17314,55926,94538,14331],M=[41,7,9,46],d=38612;
function assert(ok,msg){if(!ok)throw Error(msg)}
for(let k=2;k*k<=p;k++)assert(p%k!==0,"prime witness");
let gcd=(a,b)=>b?gcd(b,a%b):a;
let pow=(a,b)=>{let x=1;while(b){if(b%2)x=x*a%p;a=a*a%p;b=Math.floor(b/2)}return x};
for(let j=0;j<4;j++){assert(A[j]!==1&&A[j]>0&&A[j]<p,"factor element");assert((A[0]+j*d)%p===A[j],"AP");assert(pow(A[j],M[j])===1,"order");for(let q=2;q<=M[j];q++)if(M[j]%q===0&&Array.from({length:Math.max(0,q-2)},(_,i)=>i+2).every(t=>q%t!==0))assert(pow(A[j],M[j]/q)!==1,"exact order");for(let i=0;i<j;i++)assert(gcd(M[j],M[i])===1,"coprime")}
assert(M.reduce((a,b)=>a*b,1)===p-1,"product");
let r=run(p);
let expected={L:118819,primeCount:11199,counts:{4:4549,5:735,6:14},partitions:{4:11934,5:931,6:14},pairs:{4:967356,5:44920,6:540},found:[{p:118819,g:2,ap:[17314,55926,94538,14331],d:38612,orders:[41,7,9,46]}]};
assert(JSON.stringify(r)===JSON.stringify(expected),"search mismatch "+JSON.stringify(r));
console.log("PASS "+JSON.stringify(r));
