// Exact BigInt verification of rational simultaneous conjugacy, P,R and complements.
const m=12,n=48;
const make=(pairs)=>{
 const M=Array.from({length:n},()=>Array(n).fill(0n));
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){
   const a=Math.floor(i/m),b=Math.floor(j/m),x=i%m,y=j%m;
   let edge=false;
   if(a===b){if(a<2)edge=Math.floor(x/3)===Math.floor(y/3);
     else edge=Math.floor(x/4)===Math.floor(y/4)&&((x^y)&1)===1;
   }else edge=pairs.some(([c,d])=>a===c&&b===d);
   if(edge)M[i][j]=M[j][i]=1n;
 }return M;
};
const P=make([[0,1],[2,3]]),R=make([[0,2],[1,3]]);
const v=Array.from({length:n},(_,i)=>i>=m&&i<2*m?1n:i>=2*m&&i<3*m?-1n:0n);
const W=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>(i===j?12n:0n)-v[i]*v[j]));
const mul=(A,B)=>A.map(row=>B[0].map((_,j)=>row.reduce((s,x,k)=>s+x*B[k][j],0n)));
const assert=(b,s)=>{if(!b)throw Error(s)};
let X=mul(W,W);for(let i=0;i<n;i++)for(let j=0;j<n;j++)assert(X[i][j]===(i===j?144n:0n),"orthogonal");
for(let i=0;i<n;i++)assert(W[i].reduce((a,b)=>a+b,0n)===12n,"constant");
const comp=M=>M.map((row,i)=>row.map((z,j)=>i===j?0n:1n-z));
for(const [A,B,d] of [[P,R,14n],[comp(P),comp(R),33n]]){
 for(const M of [A,B])for(const row of M)assert(row.reduce((a,b)=>a+b,0n)===d,"regular");
 const Z=mul(mul(W,A),W);for(let i=0;i<n;i++)for(let j=0;j<n;j++)assert(Z[i][j]===144n*B[i][j],"conjugacy");
 // Check first 48 power sums exactly; Newton identities determine polynomial.
 const spec=d===14n?[[14n,2n],[-10n,2n],[2n,10n],[-1n,16n],[0n,12n],[-2n,6n]]:[[33n,1n],[-15n,1n],[9n,2n],[-3n,10n],[0n,16n],[-1n,12n],[1n,6n]];
 let Y=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1n:0n));
 for(let k=1;k<=n;k++){Y=mul(Y,A);const tr=Y.reduce((s,row,i)=>s+row[i],0n),expected=spec.reduce((s,[z,m])=>s+m*z**BigInt(k),0n);assert(tr===expected,"power sum "+k);}
}
console.log("PASS exact rational U, degree, both complements, 96 power sums");