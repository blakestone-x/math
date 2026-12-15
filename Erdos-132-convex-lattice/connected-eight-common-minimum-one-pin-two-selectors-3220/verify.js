"use strict";
const check=(pred,error)=>{if(!pred)throw Error(error);};
// Scale ceilings D<1143/1000 and m<2/13.
const dm=1143n*13n+4000n, den=13000n;
check(dm*dm<3n*den*den,"D+2m floor");
check(4n*1143n<8n*1000n,"acute estimate denominator");
check(3n*231n*231n>400n*400n,"D floor if m>=1/8");
check(7n*19325n>22n*6144n,"occupied wrap budget");
console.log("scale, acute-contact and occupied-wrap rational comparisons: PASS");
let maxUnblocked=0;
for(let mask=0;mask<64;mask++)if(!(mask&(mask>>1))){
  let count=0;
  for(let b=0;b<6;b++)count+=(mask>>b)&1;
  maxUnblocked=Math.max(maxUnblocked,count);
}
check(maxUnblocked===3,"blocked pivots");
console.log("largest adjacent-free subset of six internal pivots:",maxUnblocked);
const cuts=[],uncut=[];
for(let i=1;i<=6;i++)for(let u=0;u<=6;u++){
  for(let g=1;g<=3;g++)for(let k=0;k<=3;k++)for(let j=0;j<=2;j++)
    if(j+1-g-i-u-k>=1)cuts.push([i,u,g,k,j]);
  if(i+u<=2)uncut.push([i,u]);
}
check(JSON.stringify(cuts)==="[[1,0,1,0,2]]","cut ledger");
check(JSON.stringify(uncut)==="[[1,0],[1,1],[2,0]]","no-cut ledger");
console.log("necessary two-selector cut roster [i,u,g,k,j_E]:",JSON.stringify(cuts));
console.log("necessary no-cut rosters before saturated i=2 exclusion [i,u]:",JSON.stringify(uncut));
for(const n of [25,26]){
  const N=n-9;
  check(N<2*9,"full minimum cycle under a cut");
  check((N-1)+3+7===n,"original pair bound");
}
console.log("supported-cycle and original minimum pair budgets: PASS");
