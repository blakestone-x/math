'use strict';
let cuts=0,tests=0,products=0;
function prime(n){for(let i=2;i*i<=n;i++)if(n%i===0)return false;return n>=2}
for(const a of [3,5,7,9,11])for(const P of [13,17,19,23,25,27]){if(P<=a)continue;const N=a*P-1,B=[1n];for(let k=1;k<=N;k++)B.push(B[k-1]*BigInt(N-k+1)/BigInt(k));
 const ps=[];for(let l=(a-1)*P+1;l<a*P;l++)if(prime(l)){ps.push(l);const d=N-l;if(d%2!==1||d>=P)throw Error('endpoint');for(let k=0;k<=N;k++)if((B[k]%BigInt(l)!==0n)!==(k<=d||k>=l))throw Error('Lucas strip');cuts++}
 const D=ps.reduce((v,l)=>v*BigInt(l),1n);for(let m=2;m<=7;m++)for(const d of [2,3,4,5]){const H=Array(d).fill(0n);for(let k=0;k<=N;k++){const i=Math.floor(k/P),j=Math.min(i,a-1-i);H[j%d]+=(k%P%2?-1n:1n)*B[k]**BigInt(m)}
 if(H.some(v=>v%D!==0n))throw Error('divisibility in free root-of-unity coordinates');tests++;}if(D>2n**BigInt(2*(a-1)))products++;}
console.log('exact upper-prime Kummer strips:',cuts);console.log('coefficientwise cyclotomic divisibility tests:',tests);console.log('sample products above the square parent bound at width one:',products);
