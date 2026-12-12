'use strict';
const ok=(x,m)=>{if(!x)throw Error(m)};
// pi > 314/100. Compare after clearing strictly positive denominators.
ok(307n*314n**2n*10n*303n>8n*10000n*(23n**2n*7n*303n+23n*16n*10n),'23 threshold');
ok(10001n*314n**2n*1000n>8n*10000n*(133n**2n*694n+40n*1000n),'133 prime threshold');
// exp(0.694)>2 proves log(2)<0.694; show using a finite positive Taylor sum.
function expgt(a,b,k,c){let fact=1n,z=0n;for(let i=1n;i<=k;i++)fact*=i;let f=1n;for(let i=0n;i<=k;i++){if(i)f*=i;z+=a**i*b**(k-i)*(fact/f)}return z>c*b**k*fact}
ok(expgt(694n,1000n,7n,2n),'log2');ok(expgt(6n,1n,12n,307n),'log307');ok(expgt(10n,1n,13n,10001n),'log10001');console.log('23-exponent floor, 133-exponent prime cutoff, and exponential bounding sums: passed');
