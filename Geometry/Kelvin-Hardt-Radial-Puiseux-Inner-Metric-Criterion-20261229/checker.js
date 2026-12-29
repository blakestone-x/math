// Exact diagnostic for Puiseux turning-integral exponent bookkeeping.
'use strict';
let terms=0,res=0;
for(let q=1;q<=20;q++)for(let m=0;m<=120;m++)for(let k=0;k<=80;k++){
  // All exponents are in units 1/q.
  const den1=(2*k+1)*q-m,den2=(2*k-1)*q-m;
  const odd=m%q===0 && m/q>=1 && (m/q)%2===1;
  if(!den1||!den2){
    if(!odd)throw Error('unexpected resonance');
    res++;
  }else if(!odd){
    if(m+den1!==(2*k+1)*q || m+q+den2!==2*k*q)
      throw Error('wrong lower-endpoint exponent');
    terms++;
  }
}
if(terms!==178443||res!==434)throw Error('unexpected totals');
console.log({nonresonant_exponent_pairs:terms,resonant_index_triples:res});
