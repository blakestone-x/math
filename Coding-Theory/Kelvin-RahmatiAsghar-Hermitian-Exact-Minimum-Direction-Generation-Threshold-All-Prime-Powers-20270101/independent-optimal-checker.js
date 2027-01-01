// Exact finite-field checker, standalone Node or V8.
// field as base-p coefficient digits modulo a monic irreducible polynomial (brute checks in small dimensions).
function field(p,m){
 const Q=p**m, pow=Array.from({length:m+1},(_,i)=>p**i), dig=(x,k)=>Math.floor(x/pow[k])%p, mod=x=>(x%p+p)%p;
 const add=(a,b)=>{let c=0;for(let k=0;k<m;k++)c+=mod(dig(a,k)+dig(b,k))*pow[k];return c;};
 const neg=a=>{let c=0;for(let k=0;k<m;k++)c+=mod(-dig(a,k))*pow[k];return c;};
 const mul0=(a,b,f)=>{let t=Array(2*m-1).fill(0);for(let i=0;i<m;i++)for(let j=0;j<m;j++)t[i+j]=mod(t[i+j]+dig(a,i)*dig(b,j));for(let i=2*m-2;i>=m;i--)for(let j=0;j<m;j++)t[i-m+j]=mod(t[i-m+j]-t[i]*dig(f,j));return t.slice(0,m).reduce((z,d,k)=>z+d*pow[k],0);};
 const power0=(a,n,f)=>{let z=1;while(n){if(n&1)z=mul0(z,a,f);a=mul0(a,a,f);n=Math.floor(n/2);}return z;};
 let f=1;for(;f<Q;f++){if(f%p===0)continue;let ok=true;for(let a=1;a<Q;a++)if(power0(a,Q-1,f)!==1){ok=false;break;}if(ok)break;}if(f===Q)throw Error("field not found");
 const A=Array.from({length:Q},(_,a)=>Array.from({length:Q},(_,b)=>add(a,b))), M=Array.from({length:Q},(_,a)=>Array.from({length:Q},(_,b)=>mul0(a,b,f))), N=Array.from({length:Q},(_,a)=>neg(a)), I=Array.from({length:Q},(_,a)=>a?power0(a,Q-2,f):0);
 const P=(a,n)=>{let z=1;while(n){if(n&1)z=M[z][a];a=M[a][a];n>>=1;}return z;};return {Q,A,M,N,I,P,f,p};
}

function test(p,r){
 const s=p**r,{Q,A,M,N,I,P,f}=field(p,2*r),pts=[];
 let alpha=1;for(;alpha<Q;alpha++){let x=1,n=0;do{x=M[x][alpha];n++;}while(x!==1&&n<Q);if(n===Q-1)break;}if(alpha===Q)throw Error("no primitive");
 for(let x=0;x<Q;x++)for(let y=0;y<Q;y++)if(A[P(y,s)][y]===P(x,s+1))pts.push([x,y]);
 let out=[];
 for(let d=0;d<s;d++){
  if(!(s===2||(r===1?d<=s-2:d<=s-s/p)))continue;
  let t=s===2&&d===1?3:(r>=2&&d===s-s/p?d+p+1:d+2);
  let slopes=[0],beta=P(alpha,s);for(let k=0;k<t-1;k++)slopes.push(P(beta,k));
  if(new Set(slopes).size!==t)throw Error("direction repeat");
  let target=pts.length-(d+1)*(d+2)/2,basis=new Map(),rank=0,checks=0;
  for(let q of slopes){let groups=Array.from({length:Q},()=>[]);pts.forEach(([x,y],i)=>groups[A[y][N[M[q][x]]]].push([i,x]));for(let l of groups)for(let a=0;a+d+1<l.length;a++){
  let block=l.slice(a,a+d+2),row=new Uint16Array(pts.length);checks++;
  for(const [i,x] of block){let z=1;for(const [j,y] of block)if(i!==j)z=M[z][A[x][N[y]]];row[i]=I[z];}
  for(let i=0;i<row.length;i++){let c=row[i];if(!c)continue;let b=basis.get(i);if(!b){let z=I[c];for(let j=i;j<row.length;j++)row[j]=M[row[j]][z];basis.set(i,row);rank++;break;}for(let j=i;j<row.length;j++)row[j]=A[row[j]][N[M[c][b[j]]]];}
  }}
  if(rank!==target)throw Error("rank mismatch "+[s,d,t,rank,target,alpha]);
  out.push({d,t,rank,checks,slopes});
 }return {s,p,modulus:f,alpha,results:out};
}
const results=[];for(const [p,r] of [[2,1],[3,1],[2,2],[5,1],[7,1],[2,3],[3,2]])results.push(test(p,r));
console.log(JSON.stringify(results));

