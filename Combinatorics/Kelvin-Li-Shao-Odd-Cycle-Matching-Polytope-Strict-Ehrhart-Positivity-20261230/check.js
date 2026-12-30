// Odd-cycle matching Ehrhart diagnostics: exact BigInt transfer count,
// slack cap, spectral power polynomial, and Newton interpolation.
const maxD=31, maxT=maxD+2;
const fac=[1n];for(let n=1;n<=maxD+maxT+2;n++)fac.push(fac[n-1]*BigInt(n));
const binom=(n,k)=>k<0||k>n?0n:fac[n]/(fac[k]*fac[n-k]);
const E=[1n];for(let k=1;k<=((maxD-1)/2);k++){let s=0n;for(let j=0;j<k;j++)s+=(k-j)%2?binom(2*k,2*j)*E[j]:-binom(2*k,2*j)*E[j];E.push(s);}
const coeffs={1:[1n]};for(let d=3;d<=maxD;d+=2){const p=coeffs[d-2],a=BigInt(d-2)**2n,q=Array(p.length+1).fill(0n);for(let j=0;j<p.length;j++){q[j]+=a*p[j];q[j+1]+=p[j];}coeffs[d]=q;}
let spectralChecks=0, latticeChecks=0, extraChecks=0, positiveCoefficients=0;const vals={};for(let d=3;d<=maxD;d+=2)vals[d]=[];
for(let t=0;t<=maxT;t++){const n=t+1,N=BigInt(2*t+3);let M=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===j?1n:0n));
 for(let d=1;d<=maxD;d++){const Q=Array.from({length:n},()=>Array(n).fill(0n));for(let i=0;i<n;i++){let s=0n;for(let j=n-1;j>=0;j--){s+=M[i][n-1-j];Q[i][j]=s;}}M=Q;if(d<3||d%2===0||t>d+2)continue;
 const trace=M.reduce((s,r,i)=>s+r[i],0n);
 let fn=0n;for(let j=0;j<coeffs[d].length;j++)fn+=coeffs[d][j]*E[j]*N**BigInt(2*j+1);
 const scale=fac[d-1], parity=t%2?-1n:1n;
 if(fn+parity*scale!==trace*scale*(1n<<BigInt(d+1)))throw Error("spectral");
 spectralChecks++;
 let removed=0n;for(let j=t-2;j>=0;j-=2)removed+=binom(d+j-1,d-1);
 const v=trace-removed;if(v<0n)throw Error("negative count");vals[d].push(v);latticeChecks++;
 }
}
function polyEval(p,t){let v=0n;for(let j=p.length-1;j>=0;j--)v=v*BigInt(t)+p[j];return v;}
for(let d=3;d<=maxD;d+=2){let a=vals[d].slice(0,d+1),b=[1n],poly=Array(d+1).fill(0n);
 for(let j=0;j<=d;j++){const mult=a[0]*fac[d]/fac[j];for(let k=0;k<b.length;k++)poly[k]+=mult*b[k];a=a.slice(1).map((v,k)=>v-a[k]);const c=Array(b.length+1).fill(0n);for(let k=0;k<b.length;k++){c[k]-=BigInt(j)*b[k];c[k+1]+=b[k];}b=c;}
 if(poly[0]!==fac[d])throw Error("constant");for(const x of poly){if(x<=0n)throw Error("nonpositive coefficient d="+d);positiveCoefficients++;}
 for(let t=d+1;t<=d+2;t++){if(polyEval(poly,t)!==vals[d][t]*fac[d])throw Error("interpolation");extraChecks++;}
}
console.log(JSON.stringify({maxD,spectralChecks,latticeChecks,extraChecks,positiveCoefficients}));

