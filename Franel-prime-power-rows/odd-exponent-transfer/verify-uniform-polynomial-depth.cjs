'use strict';
// Finite H^m comparison required when n<=13. No floating approximations.
for(let n=3n;n<=13n;n+=2n){const H=2n**(n+1n)*n**n, M=(11n*n-1n)/7n;
 const left=H**M,right=(n+2n)**(2n*n*n);
 if(left>=right)throw Error('height comparison: '+n);
 console.log('n='+n+', M='+M+', H^M bits='+left.toString(2).length+', RHS bits='+right.toString(2).length+', strict=true');}
