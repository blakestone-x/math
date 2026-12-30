"use strict";
const assert=(p)=>{if(!p)throw Error("mismatch")};
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function lcm(a,b){return a/gcd(a,b)*b}
function primeFactors(m){let r=[];for(let p=2;p*p<=m;p++)if(m%p===0){r.push(p);while(m%p===0)m/=p}if(m>1)r.push(m);return r}
function digits(a,q,n){let d=[];for(let i=0;i<n;i++){d.push(a%q);a=Math.floor(a/q)}return d}
function encode(v,q){let j=0;for(let i=v.length-1;i>=0;i--)j=j*q+v[i];return j}
function pow(a,b,q){let r=1;while(b){if(b&1)r=r*a%q;a=a*a%q;b>>=1}return r}
let fixtures=0,degreeChecks=0,modular=0,emptyFixed=0,allRegular=0,lowDegree=0;
function test(q,n,M,d) {
 const Q=q**n, pts=Array.from({length:Q},(_,i)=>digits(i,q,n));
 const perm=pts.map(v=>encode(d.map((x,i)=>(x+v.reduce((a,b,j)=>a+M[i*n+j]*b,0))%q),q));
 if(new Set(perm).size!==Q)return;
 const len=Array(Q).fill(0);let m=1;
 for(let i=0;i<Q;i++)if(!len[i]){let cyc=[i],j=perm[i];while(j!==i){cyc.push(j);j=perm[j]}for(let x of cyc)len[x]=cyc.length;m=lcm(m,cyc.length)}
 let reg=[];for(let i=0;i<Q;i++)if(len[i]===m)reg.push(i);
 const factors=primeFactors(m),fix=[];
 for(let p of factors){let set=[];for(let i=0;i<Q;i++)if((m/p)%len[i]===0)set.push(i);if(set.length)fix.push(set);else emptyFixed++}
 // Intersection-lattice formula: count dimensions through each degree by
 // inclusion-exclusion and exact monomial enumeration in a model of each intersection.
 const max=n*(q-1), all=pts.map(e=>e.reduce((a,b)=>a+b,0)), h=Array(max+1).fill(0);
 for(let mask=1;mask<1<<fix.length;mask++){
   let I=Array.from({length:Q},(_,i)=>i),s=0;
   for(let j=0;j<fix.length;j++)if(mask>>j&1){s++;const allowed=new Set(fix[j]);I=I.filter(x=>allowed.has(x))}
   let cod=n-Math.round(Math.log(I.length)/Math.log(q));assert(I.length===q**(n-cod));
   for(let i=0;i<q**(n-cod);i++){let deg=cod*(q-1)+digits(i,q,n-cod).reduce((a,b)=>a+b,0);h[deg]+=(s%2?1:-1)}
 }
 const sorted=pts.map((e,i)=>[e,all[i]]).sort((a,b)=>a[1]-b[1]);
 let rank=0,cnt=0,acc=0,bas=new Map(),pos=0;
 for(let deg=0;deg<=max;deg++){
   while(pos<sorted.length&&sorted[pos][1]===deg){let e=sorted[pos++][0];cnt++;
     let col=reg.map(i=>pts[i].reduce((r,x,j)=>r*pow(x,e[j],q)%q,1));
     for(let j=0;j<col.length;j++)if(col[j]){if(!bas.has(j)){let inv=pow(col[j],q-2,q);col=col.map(x=>x*inv%q);bas.set(j,col);rank++;break}let a=col[j],b=bas.get(j);for(let i=j;i<col.length;i++)col[i]=(col[i]-a*b[i]%q+q)%q;}
   }
   acc+=h[deg];assert(cnt-rank===acc);degreeChecks++;
 }
 assert(acc===Q-reg.length);fixtures++;if(m%q===0)modular++;if(reg.length===Q)allRegular++;if(h.slice(0,3).some(x=>x>0))lowDegree++;
}
for(let [q,n] of [[2,1],[2,2],[2,3],[3,1],[3,2]]){
 for(let x=0;x<q**(n*n);x++){let M=digits(x,q,n*n);for(let y=0;y<q**n;y++)test(q,n,M,digits(y,q,n));}
}
let seed=78234731;function rand(q){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%q}
for(let q of [5,7])for(let i=0;i<100;i++){let n=2;test(q,n,Array.from({length:4},()=>rand(q)),[rand(q),rand(q)])}
console.log({fixtures,degreeChecks,modular,emptyFixed,allRegular,lowDegree});