// Exact finite check of all exceptional-prime tables in theorem.md.
const data = [
  [2n, [3n, 5n], []],
  [3n, [2n, 2n, 2n, 7n, 13n], [[7n,9n], [13n,9n]]],
  [5n, [2n,2n,2n,3n,11n,71n,521n], [[3n,9n],[11n,25n],[71n,317n],[521n,25n]]],
  [7n, [2n,2n,2n,2n,3n,29n,113n,911n,4733n], [[3n,5n],[29n,145n],[113n,313n],[911n,7n],[4733n,29749n]]]
];
function isPrime(x) {for(let d=2n;d*d<=x;d++) if(x%d===0n)return false;return x>1n;}
function powmod(a,n,m){let z=1n;while(n){if(n&1n)z=z*a%m;a=a*a%m;n>>=1n;}return z;}
for(const [t, factors, pairs] of data){
  if(factors.some(p=>!isPrime(p))||factors.reduce((x,y)=>x*y,1n)!==t**(2n*t)-1n) throw Error("factorization "+t);
  for(const [q,v] of pairs)if(v===1n||powmod(t,2n*t*q,t*q+1n)!==v)throw Error("mismatch "+t+","+q);
}
if(powmod(2n,28n,7n)!==2n||powmod(3n,6n,7n)!==1n||[1n,2n,3n].some(k=>powmod(3n,k,7n)===1n)) throw Error("boundary residue");
console.log("PASS: all exceptional-prime tables.");
