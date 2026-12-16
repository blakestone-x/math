"use strict";
function replay(){
 const rows=[],live=[];
 for(const n of [25,26])for(let b=1;b<=4;b++)for(let i=1;i<=4;i++){
  let count=0;
  for(let R=8;R<=n;R++)for(let h=b+i+3;h<=n;h++)for(let B=b+i+2;B<h;B++){
   const t=h-B-1;
   for(let f=0;f<=B-b-i-2;f++)for(let q=1;q+f<=h;q++)for(let x=0;x<=n;x++){
    const j=h-q-f,a=R+2*(h-1)+t,c=2*q+x;
    const up=n-a-c-j-i;
    for(let e=0;e<=up;e++){
     count++;
     if(i!==1||b>2)throw Error("unexpected mixed defect count");
     if(b===2&&(n!==26||R!==8||h!==6||B!==5||q!==1||c!==2||f!==0||e!==0||j!==5))throw Error("unexpected two-vacant-leg row");
     const saving=b===2?1:e+j===0?1:2;
     for(const chi of [0,1]){
      const max=e+b+2*i+chi-(R-4)-saving;
      if(max<=0)continue;
      if(n!==26||R!==8||h!==5||B!==4||q!==1||x!==0||f!==0||e!==3||b!==1||chi!==1||max!==1)throw Error("wrong possible residual");
      live.push([n,R,h,B,b,i,q,x,f,e,chi,max].join(" "));
     }
    }
   }
  }
  if(count)rows.push([n,b,i,count].join(" "));
 }
 if(live.length!==1)throw Error("wrong residual count");
 return ["n vacant-defects pins relaxed-populations",...rows,"n R h B b i q x f e exceptional max-before-narrow-flank",...live].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
