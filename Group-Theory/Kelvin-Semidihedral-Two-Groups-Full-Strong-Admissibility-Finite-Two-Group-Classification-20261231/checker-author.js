// Semidihedral SD_{4m}: constructive graph solution, m power of two >=16.
const mod=(x,m)=>(x%m+m)%m;
function mapping(m){
 const h=m/2,N=2*m,b=h/2-2,rows=[];
 for(let l=0;l<2;l++)for(let t=0;t<m;t++){
  const s=mod(2*(t+1)%(m+1)-1+l*h,m),x=mod(s-t,m),y=2*t+l+x+6*l,A=h-2+2*l,t2=t<h?t:h+mod(t-h-3,h);
  rows.push({l,t,x,y,p:mod(2*t2+l-A,N),out:l});
 }
 const swap=(i,j)=>{for(const k of ['p','out']){const a=rows[i][k];rows[i][k]=rows[j][k];rows[j][k]=a}};
 for(const [i,j] of [[h,m+h-1],[h+1,b],[m+h-2,m+b],[b,m+b]])swap(i,j);
 const X=Array.from({length:m},()=>[]),P0=Array.from({length:N},()=>[]),Y=Array.from({length:N},()=>[]);
 rows.forEach((r,i)=>{
  X[r.x].push(i);P0[r.out*m+mod(r.p,m)].push(i);
  Y[r.l*m+mod(r.y,m)].push([i,0,mod(Math.floor(r.y/m),2)]);
  Y[r.out*m+mod(-r.x-r.p,m)].push([i,1,mod(Math.floor((-r.x-r.p)/m),2)]);
 });
 const P=P0.filter(a=>a.length);
 if(X.some(a=>a.length!==2)||P.some(a=>a.length!==2||rows[a[0]].x%2!==rows[a[1]].x%2)||Y.some(a=>a.length!==2))throw Error('low counts');
 // Solve z: X and rotation-rotation image pairs.
 const za=Array.from({length:N},()=>[]),ze=(i,j,c)=>{za[i].push([j,c]);za[j].push([i,c])};
 for(const [i,j] of X)ze(i,j,1);
 for(const [[i,a,c],[j,b,d]] of Y)if(!a&&!b)ze(i,j,1^c^d);
 const z=new Int8Array(N).fill(-1);
 for(let i=0;i<N;i++)if(z[i]<0){z[i]=0;const q=[i];for(const v of q)for(const [u,c]of za[v]){
  if(z[u]<0){z[u]=z[v]^c;q.push(u)}else if(z[u] !== (z[v]^c))throw Error('rotation parity');
 }}
 // Choose reflection output label toggles t meeting each high fiber.
 const t=new Uint8Array(N),SS=[];
 for(const [[i,a,c],[j,b,d]]of Y){const rhs=1^c^d^z[i]^z[j];
  if(!a&&!b){if(rhs)throw Error('rotation high');}
  else if(a&&b){t[i]=0;t[j]=rhs;SS.push([i,j]);}
  else t[a?i:j]=rhs;
 }
 // Build X+P graph and a spanning tree within each component.
 const edges=[...X,...P],adj=Array.from({length:N},()=>[]);
 edges.forEach(([a,b],e)=>{adj[a].push([b,e]);adj[b].push([a,e])});
 const comp=new Int32Array(N).fill(-1),parent=new Int32Array(N).fill(-1),pe=new Int32Array(N).fill(-1),parts=[];
 for(let i=0;i<N;i++)if(comp[i]<0){let k=parts.length,q=[i];comp[i]=k;
  for(const v of q)for(const [u,e]of adj[v])if(comp[u]<0){comp[u]=k;parent[u]=v;pe[u]=e;q.push(u)}
  parts.push(q);
 }
 const syndrome=parts.map(q=>q.reduce((s,i)=>s^t[i],0));
 // SS free-pair flips connect component syndromes. Solve on a spanning forest.
 const ca=Array.from({length:parts.length},()=>[]);
 for(const [i,j] of SS)if(comp[i]!==comp[j]){ca[comp[i]].push([comp[j],i,j]);ca[comp[j]].push([comp[i],j,i])}
 const cp=new Int32Array(parts.length).fill(-2),ce=Array(parts.length);
 for(let k=0;k<parts.length;k++)if(cp[k]===-2){cp[k]=-1;const q=[k];
  for(const v of q)for(const [u,i,j]of ca[v])if(cp[u]===-2){cp[u]=v;ce[u]=[i,j];q.push(u)}
  for(let n=q.length-1;n>0;n--){const u=q[n];if(syndrome[u]){const [i,j]=ce[u];t[i]^=1;t[j]^=1;syndrome[cp[u]]^=1;syndrome[u]=0}}
  if(syndrome[k])throw Error('component parity');
 }
 // Incidence solve on each X+P component: even toggle sets are edge boundaries.
 const use=new Uint8Array(edges.length);
 for(const q of parts){for(let j=q.length-1;j>0;j--){const v=q[j];if(t[v]){use[pe[v]]=1;t[parent[v]]^=1;t[v]=0}}if(t[q[0]])throw Error('odd toggle set')}
 // Execute chosen X trades first; label identity moves with product label.
 const at=Int32Array.from({length:N},(_,i)=>i),loc=Int32Array.from({length:N},(_,i)=>i);
 for(let e=0;e<X.length;e++)if(use[e]){const [i,j]=X[e];swap(i,j);[at[i],at[j]]=[at[j],at[i]];loc[at[i]]=i;loc[at[j]]=j}
 for(let k=0;k<P.length;k++)if(use[X.length+k]){const [i,j]=P[k];swap(loc[i],loc[j])}
 const f=new Int32Array(2*N).fill(-1);
 rows.forEach((r,i)=>{const x=r.x+m*z[i],y=mod(r.y+m*z[i],N);f[x]=r.l*N+y;const xr=mod(-x,N);f[N+xr]=r.out*N+mod(xr-r.p,N)});
 return f;
}
function check(m,f){
 const N=2*m,n=2*N,seen=Array.from({length:3},()=>new Uint8Array(n));
 const mul=(a,b)=>((Math.floor(a/N)^Math.floor(b/N))*N+mod(a%N+(a>=N?m-1:1)*(b%N),N)),inv=x=>x>=N?N+mod(-(m-1)*(x%N),N):mod(-x,N);
 for(let x=0;x<n;x++){const y=f[x];if(y<0||y>=n)throw Error('output');for(const [j,v]of [y,mul(x,y),mul(inv(x),y)].entries())if(seen[j][v]++)throw Error('collision '+m+' '+j+' '+x)}
}
let cases=0,inputs=0;
for(let m=16;m<=65536;m*=2){check(m,mapping(m));cases++;inputs+=4*m}
check(8,[25,11,31,3,6,22,17,13,23,28,8,18,4,1,10,20,0,7,14,5,12,15,19,26,29,16,27,9,21,24,2,30]);cases++;inputs+=32;
console.log({cases,inputs,outputChecks:3*inputs});
