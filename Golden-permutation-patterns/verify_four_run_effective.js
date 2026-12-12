"use strict";
// Integer certificate for constants in four-run-effective.md. The transfer
// and language inequalities themselves are proved in that note.
const ok=(b,s)=>{if(!b)throw Error(s);};
function cubic(a,b){return a**3n-a*a*b-a*b*b-b**3n;}
ok(cubic(183n,100n)<0n&&cubic(2n,1n)>0n,"tribonacci root");
ok(183n**3n>6n*100n**3n,"rho<1/6");
ok(81n**2n*183n**3n>200n**2n*100n**3n,"s<81/200");
ok(2n*81n*200n+81n**2n<39n*1000n,"geometric-mean contraction");
ok(3n*8n**4n*40n<500000n,"offending-segment constant");
ok(2n*162n*2n*8n**2n*64n*2n*500000n<2700000000000n,
   "truncated coefficient constant");
ok(2700000000000n*10n**6n*39n**2000n<40n**2000n,"tail less than 1e-6");
ok(32n*16n<172n*3n,"eight-theta transfer deviations");
ok(162n*(2n*64n*16n*(8n*2000n+172n)+64n*64n*20n)<6000000000n,
   "finite approximation error");
ok(3n*6n*72n*8n**3n*2n<10n**8n,"intersection bound");
ok(2n*72n*2n*512n<10n**6n,"same orientation bound");
ok(4n*400n**2n*72n*2n*512n<5n*10n**10n,"overlap bound");
ok(16n*8n**3n*2n*512n<10n**8n,"noncanonical bound");
ok(8n*16n**4n*8n**4n*2n<10n**10n,"two-run bound");
ok(6n*10n**9n+2n*10n**8n+10n**6n+5n*10n**10n+10n**10n<2n*10n**11n,
   "combined constant");
const lo=183928675521416n,hi=lo+1n,den=100000000000000n;
ok(cubic(lo,den)<0n&&cubic(hi,den)>0n,"isolating interval");
for(const [a,b,c] of [[-1n,-3n,2n],[-1n,1n,0n],[1n,1n,0n],[2n,1n,-1n]]){
 const low=a*den**2n+b*(b<0?hi:lo)*den+c*(c<0?hi:lo)**2n;
 ok(5n*low>den**2n,"gap greater than one fifth");
}
const m=10n**14n;
ok((10n**6n-45n*4n)*m>4n*10n**11n*45n*10n**6n,"effective phase cutoff");
ok(19n**4n <19n**3n*10n+19n**2n*100n+19n*1000n+10000n,
   "alpha_4>1.9");
ok(17n**4n>8n*10n**4n,"2^(3/4)<1.7");
ok(19n**192n*10n**8n>12n*201n*17n**200n&&19n*201n>17n*202n,
   "noncycling tail from 200");
console.log("Certified phase cutoff:", (4n*m).toString(), "letters.");
