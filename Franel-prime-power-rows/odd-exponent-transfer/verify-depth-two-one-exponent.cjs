'use strict';
const ok=(b,s)=>{if(!b)throw Error(s)};
// Decimal constants are rational in these cross products. No floating functional comparison.
ok(11500n*16n>5010n*36n,'mt lower');ok(7n*100n<6n*150n,'midpoint error');ok(198n*125n>24000n,'Gaussian lower floor');ok(201n*1004n*109n*126n<290n*100n*100n*1000n,'Gaussian upper');ok(24n*(20000n+11800n+3481n)>41n*20000n,'exp(.59) lower');ok(100n*29n<79n*37n,'exp(.21) upper');
let block=0;for(let a=7;a<=27;a+=2)for(const T of [29,31,37]){let V=[1n],N=a*T-1;for(let s=1;s<=N;s++)V.push(V.at(-1)*BigInt(N-s+1)/BigInt(s));for(let j=1;j<a/2;j++)for(const m of [16n,19n]){let A=BigInt(j)**m,B=BigInt(a-j)**m;if(20n*A>=B)continue;const c=V[j*T-1]**m;let s=0n;for(let i=0;i<T;i++)s+=(i%2?-1n:1n)*V[(j-1)*T+i]**m;ok(20n*s>19n*c&&s<=c,'actual signed block');block++}}
console.log('strict rational comparison suite: passed');console.log('whole signed block bounds checked:',block);
