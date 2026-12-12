'use strict';
const assert=require('node:assert/strict');
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
const rat=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}let g=gcd(a,b);return [a/g,b/g];};
const plus=([a,b],[c,d])=>rat(a*d+b*c,b*d);
const times=([a,b],[c,d])=>rat(a*c,b*d);
const power=([a,b],k)=>rat(a**BigInt(k),b**BigInt(k));
const less=([a,b],[c,d])=>a*d<b*c;
const sub=(a,[b,c])=>plus(a,[-b,c]);
const div=(a,[b,c])=>times(a,[c,b]);
function bin(n,k){let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z;}
function cosTaylor(v,n){let s=rat(1),t=rat(1);for(let k=1;k<=n;k++){t=times(t,times(power(v,2),rat(-1,2*k*(2*k-1))));s=plus(s,t);}return s;}
const r9=j=>rat(9n**9n,512n*BigInt(j)**BigInt(j)*BigInt(9-j)**BigInt(9-j));
const piL=rat(333,106),piH=rat(355,113);
const lows=[[1,2,9978,10000,650],[2,2,833,1000,12],[3,4,978,1000,50],[4,14,99989,100000,16000]];
for(const [j,m,A,B,U] of lows){const q=rat(A,B),arg=times(piL,rat(1,2*m));
 assert(less(power(cosTaylor(arg,4),9),times(r9(j),power(q,9))));
 // Products left uncancelled to avoid expensive Euclidean reductions at large powers.
 assert(144n*BigInt(U)*BigInt(A)**BigInt(9*U-1)<BigInt(B)**BigInt(9*U-1));
 assert(less(times(rat(U+1,U),power(q,9)),rat(1)));
}
const highs=[[1,3,3,100,210,121,100,12],[2,3,1,100,629,1016,1000,60],[3,5,1,100,629,10047,10000,200],[4,15,1,250,1571,100047,100000,2100],[4,30,1,50,315,10042,10000,190]];
for(const [j,m,I,J,K,A,B,U] of highs){const eta=rat(I,J), q=rat(A,B);
 assert(less(times(rat(2),piH),times(eta,rat(K))));
 const arg=times(plus(times(piH,rat(1,m)),eta),rat(1,2));
 assert(less(times(r9(j),power(q,9)),power(cosTaylor(arg,3),9)));
 assert(BigInt(A)**BigInt(9*U-1)>BigInt(3*K)*BigInt(B)**BigInt(9*U-1));
}
const r=rat(946,1000);
for(let j=1;j<=4;j++)assert(less(r9(j),r));
const earlier=m=>div(power(rat(4,5),11*m),sub(rat(1),power(rat(4,5),11*m)));
assert(less(earlier(1),rat(1,10)));assert(less(times(rat(11),earlier(2)),rat(9,100)));
assert(less(times(rat(121),power(r,110)),rat(1)));
assert(less(times(rat(121),power(r,220)),rat(1,100)));
assert(less(rat(19,100),sub(rat(1,5),power(r,110))));
assert(less(rat(1,4),sub(sub(rat(9,25),power(r,220)),earlier(2))));
let previous=[],H=[1,8,28,56].map(x=>rat(x,256));
for(let j=1;j<=4;j++){
 let h=H[j-1],c=rat(bin(98,11*j-1),2n**98n);
 assert(less(div(c,sub(rat(1),rat(j,9-j))),h));
 const e=previous.reduce(plus,rat(0)),e2=previous.map(x=>power(x,2)).reduce(plus,rat(0));
 assert(less(plus(c,e),h));assert(less(plus(times(c,rat(1,2)),e2),power(h,2)));previous.push(h);
}
let minima=[];for(let m=2;m<=4;m++){
 let best=null;for(let k=0;k<16;k++){let x=2n;for(const [i,b] of [8,28,56,70].entries())x+=(i===3?1n:2n)*(k>>i&1?1n:-1n)*BigInt(b)**BigInt(m);
 if(x<0n)x=-x;if(best===null||x<best)best=x;}
 minima.push(best.toString());
 let norm=rat(best,256n**BigInt(m));
 if(m===2)assert(less(rat(1,18*60000-1),power(norm,2)));
 if(m===3)assert(less(rat(1,9*61),norm));
 if(m===4)assert(less(rat(1,BigInt(9*17)**3n),power(norm,2)));
}
assert.deepEqual(minima,['66','34646','3103502']);
assert(less(rat(bin(98,49),2n**98n),rat(1,10)));
assert(4n*(70n**5n-2n*[1n,8n,28n,56n].reduce((s,v)=>s+v**5n,0n))>70n**5n);
assert(less(rat(1,10000),times(rat(1,4),power(rat(70,256),5))));
assert(less(rat(1600n*300n**3n),power(rat(27,10),30)));
assert(less(rat(1600n*11n**3n),power(rat(27,10),33)));
for(const U of [11,13]) {
 const N=9*U-1, full=bin(2*N,N);
 let mid=0n;for(let j=4*U;j<5*U;j++)mid+=bin(N,j)**2n;
 assert(7n*(full-mid)<2n*full);
}
console.log("PASS: four low and five high Fourier ranges, all block-ordering bounds, depth-one minima "+minima+" and unsigned cutoffs");
