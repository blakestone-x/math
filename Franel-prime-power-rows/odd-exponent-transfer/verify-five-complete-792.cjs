"use strict";
const assert=require("node:assert/strict");
const isPrime=n=>{if(n<2)return false;for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true;};
const jobs=[];
const cutoff=(U,P)=>{const h=(5*U-1)/2;let k=0,v=1;while(v<10*U){v*=2;k++;}let l=0;v=1;while(v<=10*P){v*=2;l++;}return Math.max((h+1)*k,l);};
for(let p=19;p<3500;p++){
 if(![19,23].includes(p%24)||!isPrime(p))continue;
 const U=p,P=p*p;
 if(U<500)for(let m=2;m<=7;m++)jobs.push({U,P,m});
 jobs.push({U,P,m:8});
 if(U<420)for(let m=9,K=cutoff(U,P);m<K;m++)jobs.push({U,P,m});
}
const totals=[0,0,0];
for(const {m} of jobs)totals[m<=7?0:m===8?1:2]++;
const mod=(x,l)=>(x%l+l)%l;
function engine(l){
 function pow(a,n){let r=1;for(;n;n=Math.floor(n/2),a=a*a%l)if(n%2)r=r*a%l;return r;}
 const tables=Array.from({length:l-1},()=>Array(l));
 function digit(a,m){
  const cache=tables[(m-1)%(l-1)];
  if(cache[a])return cache[a];
  let c=1,sum=0;
  const pref=[0];
  for(let k=0;k<=a;k++){sum=mod(sum+(k%2?-1:1)*pow(c,m),l);pref.push(sum);c=c*(a-k)%l*pow(k+1,l-2)%l;}
  return cache[a]=pref;
 }
 function prefix(T,m,b){
  let n=5*T-1;const digs=[];
  while(n){digs.push([n%l,b%l]);n=Math.floor(n/l);b=Math.floor(b/l);}
  const suffix=[1];
  for(let i=0;i<digs.length;i++){const [a]=digs[i];suffix.push(suffix[i]*digit(a,m)[a+1]%l);}
  let accum=0,eq=1;
  for(let i=digs.length-1;i>=0;i--){
   const [a,b]=digs[i], row=digit(a,m);
   accum=mod(accum+eq*row[Math.min(b,a+1)]*suffix[i],l);
   if(b>a)return accum;
   eq=mod(eq*(row[b+1]-row[b]),l);
  }
  return mod(accum+eq,l);
 }
 const cache=new Map();
 function weighted(T,m){
  const key=T*(l-1)+(m-1)%(l-1);
  if(!cache.has(key)){const M=(m-1)%(l-1)+1;cache.set(key,mod(4*prefix(T,M,T-1)-3*prefix(T,M,2*T-1)+prefix(T,M,3*T-1),l));}
  return cache.get(key);
 }
 function direct(T,m){let c=1n,sum=0;for(let j=0,n=5*T-1;j<3*T;j++){
  const b=Math.floor(j/T),k=j%T,w=(b===2?1:2)*(k%2?-1:1);
  sum=mod(sum+w*pow(Number(c%BigInt(l)),m),l);
  c=c*BigInt(n-j)/BigInt(j+1);
 }return sum;}
 for(const T of [1,7,19,23,49])for(const m of [1,2,3,7,8,9,12])assert.equal(weighted(T,m),direct(T,m));
 return ({U,P,m})=>mod(weighted(P,m)-pow(2,(5*(P-U)*m)%(l-1))*weighted(U,m),l);
}
let left=jobs, history=[],activeL=0,activeEngine;
for(const l of [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251]){
 left=left.filter(job=>engineFor(l)(job)===0);
 history.push([l,left.length]);if(!left.length)break;
}
function engineFor(l){if(activeL!==l){activeL=l;activeEngine=engine(l);}return activeEngine;}
console.log(JSON.stringify({totals,history,left:left.slice(0,20)}));
assert.equal(left.length,0);

