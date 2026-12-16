"use strict";
function replay(){
 const rows=[];
 for(const n of [25,26])for(const w of [0,1])for(let i=0;i<=3;i++){
  if(w===0&&i===0)continue;
  let count=0,maxK=-1,maxAfter=-Infinity;
  for(let R=8;R<=n;R++)for(let h=4;h<=n;h++)for(let B=i+w+2;B<h;B++){
   const T=h-B-1;
   for(let q=w;q<=h;q++)for(let f=0;f<=Math.min(h-q,B-i-w-2);f++){
    const j=h-q-f,a0=R+2*(h-1)+T;
    for(let x=0;x<=n-a0-2*q-j-i&&(q>0||x===0);x++)
    for(let y=0;y<=n-a0-2*q-j-i-x;y++){
     const e=n-a0-2*q-x-j-i-y,k=Math.min(e,1+T+w);
     if(i>2||w===1&&i>1||T>1)throw Error("population");
     const L=i+ +(e+j>0)-i*(i-1)/2;
     const cap=k+1+w+2*i-(R-4)-L;
     if(cap>0)throw Error(JSON.stringify({n,R,h,B,T,w,i,q,f,x,y,e,k,L,cap}));
     count++;maxK=Math.max(maxK,k);maxAfter=Math.max(maxAfter,cap);
    }
   }
  }
  if(count)rows.push([n,w,i,count,maxK,maxAfter].join(" "));
 }
 return ["n missing-arms pins relaxed-populations max-k max-final-excess",...rows].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
