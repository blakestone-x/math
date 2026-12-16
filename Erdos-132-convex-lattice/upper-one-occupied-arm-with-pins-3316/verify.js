"use strict";
function replay(){
 const rows=[];
 for(const n of [25,26])for(const i of [1,2,3]){
  let count=0,residual=0,maxK=-1,minJ=Infinity;
  for(let R=8;R<=n;R++)for(let h=Math.max(4,i+3);h<=n;h++)for(let B=i+2;B<h;B++)
  for(let f=0;f<=B-i-2;f++)for(let q=1;q+f<=h;q++)for(let e=0;e<=n;e++){
   const t=h-B-1, j=h-q-f;
   const low=R+2*(h-1)+t+2*q+j+e+i;if(low>n)continue;
   const k=Math.min(e,t+1,Math.floor((e+1)/2));
   ++count;maxK=Math.max(maxK,k);minJ=Math.min(minJ,j);
   if(i===3||k>1)throw Error("larger pin or column count");
   const saving=i===1?1:2;
   if(i===2&&j<2)throw Error("supported population");
   for(let z of [0,1]){
    const raw=k+2*i+1+z-(R-4)-saving;if(raw<=0)continue;
    if(i!==2||h!==5||B!==4||f!==0||R!==8||k!==1||z!==1||raw!==1)throw Error("unexpected residual");
    ++residual; // The actual exceptional word forces the isolated support; proof in theorem.md.
   }
  }
  rows.push([n,i,count,maxK,Number.isFinite(minJ)?minJ:"-",residual].join(" "));
 }
 return ["n pins population-rows max-k min-j exceptional-residual-budgets",...rows].join("\n")+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
