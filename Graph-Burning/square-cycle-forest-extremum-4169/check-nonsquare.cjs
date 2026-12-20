'use strict';

function parts(n,min=3){return n===0?[[]]:Array.from({length:Math.max(0,n-min+1)},(_,i)=>i+min).flatMap(k=>parts(n-k,k).map(r=>[k,...r]));}
function check(n){
const t=Math.ceil(Math.sqrt(n)), d=t*t-n, memo=new Map();
function cover(rem,j){
 rem=rem.filter(k=>k>0).sort((a,b)=>b-a);
 if(!rem.length)return true;
 if(rem.length>j||rem.reduce((a,b)=>a+b,0)>j*j)return false;
 const key=j+":"+rem.join(",");if(memo.has(key))return memo.get(key);
 let ok=false;
 for(let i=0;i<rem.length&&!ok;i++){if(i&&rem[i]===rem[i-1])continue;const row=rem.slice();row[i]-=2*j-1;ok=cover(row,j-1);}
 memo.set(key,ok);return ok;
}
let tot=0,burn=0,smin=n+1,w=[];
for(const p of parts(n)){
 tot++;
 let s=0;
 for(let i=0;i<p.length;i++) {const row=p.slice();row[i]-=2*t-1;if(cover(row,t-1))s+=p[i];}
 if(s){burn++;if(s<smin){smin=s;w=p;}}
}
return {n,t,d,tot,burn,smin,w,lower:n-smin+1,upper:Math.max(n-smin+1,Math.ceil(n/2))};
}

for(const [t,partitions,burnable] of [[6,4964,2014],[7,43104,12309]]){
 let tot=0,burn=0;
 for(let n=(t-1)**2+1;n<=t*t;n++){
  const r=check(n);tot+=r.tot;burn+=r.burn;
  if(r.lower!==n-2*t+2+(n<t*t?1:0)||r.lower!==r.upper)throw Error(JSON.stringify(r));
 }
 if(tot!==partitions||burn!==burnable)throw Error('coverage mismatch');
 console.log(JSON.stringify({t,tot,burn}));
}
