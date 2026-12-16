"use strict";
function replay(){
 const rows=[];
 for(const n of [25,26])for(let i=1;i<=n;i++){
  let count=0,maxK=-1,maxRaw=-Infinity,maxAfter=-Infinity,minJ=Infinity;
  for(let R=8;R<=n;R++)for(let h=Math.max(4,i+2);R+2*h+2*i<=n;h++){
   for(let t=0;t<=h-2-i;t++)for(let q=0;R+2*h+2*t+q+2*i<=n;q++){
    for(let e=0;R+2*h+2*t+q+e+2*i<=n;e++){
     const k=Math.min(t,Math.floor(e/2));
     const jLower=Math.max(0,t+2+i-q);
     const raw=2*i+k-(R-4);
     if(i>3)throw Error("unexpected pin count");
     if(i===3&&jLower<3)throw Error("three-pin double bound");
     const rebate=i===1?0:i-1;
     if(raw-rebate>0)throw Error("positive residual");
     count++;maxK=Math.max(maxK,k);maxRaw=Math.max(maxRaw,raw);
     maxAfter=Math.max(maxAfter,raw-rebate);minJ=Math.min(minJ,jLower);
    }
   }
  }
  if(count)rows.push([n,i,count,maxK,maxRaw,minJ,maxAfter].join(" "));
 }
 return ["n pins relaxed-populations max-k max-raw min-double-bound max-after-rebate",...rows].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
