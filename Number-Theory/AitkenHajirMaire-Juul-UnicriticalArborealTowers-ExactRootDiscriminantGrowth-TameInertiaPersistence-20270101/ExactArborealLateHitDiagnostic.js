// Exact finite modular test of the late-hit persistence combinatorics.
// Node.js, no dependencies. Does not verify analytic height/discriminant bounds.
function run(report){
const primes=[3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97];
function powmod(x,d,p){let z=1;for(let i=0;i<d;i++)z=z*x%p;return z}
let checks=0,records=[];
for(let d=2;d<=6;d++)for(let p of primes){if(d%p===0)continue;let count=0,later=0,zeroTargets=0,maxj=0;
for(let c=0;c<p;c++){
let u=[0];for(let i=1;i<=2*p+2;i++)u.push((powmod(u[i-1],d,p)+c)%p);
for(let b=0;b<p;b++){
let j=u.indexOf(b,1);if(j<1||j>p)continue;count++;if(!b)zeroTargets++;maxj=Math.max(maxj,j);
// All positive-time occurrences strictly before twice the first hit must
// have nonzero derivative at c for f^(k−1), including the first hit itself.
for(let k=j;k<2*j;k++)if(u[k]===b){if(k>j)later++;let deriv=1;for(let i=1;i<k;i++)deriv=deriv*d%p*powmod(u[i],d-1,p)%p;if(deriv===0)throw Error(JSON.stringify({d,p,c,b,j,k,u}));checks++;}
// No hit before j, as checked independently by a direct loop.
for(let k=1;k<j;k++)if(u[k]===b)throw Error("not first hit");checks++;
}
}
records.push({d,p,firstHits:count,laterHits:later,zeroTargets,maxj});}
report({cases:records.length,checks,totalFirstHits:records.reduce((a,b)=>a+b.firstHits,0),totalLaterHits:records.reduce((a,b)=>a+b.laterHits,0),records,disclaimer:"Exact finite residue-orbit and derivative tests only; no verification of moving binary forms or local class field theory."});
}
run(x=>process.stdout.write(JSON.stringify(x,null,2)));