// Independent construction using closed x0 formulas, parity DSU, explicit odd bridge,
// and alternating matching cycle prefix sums rather than author's propagation/forest.
const mod=(x,k)=>(x%k+k)%k;
function make(m){
 const h=m/2,N=2*m,b=h/2-2,lo=(l,t)=>l*m+t;
 const x=new Int32Array(N),y=new Int32Array(N),p=new Int32Array(N),L=new Int8Array(N);
 const X=new Int32Array(N),P=new Int32Array(N);
 for(let l=0;l<2;l++)for(let t=0;t<m;t++){
  let i=lo(l,t),q=+(t>=h),r=t%h;
  x[i]=mod((q?h+r:r+1)+l*h,m);
  y[i]=2*t+7*l+x[i];
  p[i]=mod(2*(q?h+mod(r-3,h):r)+l-(h-2+2*l),N);L[i]=l;
 }
 function trade(i,j){[p[i],p[j]]=[p[j],p[i]];[L[i],L[j]]=[L[j],L[i]];}
 for(const [i,j] of [[lo(0,h),lo(1,h-1)],[lo(0,h+1),lo(0,b)],[lo(1,h-2),lo(1,b)],[lo(0,b),lo(1,b)]]){
  if((x[i]^x[j])&1)throw Error("bad parity swap");trade(i,j);
 }
 for(let l=0;l<2;l++)for(let r=0;r<h;r++){let i=lo(l,r),j=r<h-1?lo(1-l,h+r+1):lo(l,h);X[i]=j;X[j]=i;if(x[i]!==x[j])throw Error("bad X");}
 let bins=Array.from({length:N},()=>[]), labels=Array.from({length:N},()=>[]);
 for(let i=0;i<N;i++){
  let l=+(i>=m);bins[l*m+mod(y[i],m)].push([i,0,Math.floor(y[i]/m)&1]);
  let v=-x[i]-p[i];bins[L[i]*m+mod(v,m)].push([i,1,Math.floor(v/m)&1]);
  labels[L[i]*m+mod(p[i],m)].push(i);
 }
 for(let B of labels)if(B.length){if(B.length!==2)throw Error("labels");let [i,j]=B;if((x[i]^x[j])&1||mod(p[i]-p[j],N)!==m)throw Error("P parity/value");P[i]=j;P[j]=i;}
 if(bins.some(B=>B.length!==2))throw Error("low");
 const par=Int32Array.from({length:N},(_,i)=>i),dif=new Uint8Array(N),rank=new Uint8Array(N);
 function find(i){if(par[i]!==i){let j=par[i];par[i]=find(j);dif[i]^=dif[j];}return par[i];}
 let rr=0;
 function unite(i,j,c){let a=find(i),b=find(j),v=c^dif[i]^dif[j];if(a===b)throw Error("X/RR not forest");if(rank[a]>rank[b])[a,b]=[b,a];par[a]=b;dif[a]=v;if(rank[a]===rank[b])rank[b]++;}
 for(let i=0;i<N;i++)if(i<X[i])unite(i,X[i],1);
 for(let [[i,A,c],[j,B,e]] of bins)if(!A&&!B){unite(i,j,1^c^e);rr++;}
 let z=Uint8Array.from({length:N},(_,i)=>{find(i);return dif[i]});
 const t=new Uint8Array(N),ss=new Int32Array(N).fill(-1);
 for(let [[i,A,c],[j,B,e]] of bins){let rhs=1^c^e^z[i]^z[j];if(A&&B){t[j]=rhs;ss[i]=j;ss[j]=i;}else if(A)t[i]=rhs;else if(B)t[j]=rhs;else if(rhs)throw Error("RR");}
 let comp=new Int32Array(N).fill(-1),cycles=[],kinds=[],synd=[];
 for(let start=0;start<N;start++)if(comp[start]<0){
  let C=[],K=[],v=start,kind=0,sum=0;
  do{if(comp[v]>=0)throw Error("premature cycle");comp[v]=cycles.length;sum^=t[v];C.push(v);K.push(kind);v=kind?P[v]:X[v];kind^=1;}while(v!==start||kind!==0);
  cycles.push(C);kinds.push(K);synd.push(sum);
 }
 if(cycles.length!==3)throw Error("components");
 let odd=cycles.map((C,j)=>({j,x:x[C[0]]&1,n:C.length})).filter(C=>C.x);
 if(odd.length!==2||odd.reduce((s,C)=>s+C.n,0)!==m||Math.min(...odd.map(C=>C.n))!==h/2||synd.some((s,j)=>s&&(x[cycles[j][0]]&1)===0))throw Error("component sizes/parity");
 let a,ii,jj;
 if(m%3===1){a=(h+1)/3;ii=lo(1,(a-3)/2);jj=lo(1,h+h/2+1);}
 else{a=(h-1)/3;ii=lo(0,h/2);jj=lo(0,h+(a+5)/2);}
 if(ss[ii]!==jj||comp[ii]===comp[jj]||!(x[ii]&1)||!(x[jj]&1)||synd[comp[ii]]!==synd[comp[jj]])throw Error("explicit bridge");
 if(synd[comp[ii]]){t[ii]^=1;t[jj]^=1;}
 let useX=[],useP=[];
 cycles.forEach((C,j)=>{let prev=0;C.forEach((v,k)=>{prev^=t[v];if(prev)(kinds[j][k]?useP:useX).push([v,kinds[j][k]?P[v]:X[v]]);});if(prev)throw Error("odd component");});
 const loc=Int32Array.from({length:N},(_,i)=>i);
 for(let [i,j] of useX){trade(i,j);loc[i]=j;loc[j]=i;}
 for(let [i,j] of useP)trade(loc[i],loc[j]);
 const f=new Int32Array(2*N).fill(-1);
 for(let i=0;i<N;i++){let g=x[i]+m*z[i],l=+(i>=m),ref=mod(-g,N);if(f[g]>=0||f[N+ref]>=0)throw Error("domain");
 f[g]=l*N+mod(y[i]+m*z[i],N);f[N+ref]=L[i]*N+mod(ref-p[i],N);}
 return f;
}
function verify(m,f){let N=2*m,seen=Array.from({length:3},()=>new Uint8Array(2*N));
 const prod=(a,b)=>{let j=+(a>=N),l=+(b>=N);return (j^l)*N+mod(a%N+(j?m-1:1)*(b%N),N)};
 const inv=a=>a<N?mod(-a,N):N+mod((1-m)*(a-N),N);
 for(let g=0;g<2*N;g++){let y=f[g];if(y<0||y>=2*N)throw Error("range");[y,prod(g,y),prod(inv(g),y)].forEach((v,j)=>{if(seen[j][v]++)throw Error("collision "+m+" "+g+" "+j);});}
}
let orders=0,inputs=0;
verify(8,[25,11,31,3,6,22,17,13,23,28,8,18,4,1,10,20,0,7,14,5,12,15,19,26,29,16,27,9,21,24,2,30]);orders++;inputs+=32;
for(let m=16;m<=65536;m*=2){verify(m,make(m));orders++;inputs+=4*m;}
console.log({orders,inputs,checks:3*inputs});