function second(l){
 const C=Array.from({length:l},()=>Array(l).fill(0));C[0][0]=1;
 for(let a=1;a<l;a++){C[a][0]=1;for(let b=1;b<=a;b++)C[a][b]=(C[a-1][b]+C[a-1][b-1])%l;}
 const powers=Array.from({length:l-1},()=>Array(l).fill(0));
 for(let a=1;a<l;a++){let x=1;for(let r=0;r<l-1;r++){x=x*a%l;powers[r][a]=x;}}
 const cache=new Map();
 const w=(T,m)=>{
  const r=(m-1)%(l-1),key=T*(l-1)+r;
  if(cache.has(key))return cache.get(key);
  const n=5*T-1;
  let B=1;while(B*l<=n)B*=l;
  const full=new Map();
  const all=(N,S)=>{
   if(N===0)return 1;
   const key=N+":"+S;if(full.has(key))return full.get(key);
   const q=Math.floor(N/S), c=N%S;
   let u=0;for(let j=0;j<=q;j++)u+=(j%2?-1:1)*powers[r][C[q][j]];
   const result=mod(u*(S===1?1:all(c,S/l)),l);full.set(key,result);return result;
  };
  const upto=(N,b,S)=>{
   if(b<0)return 0;
   if(b>=N)return all(N,S);
   const d=Math.floor(N/S),q=Math.floor(b/S),c=N%S;
   let u=0;for(let j=0;j<q;j++)u+=(j%2?-1:1)*powers[r][C[d][j]];
   const same=(q%2?-1:1)*powers[r][C[d][q]];
   const sub=upto(c,b%S,S/l);
   return mod(u*(S===1?1:all(c,S/l))+same*sub,l);
  };
  const z=mod(4*upto(n,T-1,B)-3*upto(n,2*T-1,B)+upto(n,3*T-1,B),l);
  cache.set(key,z);return z;
 };
 return ({U,P,m})=>mod(w(P,m)-powers[(5*(P-U)*m+l-2)%(l-1)][2]*w(U,m),l);
}
let independent=jobs;const audit=[];
for(const [l,want] of history){
 const criterion=second(l);independent=independent.filter(x=>criterion(x)===0);
 assert.equal(independent.length,want);audit.push([l,want]);
}
assert.deepEqual(totals,[138,123,116374]);
assert.deepEqual(history,[[101,1937],[103,165],[107,89],[109,4],[113,1],[127,1],[131,0]]);
console.log(JSON.stringify({independent:audit}));
function verifyAnalyticConstants(){
 assert(41n**5n*8192n<50n**5n*3125n);
 assert(33n**5n*8192n>40n**5n*3125n);
 assert(49n**5n*3456n<50n**5n*3125n);
 assert(9801n**5n*3456n>10000n**5n*3125n);
 assert(640n*71n**79n<82n**79n);
 assert(17n*71n**5n<16n*82n**5n);
 assert(10000n*195n**2499n<196n**2499n);
 assert(501n*195n**5n<500n*196n**5n);
 assert(34n**199n>315n*33n**199n);
 assert(49033n**17499n>18900n*49005n**17499n);
 assert(9838n**2099n>1890n*9801n**2099n);
 // cos(pi/6+.03) > .866*(1-.03^2/2)-.015.
 assert(433n*(20000n-9n)-150n*20000n/20n>425n*20000n);
 const over=(a,b,c,d)=>{ // Taylor lower bound 1-t²/2+t⁴/24-t⁶/720 > c/d, t=a/b.
  const q=720n*b**6n-360n*a*a*b**4n+30n*a**4n*b*b-a**6n;
  assert(q*d>c*720n*b**6n);
 };
 over(2757n,14000n,49033n,50000n);
 over(2263n,12600n,4919n,5000n);
 const t=157n,b=700n;assert(40n*(24n*b**4n-12n*t*t*b*b+t**4n)<39n*24n*b**4n);
 assert(2n*71n**2n>100n**2n);
 const small=[13,17,29,37].map(p=>{let v=4%p,o=1;while(v!==1){v=v*4%p;o++;}return o;});
 assert.deepEqual(small,[6,4,14,18]);
 console.log(JSON.stringify({analyticConstantChecks:true,smallOuterOrders:small}));
}
verifyAnalyticConstants();
