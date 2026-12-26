"use strict";
// Exact integer cyclotomic reduction of ternary energy sums. n=2..18.
const memo=new Map();
function divExact(a,b){a=a.slice();const q=Array(a.length-b.length+1).fill(0n);for(let i=a.length-1;i>=b.length-1;i--){let c=a[i]/b[b.length-1];q[i-b.length+1]=c;for(let j=0;j<b.length;j++)a[i-b.length+1+j]-=c*b[j];}if(a.some(x=>x!==0n))throw Error("nonexact division");return q;}
function phi(n){if(memo.has(n))return memo.get(n);let a=Array(n+1).fill(0n);a[0]=-1n;a[n]=1n;for(let d=1;d<n;d++)if(n%d===0)a=divExact(a,phi(d));memo.set(n,a);return a;}
function modPoly(a,p){a=a.slice();for(let i=a.length-1;i>=p.length-1;i--){let c=a[i];for(let j=0;j<p.length;j++)a[i-p.length+1+j]-=c*p[j];}return Array.from({length:p.length-1},(_,i)=>a[i]||0n);}
function energyCount(n){const p=phi(2*n),m=Math.floor((n-1)/2),v=[];for(let j=1;j<=m;j++){let a=Array(2*n-j+1).fill(0n);a[j]=1n;a[2*n-j]+=1n;v.push(modPoly(a,p));}
let sets=new Map([["0,".repeat(p.length-2)+"0",Array(p.length-1).fill(0n)]]);for(const x of v){let next=new Map();for(const y of sets.values())for(let a of [-1n,0n,1n]){let z=y.map((b,j)=>b+a*x[j]);next.set(z.join(","),z);}sets=next;}return sets.size;}
const expected=[2,3,6,9,18,27,54,57,162,243,342,729,1458,691,4374,6561,6498];
for(let n=2;n<=18;n++){let c=energyCount(n),d=c*(n%2?1:2);if(d!==expected[n-2])throw Error('degree mismatch at '+n);console.log('PASS',n,c,d);}
console.log('ALL 17 CASES PASS');
