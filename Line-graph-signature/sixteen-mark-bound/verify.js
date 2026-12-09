function solve(k,R,d,t){
 const q=d-t,O=4*k-2-2*R, max=3*t, INF=1e6;
 if(R+d-2*t<=10)return [k,R,d,t,"AMT"];
 const cmax=t<=1?1:Math.floor(max/2);
 if(k+28>2.5*(R+d-2*t)+5*cmax)return [k,R,d,t,"raw"];
 const cache=new Map();
 function row(o,b,s,q){
  if(!o)return (!b&&!s&&!q)?0:INF;
  if(!b)return INF;
  const key=[o,b,s,q].join(",");
  if(cache.has(key))return cache.get(key);
  let best=INF;
  for(let B=2;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;if(tree&&t===2&&v<=2)continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[B]||6))continue;
   for(let r=0;r<=q;r++)for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(u<[0,10,12][r]||r&&tree||u+r>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-r;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const a=4*n-m-1;
    const score=Math.max(tree?n:0,Math.ceil((a+1)/4),r+Math.ceil(5*(a-3*r)/19),(!r&&n===9&&m===16)?6:0);
    best=Math.min(best,score+row(o-v,b-B,s-u,q-r));
   }
  }
  cache.set(key,best);return best;
 }
 if(t<=1){
  const h=(4*k-2-R-d)/2;
  const score=q+Math.ceil(5*(h+t+2*k-2-3*q)/19);
  return [k,R,d,t,score];
 }
 return [k,R,d,t,row(O-t,max,R-q,q)];
}
const cases=[];
for(let k=20;k<=32;k++)for(let R=0;R<=16;R++)for(let d=R%2;d<=Math.floor(R/3);d+=2)for(let t=0;t<=d;t++){
 const q=d-t;if(q>=3||q===2&&R<14||q===1&&R<11)continue;
 cases.push(solve(k,R,d,t));
}
const bad=cases.filter(([k,r,d,t,x])=>typeof x==="number"&&x<k-1);
if(bad.length)throw Error(JSON.stringify(bad));
const stats={checks:cases.length,AMT:cases.filter(a=>a[4]==="AMT").length,raw:cases.filter(a=>a[4]==="raw").length,ledger:cases.filter(a=>typeof a[4]==="number").length,minSlack:Math.min(...cases.filter(a=>typeof a[4]==="number").map(([k,r,d,t,n])=>n-k+1))};
if(JSON.stringify(stats)!=="{\"checks\":637,\"AMT\":299,\"raw\":270,\"ledger\":68,\"minSlack\":0}")throw Error("receipt mismatch");
console.log(JSON.stringify(stats));
