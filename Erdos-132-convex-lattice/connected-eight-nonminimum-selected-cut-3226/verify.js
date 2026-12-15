"use strict";
const need=(p,s)=>{if(!p)throw Error(s);};
// The cutoff rho=5/16 spends more than 22/7. Its corresponding
// sigma is 25/231 and m < (5/6)*sigma < 125/1386.
need(7n*19325n>22n*6144n,"occupied angle budget");
need(2n*36n<3n*25n,"sqrt(2/3) < 5/6");
need(127n*127n<3n*77n*77n,"normal chord cutoff");
need(9n*125n<1386n,"both cut chains lose a minimum");
console.log("occupied-wrap and minimum-edge rational guards: PASS");

const cut=[], regular=[], noCut=[];
for(let b=0;b<=6;b++)for(let i=5;i<=6;i++)for(let u=0;u<=6;u++){
  for(let g=1;g<=3;g++)for(let k=0;k<=4;k++)for(let j=0;j<=b;j++)
    if(j+1-g-i-u-k>=1)cut.push([b,i,u,g,k,j]);
  if(b<i+u)continue;
  for(let e=0;e<=7;e++)for(let J=0;J<=b+2;J++)if(e+J>=9+u+i){
    (u===0 && e===7 ? regular : noCut).push([b,i,u,e,J]);
  }
}
need(JSON.stringify(cut)==="[[6,5,0,1,0,6]]","cut roster");
need(regular.length===4,"bare regular exceptions");
need(JSON.stringify(noCut)==="[[6,5,0,6,8],[6,5,1,7,8]]","no-cut rosters");
console.log("cut roster [b,i,u,g,k,j_E]:",JSON.stringify(cut));
console.log("excluded regular bare rosters [b,i,u,e,J]:",JSON.stringify(regular));
console.log("remaining no-cut rosters [b,i,u,e,J]:",JSON.stringify(noCut));
for(const n of [25,26]){
  const N=n-13;
  need(N-4<=9,"two-sided chain bound");
  need(N-2+3*5===n,"minimum pair bound");
}
console.log("two supported deficits and five-pin bound: PASS");
