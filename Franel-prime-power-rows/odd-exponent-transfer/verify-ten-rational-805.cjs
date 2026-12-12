// Multiplier-ten certificate. Node.js, no packages or network.
'use strict';
const ok=(x,msg)=>{if(!x)throw Error(msg)};
const pow=(n,e)=>n**BigInt(e);
function C(n,k){if(k<0||k>n)return 0n;k=Math.min(k,n-k);let z=1n;for(let i=1;i<=k;i++)z=z*BigInt(n-i+1)/BigInt(i);return z}
const H=[1n,9n,36n,84n,126n], Q=512n;
const B=(j)=>C(109,11*j-1), D=2n**109n;
let sum=0n;
for(let j=1;j<=4;j++){
 const i=BigInt(j);
 ok(B(j)*Q<(H[j-1]-sum)*D,'depth-one signed dominance');
 ok(B(j)*Q*(10n-i)<H[j-1]*D*(10n-2n*i),'depth-one unsigned mass');
 sum+=H[j-1];
}
const diff=H[4]**2n-H.slice(0,4).reduce((x,h)=>x+h*h,0n);
ok(2n*diff*pow(4n,109)>Q*Q*C(218,109),'m = 2 Vandermonde');
ok(2n*diff*H[4]*100n>Q**3n,'m = 3 geometric base');ok(10n*H[4]>Q,'m >= 3 geometric ratio');
ok(10n**10n*100n<82n*2n**10n*4n**4n*6n**6n,'r4 < .82');
ok(11n**4n*2n**11n < 5n**11n,'U^2 exp(-U/2)<1 at 11 via e>5/2');
ok(12n**4n*2n<11n**4n*5n,'U step');
// U < 11 for odd a >= 3: only (p,U)=(5,5),(7,7).
for(const [p,a] of [[5,3],[7,3],[7,5]]){const j=(a-1)/2,n=BigInt(a)**BigInt(a),d=2n**BigInt(a)*BigInt(j)**BigInt(j)*BigInt(a-j)**BigInt(a-j);ok(BigInt(p*p)*n**BigInt(p*p-p)<d**BigInt(p*p-p),'small odd unsigned width')}
ok(121n*82n**110n<100n**110n,'unsigned tail');
ok(122n*82n < 121n*100n,'P step');
ok(12n*82n**10n<11n*100n**10n,'U step');
ok(81n*2n**11n<3n**11n,'outer geometric');ok(2n*81n*3n<7n*80n,'signed correction');
ok(7n*512n*7n*512n<4n*36n*100000n,'large P');
const sgn=Array.from({length:16},(_,i)=>Array.from({length:5},(_,j)=>j===4?1:(i>>j&1)?-1:1));
const vals=sgn.map(e=>e.reduce((v,t,i)=>v+BigInt(t)*H[i],0n));
const min=vals.reduce((a,b)=>{b=b<0n?-b:b;return b<a?b:a},1000n);
ok(min===2n,'parent signed minimum');
const prime=n=>{if(n<2)return false;for(let i=2;i*i<=n;i++)if(n%i===0)return false;return true};
const primes=Array.from({length:10000},(_,i)=>i).filter(p=>p>10&&prime(p));
const mod=(n,l)=>(n%l+l)%l;
function mpow(b,e,l){let z=1;for(;e;e=Math.floor(e/2),b=b*b%l)if(e%2)z=z*b%l;return z}
function engine(l,kind){
 let grid,f=[1];if(kind===1){grid=[[1]];for(let i=1;i<l;i++)grid[i]=Array.from({length:i+1},(_,j)=>((grid[i-1][j-1]||0)+(grid[i-1][j]||0))%l)}
 else for(let i=1;i<l;i++)f[i]=f[i-1]*i%l;
 function luc(n,k){let v=1;while(n||k){const a=n%l,b=k%l;if(b>a)return 0;v=v*(kind===1?grid[a][b]:f[a]*mpow(f[b]*f[a-b]%l,l-2,l)%l)%l;n=Math.floor(n/l);k=Math.floor(k/l)}return v}
 return (p,idx)=>{const n=10*p-1,sign=sgn[idx],h=Number(vals[idx]);
 if(kind===1){let z=0,prev=0;for(let j=1;j<=5;j++){const next=luc(n-1,j*p-1);z+=sign[j-1]*(prev+next);prev=next}return mod(z-h*mpow(2,n-9,l),l)}
 // Independent endpoint grouping from the alternating-prefix identity. Normalize child and parent separately.
 let z=sign[4]*luc(n-1,5*p-1);for(let j=1;j<5;j++)z+=(sign[j-1]+sign[j])*luc(n-1,j*p-1);
 return mod(z*mpow(mpow(2,n,l),l-2,l)-h*mpow(mpow(2,9,l),l-2,l),l);
 }}
