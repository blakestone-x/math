// Finite exact diagnostics for the quadratic feature and hidden-coordinate lemma.
"use strict";
let rng=0xb7e15162;function rnd(n){rng^=rng<<13;rng^=rng>>>17;rng^=rng<<5;return(rng>>>0)%n}
function abs(a){return a<0n?-a:a}function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b]}return a}
function rankQ(rows,d){let A=rows.map(r=>r.map(BigInt)),s=0;for(let j=0;j<d&&s<A.length;j++){let i=s;while(i<A.length&&!A[i][j])i++;if(i===A.length)continue;[A[i],A[s]]=[A[s],A[i]];
for(let k=s+1;k<A.length;k++)if(A[k][j]){let a=A[s][j],b=A[k][j];for(let l=j;l<d;l++)A[k][l]=a*A[k][l]-b*A[s][l];let g=0n;for(let l=j+1;l<d;l++)g=gcd(g,A[k][l]);if(g>1n)for(let l=j+1;l<d;l++)A[k][l]/=g}
s++}return s}
function rank2(rows,m){let A=rows.slice(),r=0;for(let j=0;j<m&&r<A.length;j++){let i=r;while(i<A.length&&!(A[i]&(1<<j)))i++;if(i===A.length)continue;[A[i],A[r]]=[A[r],A[i]];for(let k=r+1;k<A.length;k++)if(A[k]&(1<<j))A[k]^=A[r];r++}return r}
function features(x){let v=x.slice();for(let i=0;i<x.length;i++)for(let j=i+1;j<x.length;j++)v.push(x[i]*x[j]);return v}
function equations(y){let v=y.map(z=>z*z);for(let i=0;i<y.length;i++)for(let j=i+1;j<y.length;j++)v.push(2n*y[i]*y[j]);return v.concat(y.map(z=>-z))}
function I(m){return Array.from({length:m},(_,i)=>Array.from({length:m},(_,j)=>i===j?1n:0n))}
function dot(a,b){return a.reduce((s,x,i)=>s+x*b[i],0n)}
function transform(m){let T=I(m),P=I(m);for(let z=0;z<3*m;z++){let i=rnd(m),j=rnd(m);if(i===j)continue;let a=BigInt(rnd(5)-2);for(let k=0;k<m;k++)T[i][k]+=a*T[j][k];for(let k=0;k<m;k++)P[k][j]-=a*P[k][i]}return [T,P]}
let counts={hiddenFixtures:0,fullFeature:0,deficientFeature:0,rows:0,coordinateBasisEquations:0,inverseEntries:0,polynomials:0,truthValues:0,polarRanks:0};
for(let m=1;m<=8;m++)for(let t=0;t<40;t++){let D=m*(m+1)/2,N=t%3===0?Math.max(1,D-1):t%3===1?D+5:2*D+1;let [T,P]=transform(m);for(let i=0;i<m;i++)for(let j=0;j<m;j++){let a=dot(T[i],P.map(p=>p[j]));if(a!==(i===j?1n:0n))throw Error("inverse");counts.inverseEntries++}
let X=Array.from({length:N},()=>Array.from({length:m},()=>BigInt(rnd(2)))),Y=X.map(x=>T.map(t=>dot(t,x))),F=X.map(features),E=Y.map(equations);let r=rankQ(F,D),s=rankQ(E,D+m);if(r!==s)throw Error("rank equivalence");counts.hiddenFixtures++;counts.rows+=N;if(r===D)counts.fullFeature++;else counts.deficientFeature++;
for(let i=0;i<m;i++){let C=P[i].map(a=>a*a);for(let j=0;j<m;j++)for(let k=j+1;k<m;k++)C.push(P[i][j]*P[i][k]);C.push(...P[i]);for(let row of E){if(dot(row,C)!==0n)throw Error("known diagonal solution");counts.coordinateBasisEquations++}}
}
// Exhaust over all nonzero squarefree Boolean polynomials of degree 1 or 2 for m<=5.
// Check support >=1/4 and bias squared bound by polar rank, using exact integers.
for(let m=1;m<=5;m++){let D=m*(m+1)/2,Q=1<<m;let featureMasks=[];for(let x=0;x<Q;x++){let f=features(Array.from({length:m},(_,j)=>(x>>j)&1));featureMasks.push(f.reduce((s,a,j)=>s|(a<<j),0))}
for(let p=1;p<(1<<D);p++){let ones=0;for(let f of featureMasks){let a=f&p,b=0;while(a){a&=a-1;b^=1}ones+=b}counts.truthValues+=Q;counts.polynomials++;if(4*ones<Q)throw Error("Boolean support");let A=Array(m).fill(0),k=m;for(let i=0;i<m;i++)for(let j=i+1;j<m;j++,k++)if(p&(1<<k)){A[i]|=1<<j;A[j]|=1<<i}let r=rank2(A,m);counts.polarRanks++;let B=Q-2*ones;if(BigInt(B)*BigInt(B)*(1n<<BigInt(r))>BigInt(Q)*BigInt(Q))throw Error("bias bound")}
}
console.log(JSON.stringify(counts));
