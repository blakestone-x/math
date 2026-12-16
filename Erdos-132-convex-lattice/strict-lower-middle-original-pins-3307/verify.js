"use strict";
function verify(){
 let limit=-100;
 for(const n of [25,26])for(let r=8;r<=n;r++)for(let h=4;h<=n;h++)
  for(let i=1;i<=n;i++)limit=Math.max(limit,n-2*r-2*h-2*i);
 if(limit!==0)throw Error("positive boundary");
 return "Original pinned strict-lower budget maximum at c=0: 0.\n";
}
if(typeof console!=="undefined")console.log(verify().trimEnd());
