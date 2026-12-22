// Exact deterministic reproduction. No random search or floating approximation.
// Every individual integer term and every per-first-label subtotal is within safe integer range;
// assert absolute subtotal bound before conversion to BigInt. Sum all 5-subsets, no symmetry assumption.
const q=79,n=q+1,sq=new Set();
for(let a=1;a<q;a++)sq.add(a*a%q);
const H=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>i===0?1:j===0?-1:i===j?1:sq.has((i-j+q)%q)?1:-1));
for(let i=0;i<n;i++)for(let j=0;j<=i;j++){
  let dot=H[i].reduce((s,x,k)=>s+x*H[j][k],0);
  if(dot!==(i===j?n:0))throw Error("not Hadamard");
}
const m=H.map(r=>{let a=new Uint32Array(3);r.forEach((v,j)=>{if(v<0)a[j>>5]|=1<<(j&31)});return a});
function pc(x){x=x>>>0;x=x-((x>>>1)&0x55555555);x=(x&0x33333333)+((x>>>2)&0x33333333);return (((x+(x>>>4))&0x0f0f0f0f)*0x01010101)>>>24}
const C=Array.from({length:n+1},()=>Array(5).fill(0));for(let i=0;i<=n;i++){C[i][0]=1;for(let j=1;j<=4;j++)C[i][j]=i?C[i-1][j-1]+C[i-1][j]:0;}
const ix=(a,b,c,d)=>a+C[b][2]+C[c][3]+C[d][4];
const F=new Int8Array(C[n][4]);let hist={},max=0;
for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)for(let d=c+1;d<n;d++){
 let p=0;for(let j=0;j<3;j++)p+=pc(m[a][j]^m[b][j]^m[c][j]^m[d][j]);
 let v=n-2*p;F[ix(a,b,c,d)]=v;hist[v]=(hist[v]||0)+1;max=Math.max(max,Math.abs(v));
}
let sum=0n,pos=0,neg=0,zero=0,per=[];
for(let a=0;a<n;a++){
 let s=0,bound=0;
 for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)for(let d=c+1;d<n;d++)for(let e=d+1;e<n;e++){
  let p=F[ix(a,b,c,d)]*F[ix(a,b,c,e)]*F[ix(a,b,d,e)]*F[ix(a,c,d,e)]*F[ix(b,c,d,e)];
  s+=p;bound+=Math.abs(p);if(p>0)pos++;else if(p<0)neg++;else zero++;
 }
 if(!Number.isSafeInteger(bound))throw Error("not exact");sum+=BigInt(s);per.push(s);
}
const raw=BigInt(n)**6n+120n*sum;
if(raw>=0n)throw Error("nonnegative");
console.log(JSON.stringify({max,hist,pos,neg,zero,sum:sum.toString(),raw:raw.toString(),per}));
