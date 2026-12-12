'use strict';
let tip=0,alt=0,poly=0;
function row(N){let v=[1n];for(let k=1;k<=N;k++)v.push(v[k-1]*BigInt(N-k+1)/BigInt(k));return v}
for(const a of [3,5,7,9,11,13,15,17]){for(const p of [19,23,29,31]){if(p<=a)continue;let N=a*p-1,V=row(N),M=V[N/2];for(let j=1;j<=(a-1)/2;j++){
 let C=V[j*p-1],U=BigInt(a*p),A=BigInt(a)**BigInt(a),D=BigInt(j)**BigInt(j)*BigInt(a-j)**BigInt(a-j),h=BigInt(a),L=(2n**h*D)**U*C**h,K=A**U*M**h;
 if(L>K||L*BigInt(a-j)**h<K*BigInt(j)**h)throw Error('tilted-tip interval');tip++}
 for(let m=2;m<=6;m++){let s=V.reduce((t,x,k)=>t+(k%2?-1n:1n)*x**BigInt(m),0n);if((N/2%2?-s:s)<=0n)throw Error('Fourier positivity');alt++}
 }}for(let a=9n;a<=10001n;a+=2n){let x=a+2n;if(16n+(a*a+6n)*x>=2n*x*x*x)throw Error('width floor');poly++}
console.log('exact algebraic entropy-tip intervals:',tip);console.log('positive centered alternating power sums:',alt);console.log('polynomial endpoint regressions:',poly);
