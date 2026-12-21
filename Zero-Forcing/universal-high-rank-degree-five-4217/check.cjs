'use strict';
const A=b=>{if(!b)throw Error("assert")}, Q=10n**22n;
function log(a,b){
 A(a>=b&&b>0);let c=a-b,d=a+b, num=c,den=d,l=0n,N=180n;
 for(let i=0n;i<N;i++){l+=2n*Q*num/((2n*i+1n)*den);num*=c*c;den*=d*d;}
 let tp=2n*Q*num*d*d,td=(2n*N+1n)*den*(d*d-c*c);
 return [l,l+N+(tp+td-1n)/td];
}
const pars=[
 [923n,1000n,161n,1000n,14470n,21030n,9770n,24620n,105760n],
 [95n,100n,161n,1000n,14835n,21078n,9990n,24700n,105848n],
 [959n,1000n,1608n,10000n,14951n,21116n,10075n,24727n,105875n],
 [37n,40n,160n,1000n,14460n,21100n,9790n,24600n,105700n]
];
for(const [q,m,x,h,a,ap,b,bp,c] of pars){
 let M=468n*h-1000n*x, E=1460n*h+2n*M;
 let p=2n*q*E, d=m*M;
 A((p+2n*d)*1000n>a*d);A(M*q*d*1000000n>ap*(p+d)*1000n*h*m);
 let E2=2292n*h-2000n*x,p2=2n*q*E2,d2=m*468n*h;
 A((p2+2n*d2)*1000n>b*d2);A(468n*q*d2*1000000n>bp*(p2+d2)*2000n*m);
 A(ap*log(a,1000n)[0]>1000000n*log(c,100000n)[1]);
 A(bp*log(b,1000n)[0]>1000000n*log(c,100000n)[1]);
}
A(13n**26n*2n**24n*100000n**50n<25n**25n*105871n**50n);
A(519n**519n*19n**19n*1000n**1000n<38n**38n*500n**500n*1057n**1000n);
A(log(105871n,105760n)[1]*198n<log(1975n,1560n)[0]);
A(log(105871n,105848n)[1]*1918n<log(1225n,780n)[0]);
let fin=0;
for(let n=1;n<=960;n++)for(let k=Math.ceil(480*n/1000);2*k<=n;k++){
 if(n<25){A(2*k===n);continue;}
 let q=n<100?923:n<960?950:959;A(1000*k>=q*Math.ceil(n/2));
 if(481*n<=1000*k){if(n<27)A(2*k===n);else A(40*k>=37*Math.ceil(n/2));}
 else {if(n<100)A(100*(k-1)>=44*n);else A(100*(k-1)>=47*n);}
 fin++;
}
console.log({finiteRanks:fin,logGuards:12,parameterProfiles:4});
