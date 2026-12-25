// Exact powered-type collision coefficient and fixed-subset positivity checks.
const gcd=(a,b)=>b?gcd(b,a%b):a;
const fact=n=>{let r=1n;for(let j=2;j<=n;j++)r*=BigInt(j);return r};
function* parts(n,max=n){if(n===0){yield [];return}for(let i=Math.min(n,max);i>=1;i--)for(const p of parts(n-i,i))yield [i,...p]}
function z(p){let m={};for(let u of p)m[u]=(m[u]||0)+1;let out=1n;for(let [j,c] of Object.entries(m))out*=BigInt(j)**BigInt(c)*fact(c);return out}
function powtype(p,m){return p.flatMap(u=>Array(gcd(u,m)).fill(u/gcd(u,m))).sort((a,b)=>b-a)}
const key=p=>p.join(",");
function atomGF(n,ms){ // rational arithmetic via denominator n! per original type
 let N=fact(n),scale=N**BigInt(ms.length);
 // For each output length, coefficient scaled by (s!)^p, the count of all p permutations on s symbols.
 let p=ms.length,all=Array(n+1).fill(0n);all[0]=1n;
 for(let l=1;l<=n;l++){
  let a=Array(n+1).fill(0n);a[0]=1n;
  for(let c=1;l*c<=n;c++){
   let s=l*c,D=ms.map(m=>Array.from({length:m},(_,i)=>i+1).filter(d=>m%d===0&&gcd(l,m/d)===1));
   a[s]=D.reduce((prod,ds)=>prod*[...parts(c)].filter(mu=>mu.every(d=>ds.includes(d))).reduce((x,mu)=>x+fact(s)/z(mu.map(d=>d*l)),0n),1n)
  }
  let b=Array(n+1).fill(0n);
  for(let s=0;s<=n;s++)for(let t=0;s+t<=n;t++){let bc=fact(s+t)/(fact(s)*fact(t));b[s+t]+=all[s]*a[t]*bc**BigInt(p)}
  all=b
 }
 return all[n]
}
function direct(n,ms){
 let counts=ms.map(m=>{let f=new Map;for(let p of parts(n)){let k=key(powtype(p,m));f.set(k,(f.get(k)||0n)+fact(n)/z(p))}return f});
 let sum=0n;for(let [k,c] of counts[0])sum+=counts.slice(1).reduce((a,f)=>a*(f.get(k)||0n),c);return sum
}
function semigroup(J,k){let a=[true];for(let s=1;s<=k;s++)a[s]=J.some(d=>d<=s&&a[s-d]);return a[k]}
function positive(la,nu,k){
 let b=[0n],v=[0n],a=Array(k+1).fill(false);a[0]=true;
 for(let j=1;j<=k;j++){
  let x=powtype(la,j),y=powtype(nu,j);b[j]=key(x)===key(y)?z(x):0n;
  let T=b[j];for(let d=1;d<j;d++)if(j%d===0)T-=v[d]*BigInt(d);
  if(T<0n||T%BigInt(j)!==0n)throw Error("invalid least count");
  v[j]=T/BigInt(j);
  let old=a.slice();for(let r=1;r<=k/j&&BigInt(r)<=v[j];r++)for(let s=r*j;s<=k;s++)if(old[s-r*j])a[s]=true
 }
 return a[k]
}
let gfChecks=0;
for(let n=0;n<=10;n++)for(let ms of [[1,1],[2,2],[1,2],[2,3],[4,4],[3,4,6],[2,2,2]]){
 if(atomGF(n,ms)!==direct(n,ms))throw Error("GF mismatch "+n+" "+ms);gfChecks++
}
let semigroupChecks=0;
for(let t=0;t<=7;t++)for(let a of parts(t))for(let b of parts(t))for(let L of [32,33,64,65,100,101])for(let k=1;k<=8;k++){
 let J=Array.from({length:k},(_,i)=>i+1).filter(j=>key(powtype(a,j))===key(powtype(b,j)));
 if(semigroup(J,k)!==positive([L,...a],[L,...b],k))throw Error("semigroup mismatch "+t+" "+a+" "+b+" "+L+" "+k);
 semigroupChecks++
}
console.log(JSON.stringify({gfChecks,semigroupChecks,status:"PASS"}));
