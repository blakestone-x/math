// Exact finite sanity checks for flag/face inequalities and occupancy identities.
// Run node DonohoTannerFlagOccupancyDiagnostic.js. Ranks use BigInt elimination.
let stats={lists:0,flags:0,bases:0,occupancy:0};const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
function rk(rows){let a=rows.map(r=>r.map(BigInt));let r=0,n=a[0]?.length||0;for(let j=0;j<n&&r<a.length;j++){let k=r;while(k<a.length&&a[k][j]==0n)k++;if(k==a.length)continue;[a[r],a[k]]=[a[k],a[r]];for(let t=r+1;t<a.length;t++){let p=a[r][j],q=a[t][j];if(q)for(let c=j;c<n;c++)a[t][c]=p*a[t][c]-q*a[r][c]}r++}return r}
function bin(n,k){if(k<0||k>n)return 0;let b=1;for(let j=1;j<=k;j++)b=b*(n-j+1)/j;return b}
function C(r,m){if(!m)return 1;let z=0;for(let i=0;i<r;i++)z+=2*bin(m-1,i);return z}
for(let d=2;d<=4;d++){
 let M=1<<(d-1),all=1<<M,V=Array.from({length:M},(_,s)=>[1,...Array.from({length:d-1},(_,j)=>1-2*((s>>j)&1))]),ranks=Array.from({length:all},(_,u)=>rk(V.filter((_,i)=>(u>>i)&1)));
 let memo=new Map;
 function bases(u){let b=0,r=ranks[u];for(let t=u;;t=(t-1)&u){if(pc(t)==r&&ranks[t]==r)b++;if(!t)break}return b}
 function flats(u,j){let fs=[];for(let f=u;;f=(f-1)&u){if(ranks[f]==j){let ok=true;for(let b=u^f;b;b&=b-1)if(ranks[f|(b&-b)]==j){ok=false;break}if(ok)fs.push(f)}if(!f)break}return fs}
 function chambers(u,f){let v=u^f,z=0;for(let t=v;;t=(t-1)&v){z+=(-1)**(pc(t)+ranks[f|t]-ranks[f]);if(!t)break}return z}
 function flags(u,ds){if(!ds.length)return 1;let key=u+":"+ds.join(",");if(memo.has(key))return memo.get(key);let k=ds.at(-1),sub=ds.slice(0,-1),z=0;for(let f of flats(u,k))z+=chambers(u,f)*flags(f,sub);memo.set(key,z);return z}
 for(let u=0;u<all;u++){
  stats.lists++;let m=pc(u),r=ranks[u];
  for(let j=0;j<=r;j++){
   let s=0;for(let f of flats(u,j)){let b=0,v=u^f;for(let t=v;;t=(t-1)&v){if(pc(t)==r-j&&ranks[f|t]==r)b++;if(!t)break} s+=bases(f)*b}
   if(s!=bin(r,j)*bases(u))throw Error("marked bases");stats.bases++;
  }
  for(let b=1;b<(1<<d);b++){
   let ds=Array.from({length:d},(_,j)=>j).filter(j=>(b>>j)&1),k=ds.at(-1),f=flags(u,ds),B=2**(k-ds[0]);for(let i=1;i<ds.length;i++)B*=bin(ds[i],ds[i-1]);let q=k>m?0:bin(m,k)*C(d-k,m-k)*B;
   if(f>q)throw Error("flags upper");if(k<=r){let H=2**(r-ds[0])*bin(r,k);for(let i=1;i<ds.length;i++)H*=bin(ds[i],ds[i-1]);if(f>bases(u)*H)throw Error("basis bound")}
   stats.flags++;
  }
 }
}
for(let d=2;d<=7;d++){let M=2**(d-1);for(let m=0;m<=M;m++)for(let k=0;k<d;k++){let a=k>m?0:bin(m,k)*C(d-k,m-k),b=0;for(let j=0;j<d-k;j++)if(j%2==(d-k-1)%2)b+=2*bin(k+j,k)*bin(m,k+j);if(m==k)b+=(-1)**(d-k);if(a!=b)throw Error("occupancy");stats.occupancy++}}
console.log("PASS "+JSON.stringify(stats));