let rows=primes.flatMap(p=>sgn.map((_,i)=>[p,i]));
console.log('depth-one tested primes:',primes.length,'real profiles:',rows.length,'minimum absolute parent numerator:',String(min));
for(const l of [101,103,107,109,113,127,131,137,139,149,151,157,163,167,173,179,181,191,193,197,199,211,223,227,229,233,239,241,251,257,263,269,271,277,281,283]){
 const a=engine(l,1),b=engine(l,2);
 rows=rows.filter(([p,i])=>{const x=a(p,i),y=b(p,i);ok(mod(y*mpow(2,10*p-1,l),l)===x,'engine mismatch');return !x});
 console.log('mod',l,'survivors',rows.length);if(!rows.length)break;
}ok(!rows.length,'unchecked survivors');

// Irreducible cyclotomic divisibility vs the five-point residue test, small-prime independent regression.
function rem(f,g){const r=f.slice();for(let i=r.length-1;i>=g.length-1;i--)if(r[i]){const c=r[i];for(let j=0;j<g.length;j++)r[i-g.length+1+j]-=c*g[j]}return r.slice(0,g.length-1)}
function quot(f,g){const q=Array(f.length-g.length+1).fill(0),r=f.slice();for(let i=f.length-1;i>=g.length-1;i--){const c=r[i];q[i-g.length+1]=c;for(let j=0;j<g.length;j++)r[i-g.length+1+j]-=c*g[j]}ok(r.every(x=>!x),'cyclotomic division');return q}
let phis=[null],t0=[0,0,0];
for(let n=1;n<=100;n++){let f=Array(n+1).fill(0);f[0]=-1;f[n]=1;for(let j=1;j<n;j++)if(n%j===0)f=quot(f,phis[j]);phis.push(f)}
for(const p of primes.filter(p=>p<=101)){const n=p-1;let g=1,logs;do{g++;logs=new Map;for(let i=0,v=1;i<n&&!logs.has(v);i++,v=v*g%p)logs.set(v,i)}while(logs.size<n);
 for(let e=0;e<n;e+=2){const u=H.map(v=>mpow(Number(v)%p,e,p)),f=Array(n).fill(0);for(const v of u)f[logs.get(v)]++;const actual=rem(f,phis[n]).every(x=>x===0);
 const pent=new Set(u).size===5 && u.every(x=>mpow(x,5,p)===1);
 let mix=false;for(let i=0;i<5;i++)for(let j=i+1;j<5;j++)if((u[i]+u[j])%p===0){const [x,y,z]=u.filter((_,k)=>k!==i&&k!==j);if((x*x+x*y+y*y)%p===0&&(x+y+z)%p===0)mix=true}
 ok((pent||mix)===actual,'zero test');t0[0]++;if(pent)t0[1]++;if(mix)t0[2]++;
 }}
console.log('zero-test branches, pentagons, pair + triple:',...t0);
console.log('Exact inequalities and finite exclusions passed.');
