"use strict";
const max=160,phi=[null],rema=[null];
function divExact(a,b){a=a.slice();let d=a.length-b.length;let q=Array(d+1).fill(0n);for(let i=d;i>=0;i--){q[i]=a[i+b.length-1];for(let j=0;j<b.length;j++)a[i+j]-=q[i]*b[j];}if(a.some(Boolean))throw Error("division");return q;}
for(let n=1;n<=max;n++){let P=Array(n+1).fill(0n);P[0]=-1n;P[n]=1n;for(let d=1;d<n;d++)if(n%d===0)P=divExact(P,phi[d]);phi[n]=P;let R=[1n,...Array(P.length-2).fill(0n)],rows=[];for(let j=0;j<n;j++){rows.push(R);let S=[0n,...R],last=S.pop();for(let i=0;i<S.length;i++)S[i]-=last*P[i];R=S;}rema[n]=rows;}
const gcd=(x,y)=>{while(y)[x,y]=[y,x%y];return Math.abs(x)};
let cases=0,rootOrderTests=0,derivativeTests=0,minusMax=0,plusMax=0,totalMax=0,witnesses=[];
function test(d,j,k,e,a,b){if(gcd(gcd(d,j),k)!==1||gcd(a,b)<2||Math.abs(a)===Math.abs(b))return;cases++;let ex=[0,j,k,d-k,d-j,d],coef=[e,e*a,e*b,b,a,1].map(BigInt),minus=0,plus=0;
for(let r=1;r<=2*d;r++)if(2*d%r===0){rootOrderTests++;let rows=rema[r],powers=coef.slice(),m=0;for(;m<6;m++){derivativeTests++;let z=Array(rows[0].length).fill(0n);for(let i=0;i<6;i++){let v=rows[ex[i]%r];for(let q=0;q<z.length;q++)z[q]+=powers[i]*v[q];powers[i]*=BigInt(ex[i]);}if(z.some(Boolean))break;}
if(m===6)throw Error("sixfold");if(!m)continue;let sign=d%r===0?1:-1;if(sign===-e){minus+=m*rows[0].length;if(![1,2,12].includes(r)||r===12&&m!==1)throw Error("minus order");}
else if(a%2===0&&b%2===0){plus+=m*rows[0].length;if(![3,6,12].includes(r)||r===12&&m!==1||m>2)throw Error("plus order");}}
if(minus>10||plus>8||minus+plus>18)throw Error(JSON.stringify({d,j,k,e,a,b,minus,plus}));if(minus>minusMax||plus>plusMax||minus+plus>totalMax){witnesses.push({d,j,k,e,a,b,minus,plus});minusMax=Math.max(minusMax,minus);plusMax=Math.max(plusMax,plus);totalMax=Math.max(totalMax,minus+plus);}}
const pairs=[[2,4],[2,-4],[-2,4],[-2,-4],[3,6],[3,-6],[4,6],[4,-6],[6,4],[6,-4],[4,8],[4,-8],[5,10],[5,-10]];
for(let d=5;d<=20;d++)for(let j=1;2*j<d;j++)for(let k=j+1;2*k<d;k++)for(let e of [-1,1])for(let [a,b] of pairs)test(d,j,k,e,a,b);
let seed=31337;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return(seed>>>8)%n};for(let z=0;z<15000;z++){let d=5+rnd(76),j=1+rnd(Math.floor((d-1)/2)-1),k=j+1+rnd(Math.floor((d-1)/2)-j),p=2+rnd(12),a=p*(1+rnd(6))*(rnd(2)?1:-1),b=p*(1+rnd(12))*(rnd(2)?1:-1);test(d,j,k,rnd(2)?1:-1,a,b);}
console.log(JSON.stringify({cases,rootOrderTests,derivativeTests,minusMax,plusMax,totalMax,witnesses}));
