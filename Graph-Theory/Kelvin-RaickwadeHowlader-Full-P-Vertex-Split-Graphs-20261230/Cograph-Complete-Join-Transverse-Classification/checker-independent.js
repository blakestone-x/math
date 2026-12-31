// Independent exact rational/quadratic diagnostics of fan and H_p inverse seeds.
// All rational coefficients BigInt; pairs represent a+b sqrt(r).
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a||1n};
const rat=(a,b=1n)=>{if(b===0n)throw Error('zero denominator');if(b<0n){a=-a;b=-b}let d=gcd(a,b);return [a/d,b/d]};
const Radd=(x,y)=>rat(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),Rmul=(x,y)=>rat(x[0]*y[0],x[1]*y[1]),Rneg=x=>[-x[0],x[1]],Rdiv=(x,y)=>rat(x[0]*y[1],x[1]*y[0]),Rsub=(x,y)=>Radd(x,Rneg(y));
const z=rat(0n),one=rat(1n),Rzero=x=>x[0]===0n;
const Q=(a,b=z)=>[a,b],qzero=Q(z),Qadd=(x,y)=>Q(Radd(x[0],y[0]),Radd(x[1],y[1]));
const Qmul=(x,y,r)=>Q(Radd(Rmul(x[0],y[0]),Rmul(r,Rmul(x[1],y[1]))),Radd(Rmul(x[0],y[1]),Rmul(x[1],y[0])));
function det(A){A=A.map(row=>row.map(x=>x.slice()));let v=one;for(let i=0;i<A.length;i++){let j=i;while(j<A.length&&Rzero(A[j][i]))j++;if(j===A.length)return z;if(j!==i){[A[i],A[j]]=[A[j],A[i]];v=Rneg(v)}let p=A[i][i];v=Rmul(v,p);for(j=i+1;j<A.length;j++){let c=Rdiv(A[j][i],p);for(let k=i;k<A.length;k++)A[j][k]=Rsub(A[j][k],Rmul(c,A[i][k]))}}return v}
function check(A,B,r){let n=A.length;for(let i=0;i<n;i++)for(let j=0;j<n;j++){let x=qzero;for(let k=0;k<n;k++)x=Qadd(x,Qmul(A[i][k],B[k][j],r));if(Rsub(x[0],i===j?one:z)[0]!==0n||x[1][0]!==0n)throw Error('AB failure');if(i===j&&(B[i][j][0][0]!==0n||B[i][j][1][0]!==0n))throw Error('hollow failure')}const C=B.map(row=>row.map(x=>{let y=Qmul(x,x,r);if(!Rzero(y[1]))throw Error('nonrational C');return y[0]}));if(Rzero(det(C)))throw Error('singular C');return n*n}
let fan=0,join=0,entries=0;
for(let v=1;v<=40;v++){if(v===2)continue;let N=BigInt(v),n=v+2;
let A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>Q(i<2&&j<2?(i===j?one:rat(N-2n,N)):i<2||j<2?one:i===j?rat(N):z)));
let B=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>Q(i<2&&j<2?(i===j?z:rat(-N,2n)):i<2||j<2?rat(1n,2n):i===j?z:rat(-1n,N))));
entries+=check(A,B,z);fan++}
for(let v=3;v<=40;v++){let p=BigInt(v),n=v+4,r=rat(p-2n,4n*(p-1n));
let A=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>{if(i>=4&&j>=4)return Q(i===j?rat(-2n):z);if(i>=4||j>=4)return Q(Math.min(i,j)<2?one:z);if(i<2&&j<2)return Q(i===j?rat(-1n):z);if(i>=2&&j>=2)return Q(i===j?rat(p-2n,2n):rat(p,2n));return Q(z,rat(1n-p))}));
let B=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>{if(i>=4&&j>=4)return Q(i===j?z:rat(1n,2n));if(i>=4||j>=4)return Math.min(i,j)<2?Q(rat(1n,2n)):Q(z,one);if((i<2)===(j<2))return Q(i===j?z:one);return Q(z,one)}));
entries+=check(A,B,r);join++}
console.log(JSON.stringify({fanCases:fan,joinCases:join,exactMatrixProductEntries:entries,hadamardDeterminants:fan+join,pass:true}));
