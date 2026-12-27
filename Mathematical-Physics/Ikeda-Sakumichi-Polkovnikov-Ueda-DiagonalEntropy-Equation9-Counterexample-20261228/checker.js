// Exact Laurent-coefficient certificate for ISPU d-entropy conjecture counterexample.
// All arithmetic used for inequalities is BigInt. Run node this-file.js.
'use strict';
const assert=require('node:assert/strict');
const a=[0,1,3,7,12],c=[1n,1n,-1n,-1n,1n];
const diffs=new Set();
for(let i=0;i<a.length;i++)for(let j=0;j<i;j++){const x=a[i]-a[j];assert(!diffs.has(x));diffs.add(x);}
assert.equal(diffs.size,10);
let A=new Map();
function add(m,k,v){m.set(k,(m.get(k)||0n)+v);}
for(let i=0;i<5;i++)for(let j=0;j<5;j++)add(A,a[i]-a[j],c[i]*c[j]);
assert.equal(A.get(0),5n);
let Y=new Map([...A].map(([k,v])=>[k,-v])); add(Y,0,25n);
function gcd(a,b){while(b){let t=a%b;a=b;b=t;}return a<0n?-a:a;}
function rat(n,d=1n){assert(d>0n);let g=gcd(n,d);return[n/g,d/g];}
function plus(a,b){return rat(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);}
function mul(a,b){return rat(a[0]*b[0],a[1]*b[1]);}
function lt(a,b){return a[0]*b[1]<b[0]*a[1];}
let pow=new Map([[0,1n]]),den=1n,sum=[0n,1n];
for(let k=1;k<=60;k++){
 let p=new Map();for(let [i,x] of pow)for(let [j,y] of Y)add(p,i+j,x*y);
 pow=p;den*=25n;
 let z=0n;for(let [j,y] of A)z+=(pow.get(-j)||0n)*y;
 assert(z>=0n);
 sum=plus(sum,rat(z,5n*den*BigInt(k)));
}
assert(lt(sum,rat(11685n,10000n)));
assert(lt(rat(pow.get(0),den),rat(1294n,10000n)));
// log(5)=2 sum[(2/3)^(2j+1)/(2j+1)]; first 20 positive terms.
let log5lower=[0n,1n];
for(let j=0n;j<20n;j++){let k=2n*j+1n;log5lower=plus(log5lower,rat(2n*2n**k,k*3n**k));}
assert(lt(rat(16094n,10000n),log5lower));
const entropyLower=plus(plus(rat(16094n,10000n),rat(-11685n,10000n)),rat(-5n*1294n,61n*10000n));
assert(lt(rat(43n,100n),entropyLower));
// gamma>H_100-log(101)>5.187-4.616=.571>.57.
let harmonic=[0n,1n];for(let j=1n;j<=100n;j++)harmonic=plus(harmonic,rat(1n,j));
assert(lt(rat(5187n,1000n),harmonic));
let expLower=[1n,1n],term=[1n,1n];for(let j=1n;j<=30n;j++){term=mul(term,rat(4616n,1000n*j));expLower=plus(expLower,term);}
assert(lt(rat(101n),expLower)); // exp(4.616)>101 hence log101<4.616.
console.log('PASS: B2 gaps, exact entropy gap > 43/100 > 1-EulerGamma.');
console.log('Certified entropy lower rational: '+entropyLower[0]+'/'+entropyLower[1]);
