'use strict';
const assert=(c,m)=>{if(!c)throw Error(m)};
const L=500, xi=4;
let threeHigh=0,threeLow=0,two=0,localCharges=0;
for(let v=0;v<=4*L/5;v++)for(let a=0;a<=L;a++){
  const E=a+3*v-3*L;
  if(v<=2*L-2*a-xi){assert(4*E< -xi,'three ray upper');threeHigh++;}
  const E2=Math.min(a+2*v-2*L,-a);
  assert(5*E2<=-L,'two ray exponent');two++;
  for(let h=0;h<=a;h++)if(v<=2*L-a-h-xi){
    assert(4*E< -xi ||4*(h+3*v-3*L)<=-3*xi,'three ray mixed');threeLow++;
  }
}
for(let n=2;n<=64;n++)for(let H2=1;H2<=n;H2++)for(let H1=1;H1<=H2;H1++)for(let U=1;U<=n;U++){
  const bn=BigInt(n),u=BigInt(U),h1=BigInt(H1),h2=BigInt(H2);
  // Rank-2 count times the geometric caps = n^2 H2 after cancelling denominators.
  assert(u*u*h1*h2*bn*bn*bn===bn*bn*h2*bn*u*u*h1,'rank2 cancellation');
  // Rank-1 count times cap bounds n D H1; compare n^2 D.
  assert(bn*h2*h1<=bn*bn*h2,'rank1 contraction');localCharges++;
}
console.log({threeHigh,threeLow,two,localCharges});
