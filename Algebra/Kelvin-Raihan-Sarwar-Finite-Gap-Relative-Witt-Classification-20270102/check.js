'use strict';
const assert=require('node:assert/strict');
const mod=(x,p)=>((x%p)+p)%p;
function inv(x,p){for(let a=1;a<p;a++)if(mod(a*x,p)===1)return a;throw Error('nonunit')}
function factorial(n){let v=1n;for(let j=2;j<=n;j++)v*=BigInt(j);return v}
function choose(n,j){return factorial(n)/(factorial(j)*factorial(n-j))}
function setup(p,a){
 const mons=[];for(let n=0;n<=p;n++)for(let i=0;i<=n;i++)mons.push([n-i,i]);
 const index=new Map(mons.map((v,i)=>[v.join(','),i])), size=mons.length;
 const zero=()=>Array(size).fill(0);
 const one=()=>{let v=zero();v[0]=1;return v};
 function term(x,y,c=1){let v=zero();v[index.get([x,y].join(','))]=mod(c,p);return v}
 function add(x,y){return x.map((v,i)=>mod(v+y[i],p))}
 function scale(x,c){return x.map(v=>mod(v*c,p))}
 function mul(x,y){let v=zero();for(let i=0;i<size;i++)if(x[i])for(let j=0;j<size;j++)if(y[j]){
   let [r,s]=mons[i], [t,u]=mons[j];if(r+s+t+u<=p){let z=index.get([r+t,s+u].join(','));v[z]=mod(v[z]+x[i]*y[j],p)}
 }return v}
 const xp=index.get(p+',0'), yp=index.get('0,'+p);
 function normalized(x){let v=x.slice(), top=mod(x[xp]+a*x[yp],p);for(let i=0;i<size;i++)if(mons[i][0]+mons[i][1]===p)v[i]=0;v[xp]=top;return v}
 let coeff=[1];for(let j=1;j<p;j++)coeff[j]=inv(Number(factorial(j)%BigInt(p)),p);
 let f=factorial(p-1);assert.equal((1n+f)%BigInt(p),0n);
 coeff[p]=mod(Number(((1n+f)/BigInt(p))%BigInt(p))*inv(Number(f%BigInt(p)),p),p);
 function AH(t){let u=one(),b=one();for(let j=1;j<=p;j++){b=mul(b,t);u=add(u,scale(b,coeff[j]))}return u}
 const x=term(1,0), y=term(0,1), xpterm=term(p,0), other=[add(y,scale(x,-a))];
 for(let n=2;n<p;n++)for(let i=0;i<=n;i++)other.push(term(n-i,i));
 function map(t){let u=mul(AH(scale(x,t[0])),AH(scale(xpterm,t[1])));for(let j=0;j<other.length;j++)u=mul(u,AH(scale(other[j],t[j+2])));return normalized(u)}
 function wittAdd(t,u){let v=t.map((x,i)=>mod(x+u[i],p)), carry=0;for(let i=1;i<p;i++)carry+=Number(choose(p,i)/BigInt(p))*t[0]**i*u[0]**(p-i);v[1]=mod(t[1]+u[1]-carry,p);return v}
 function power(u,n){let v=one();while(n){if(n&1)v=mul(v,u);n=Math.floor(n/2);if(n)u=mul(u,u)}return normalized(v)}
 return {dimension:other.length+2,map,wittAdd,mul,normalized,power,one,other};
}
let exhaustiveCases=0,cosets=0,generatorEdges=0,orderChecks=0,randomLaws=0;
for(let p of [2,3])for(let a=0;a<p;a++){
 let f=setup(p,a), dim=f.dimension, seen=new Set(), N=p**dim, gens=[];
 function decode(n){let u=[];for(let j=0;j<dim;j++){u.push(n%p);n=Math.floor(n/p)}return u}
 let e=Array(dim).fill(0);e[0]=1;gens.push(e);for(let j=2;j<dim;j++){let e=Array(dim).fill(0);e[j]=1;gens.push(e)}
 for(let n=0;n<N;n++){let t=decode(n), m=f.map(t);seen.add(m.join(','));
   for(let g of gens){assert.deepEqual(f.map(f.wittAdd(t,g)),f.normalized(f.mul(m,f.map(g))));generatorEdges++}
   let killed=f.power(m,p).join(',')===f.one().join(',');assert.equal(killed,t[0]===0);orderChecks++;
 }
 assert.equal(seen.size,N);cosets+=N;exhaustiveCases++;
}
let seed=0x118fd;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
for(let p of [5,7,11])for(let trial=0;trial<40;trial++){let f=setup(p,rnd(p)), t=Array.from({length:f.dimension},()=>rnd(p)),u=Array.from({length:f.dimension},()=>rnd(p));
 assert.deepEqual(f.map(f.wittAdd(t,u)),f.normalized(f.mul(f.map(t),f.map(u))));randomLaws++;
}
let semigroupCases=0, rankChecks=0;for(let p of [2,3,5,7])for(let a=2;a<=10;a++)for(let b=a+1;b<=13;b++){
 function gcd(x,y){return y?gcd(y,x%y):x}
 if(gcd(a,b)!==1)continue;
 const c=(a-1)*(b-1), H=n=>{for(let i=0;i*a<=n;i++)if((n-i*a)%b===0)return true;return false};
 let gaps=Array.from({length:c},(_,i)=>i).filter(i=>!H(i)), strings=[];
 for(let j of gaps)if(j%p!==0){let n=j,l=0;while(n<c&&!H(n)){l++;n*=p}strings.push(l)}
 assert.equal(strings.reduce((s,x)=>s+x,0),gaps.length);
 for(let r=0;r<=10;r++){let actual=gaps.filter(n=>n*p**r<c&&!H(n*p**r)).length;let theoretical=strings.reduce((s,l)=>s+Math.max(l-r,0),0);assert.equal(actual,theoretical);rankChecks++}
 semigroupCases++;
}
console.log(JSON.stringify({exhaustiveCases,cosets,generatorEdges,orderChecks,randomLaws,semigroupCases,rankChecks},null,2));
