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

function experiment(p,r){
 const s=p**r,{Q,A,M,N,I,P,f}=field(p,2*r),pts=[];
 for(let x=0;x<Q;x++)for(let y=0;y<Q;y++)if(A[P(y,s)][y]===P(x,s+1))pts.push([x,y]);
 if(pts.length!==s**3)throw Error("point count");
 let alpha=1;for(;alpha<Q;alpha++){let z=1,k=0;do{z=M[z][alpha];k++}while(z!==1);if(k===Q-1)break}
 if(alpha===Q)throw Error("primitive not found");
 const out=[];
 for(let d=1;d<s-s/p+(r>=2?1:0);d++){
  const num=(r>=2&&d===s-s/p)?d+p:d+1;
  const slopes=[0,...Array.from({length:num},(_,k)=>P(P(alpha,k),s))];
  if(new Set(slopes).size!==num+1)throw Error("slopes");
  const target=pts.length-(d+1)*(d+2)/2;
  let basis=new Map(),rank=0,checks=0,lines=0;
  let rowAdd=row=>{for(let i=0;i<row.length;i++){let c=row[i];if(!c)continue;let b=basis.get(i);if(!b){let z=I[c];for(let j=i;j<row.length;j++)row[j]=M[row[j]][z];basis.set(i,row);rank++;return;}for(let j=i;j<row.length;j++)row[j]=A[row[j]][N[M[c][b[j]]]];}};
  outer:for(let q of slopes){let g=Array.from({length:Q},()=>[]);pts.forEach(([x,y],i)=>g[A[y][N[M[q][x]]]].push([i,x]));for(let l of g)if(l.length===s+1){lines++;for(let a=0;a+d+1<l.length;a++){
   let block=l.slice(a,a+d+2),row=new Uint16Array(pts.length);
   for(const [i,x] of block){let z=1;for(const [j,y] of block)if(i!==j)z=M[z][A[x][N[y]]];row[i]=I[z];}
   checks++;rowAdd(row);if(rank===target)break outer;
  }}}
  if(rank!==target)throw Error("rank fail "+[s,d,rank,target]);
  out.push({d,slopes,rank,target,checks,lines});
 }
 return {s,p,alpha,modulus:f,results:out};
}
const results=[];for(const [p,r] of [[3,1],[2,2],[5,1],[7,1],[2,3],[3,2]])results.push(experiment(p,r));
console.log(JSON.stringify(results));
