'use strict';
function prime(n){for(let i=2;i*i<=n;i++)if(n%i===0)return false;return n>=2}
let t=0,s=0,c=0;
for(const a of [3,5,7,9,11,13])for(const U of [17,19,23,29]){let n=a*U-1,B=[1n];for(let k=1;k<=n;k++)B.push(B.at(-1)*BigInt(n-k+1)/BigInt(k));
 for(const m of [2n,3n,4n]){let J=B.reduce((v,x,k)=>v+(k%2?-1n:1n)*x**m,0n);if(J<0n)J=-J;for(let j=1;j<=(a-1)/2;j++){let H=0n;for(let k=0;k<=n;k++){const i=Math.floor(k/U),r=Math.min(i,a-1-i),g=(r+(a-1)/2)%2?-1n:1n;const w=r<j?-g:g;H+=w*(k%U%2?-1n:1n)*B[k]**m}
  if(H<0n)H=-H;const C=B[j*U-1]**m;if(H>J+5n*C)throw Error('parent tip decomposition');t++}}
 for(const p of [31,37]){let P=p*U,D=1n;for(let l=(a-1)*P+1;l<a*P;l++)if(prime(l))D*=BigInt(l);if(2n*D**2n>35000n**2n*2n**BigInt(2*a*U)*BigInt(a*U))s++;if(3n*D**2n>35000n**2n*3n**BigInt(3*a*U)*BigInt(a*U))c++;}}
console.log('literal signed parent and tip bounds:',t);console.log('sample square product inequalities:',s);console.log('sample cube product inequalities:',c);
