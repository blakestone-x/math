/* Exact replay: node check.js. All product/divisibility witnesses use BigInt. */
const assert=(x,m)=>{if(!x)throw Error(m)};
const gcd=(a,b)=>b?gcd(b,a%b):a;
const factors=n=>{let z=[];for(let p=2;p*p<=n;++p){if(n%p)continue;let a=0;while(n%p===0)n/=p,++a;z.push([p,a]);}if(n>1)z.push([n,1]);return z};
const divisors=n=>factors(n).reduce((D,[p,a])=>D.flatMap(d=>Array.from({length:a+1},(_,j)=>d*p**j)),[1]);
function pow(a,b,m){let x=BigInt(a),y=1n;for(;b;b=Math.floor(b/2),x=x*x%m)if(b%2)y=y*x%m;return y;}
let tested=0, cases=0, multiple=0;
for(let n=4;n<=20000;n+=2){
 const z=factors(n/2), interior=z.filter(([p])=>p!==2),v2=1+(z.find(([p])=>p===2)?.[1]||0);
 const P=z.length===1, S=interior.every(([p,e])=>e===1&&gcd(n,p-1)===2);
 if(!P&&!S)continue;
 ++tested;if(interior.length>=2)++multiple;
 const N=BigInt(n)**2n,A=n-1;
 for(const L of divisors(A)){
 if(L<=1||L*L>A||gcd(L,A/L)!==1)continue;
 for(const C of divisors(n/2)){
 const K=(n/2)/C;++cases;
 const one=pow(L,n,N/BigInt(C))===1n,two=pow(A/L,n,N/BigInt(K))===1n;
 assert(!(one&&two),JSON.stringify({n,L,C}));
 }}
}
// Independently check the defining homogenized congruence on reciprocal
// integer polys produced from symmetric pairs, with no evaluator assumptions.
let identities=0;
for(let n=4;n<=34;++n)for(let h=1;h<=12;++h)for(let seed=0;seed<7;++seed){
 const d=2*h, c=Array.from({length:d+1},(_,j)=>BigInt((seed+3*j*j+5*j)%17-8));
 for(let j=0;j<h;++j)c[d-j]=c[j];
 const A=BigInt(n%2?(n-1)/2:n-1),B=BigInt(n%2?(n+1)/2:n+1);
 const lhs=(n%2?4n**BigInt(h):1n)*c.reduce((x,v,j)=>x+v*A**BigInt(j)*B**BigInt(d-j),0n);
 const C=c.reduce((x,v,j)=>x+(j%2?-v:v),0n),N=BigInt(n)**2n;
 assert((lhs-(1n-N)**BigInt(h)*C)%(4n*N)===0n,`homogenized n=${n}, h=${h}, seed=${seed}`);
 ++identities;
}
console.log(JSON.stringify({tested,cases,multiple,identities}));
