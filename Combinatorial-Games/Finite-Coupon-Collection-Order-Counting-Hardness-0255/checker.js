// Exact test of the FCC order-only reduction. Node.js, no dependencies.
function permanent(A) {
 const n=A.length,dp=Array(1<<n).fill(0n);dp[0]=1n;
 for(let mask=0;mask<dp.length;mask++){
  let k=0;for(let m=mask;m;m&=m-1)k++;
  if(k===n)continue;
  for(let j=0;j<n;j++)if(!(mask&(1<<j)))dp[mask|(1<<j)]+=dp[mask]*A[k][j];
 }
 return dp[dp.length-1];
}
function gcd(a,b){while(b){let c=a%b;a=b;b=c;}return a;}
function fact(n){let x=1n;for(let i=2;i<=n;i++)x*=BigInt(i);return x;}
function assert(c,msg){if(!c)throw Error(msg);}
let calls=0,omissions=0,ties=0,positive=0,zero=0;
function oracle(A,j,X,D,flip){
 const n=A.length,d=n+2,s=n,t=n+1,R=A.map(r=>r.reduce((a,b)=>a+b,0n)), E=200n*R.reduce((a,b)=>a*b,1n);
 let rows=[],den=[];
 for(let i=0;i<n;i++){
  let v=[...A[i],0n,0n];if(!i)v[s]=R[i];rows.push(v);den.push((i?1n:2n)*R[i]);}
 let v=Array(d).fill(0n);v[t]=1n;rows.push(v);den.push(1n);
 v=Array(d).fill(0n);v[s]=E-1n;v[t]=1n;rows.push(v);den.push(E);
 v=Array(d).fill(0n);v[s]=(E*D-D-X)*R[0];v[j]=D;v[t]=(D+X)*R[0]-D;rows.push(v);den.push(E*D*R[0]);
 for(let i=0;i<rows.length;i++)assert(rows[i].every(a=>a>=0n)&&rows[i].reduce((a,b)=>a+b,0n)===den[i],"invalid row");
 const scores=rows.map((_,i)=>permanent(rows.filter((_,k)=>k!==i))*den[i]); // common denominator product
 let best=scores.reduce((a,b)=>a>b?a:b),ix=scores.map((a,i)=>a===best?i:-1).filter(i=>i>=0);
 assert(ix.every(i=>i>=n+1),"core omission optimum");
 const minor=A.slice(1).map(r=>r.filter((_,k)=>k!==j)),truth=permanent(minor)*D-permanent(A)*X;
 assert((scores[n+1]-scores[n+2])*truth>=0n&&(truth===0n)===(scores[n+1]===scores[n+2]),"comparison identity");
 calls++;omissions+=rows.length;if(ix.length===2)ties++;
 return ix[flip?ix.length-1:0]===n+1;
}
function recover(A,flip){
 const n=A.length;if(n===0)return 1n;if(n===1)return A[0][0];
 // Test-only enumeration identifies matching edge; theorem uses polynomial matching.
 let j=A[0].findIndex((a,j)=>a===1n&&permanent(A.slice(1).map(r=>r.filter((_,k)=>k!==j)))>0n);
 if(j<0)return 0n;
 let lo=0n,hi=1n,D=1n,B=fact(n);
 while((hi-lo)*2n*B*B>=D){let X=lo+hi;lo*=2n;hi*=2n;D*=2n;if(oracle(A,j,X,D,flip))lo=X;else hi=X;}
 // Reconstruct by actual continued fractions of midpoint (including endpoints).
 let a=lo+hi,b=2n*D,p0=0n,p1=1n,q0=1n,q1=0n,g=null;
 while(b){let k=a/b,p=k*p1+p0,q=k*q1+q0; if(q<=B&&p*D>=lo*q&&p*D<=hi*q){assert(!g,"multiple rationals");g=[p,q];}p0=p1;p1=p;q0=q1;q1=q;let r=a%b;a=b;b=r;}
 assert(g&&g[0]>0n,"reconstruction");
 let S=recover(A.slice(1).map(r=>r.filter((_,k)=>k!==j)),flip);
 assert((S*g[1])%g[0]===0n,"ratio integral");
 return S*g[1]/g[0];
}
let matrixChecks=0;
function test(A) {
 let v=permanent(A);if(v>0n)positive++;else zero++;
 for(let flip of [false,true]){assert(recover(A,flip)===v,"wrong permanent");matrixChecks++;}
}
for(let n=1;n<=3;n++)for(let mask=0;mask<2**(n*n);mask++)test(Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>BigInt((mask>>(i*n+j))&1))));
let seed=1234567;for(let k=0;k<128;k++){seed=(Math.imul(seed,1664525)+1013904223)>>>0;let mask=seed&65535;test(Array.from({length:4},(_,i)=>Array.from({length:4},(_,j)=>BigInt((mask>>(i*4+j))&1))));}
console.log({positive,zero,matrixChecks,calls,omissions,ties});
