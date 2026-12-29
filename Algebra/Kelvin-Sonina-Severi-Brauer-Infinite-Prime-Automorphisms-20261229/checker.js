function prime(p){if(p<2)return false;for(let i=2;i*i<=p;i++)if(p%i==0)return false;return true}
function pow(a,e,p){let r=1n;a=BigInt(a);e=BigInt(e);p=BigInt(p);for(;e;e>>=1n,a=a*a%p)if(e&1n)r=r*a%p;return r}
let out={};for(const p of [3,5,7,11,13]){let rows=[];for(let r=p+1;r<100000&&rows.length<10;r++){if((r-1)%p||(r-1)%(p*p)==0||!prime(r)||[2,3,p].includes(r))continue;let S=[...new Set([2,3,p])];if(S.every(q=>pow(q,(r-1)/p,r)!=1n))rows.push([r,S.map(q=>Number(pow(q,(r-1)/p,r)))])}out[p]=rows}
console.log(JSON.stringify(out));