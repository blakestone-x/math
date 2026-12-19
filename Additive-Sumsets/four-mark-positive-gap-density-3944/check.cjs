'use strict';
// Numerical guard only; the integral evaluations are proved analytically.
const n=100000;let S=0;
for(let i=0;i<n;i++){const p=(i+.5)/n,m=Math.min(p,1-p);S+=(2*p*Math.sqrt(m)-(2/3)*m**1.5)/(p**1.5*Math.sqrt(1-p))/n;}
const v=12*S/Math.PI,x=(112-64*Math.sqrt(2))/Math.PI;
console.log({quadrature:v,exact:x});if(Math.abs(v-x)>1e-8)throw Error('lower edge discrepancy');
