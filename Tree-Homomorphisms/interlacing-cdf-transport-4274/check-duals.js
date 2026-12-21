// Dependency-free Node: node check-duals.js certificates.json
function exactStrictGap({p,K,m,E,y,z}) {
 const h=Math.floor(m/(4*K)),L=K*(h+1),r=(m+1)/2,N=L+h+3,vr=N*(r-1);
 if(E!==1+p*L+2*p*h||!Number.isInteger(r)||K%2||K<=p||h<1)throw Error("bad comb");
 const types=[[0,1,p+1],[1,1,p*h+1],...Array.from({length:L},(_,j)=>{let d=j+1;return[d%2,p,d===L?1:2+Number(d%K===0)]})];
 for(let t=1;t<=h;t++)types.push([1,p,1]);types.push([0,p*h,1]);
 const edges=[[0,1],[0,2],[1,N-1]];
 for(let d=2;d<=L;d++)edges.push([d,d+1]);
 for(let t=1;t<=h;t++)edges.push([t*K+1,L+1+t]);
 let yi=0,zi=0, rhs=0n, eta=0n;
 const co=Array(vr).fill(0n);
 function row(terms,b,eq=false){
  const W=eq?BigInt(z[zi++]):BigInt(y[yi++]);
  if(!eq){if(W<0n)throw Error("negative inequality weight");eta+=W;}
  for(const [u,j,w] of terms){
   if(j===r-1)b-=w*m;
   else if(j>=0)co[(r-1)*u+j]+=BigInt(w)*W;
  }
  rhs+=BigInt(b)*W;
 }
 for(let j=0;j<r-1;j++)for(let s=0;s<=1;s++){
  const a=[]; for(let u=0;u<N;u++)if(types[u][0]===s)a.push([u,j,types[u][1]*types[u][2]]);
  row(a,E*(2*j+1+s),true);
 }
 for(let [u,v] of edges){
  if(types[u][0]) [u,v]=[v,u];
  if(types[u][0]!==0||types[v][0]!==1)throw Error("bad phase");
  for(let j=0;j<r-1;j++){
   row([[u,j,1],[v,j,-1]],0); row([[v,j-1,1],[u,j,-1]],0);
  }
  row([[v,r-2,1],[u,r-1,-1]],0);
 }
 for(let u=0;u<N;u++)for(let j=0;j<r;j++)row([[u,j-1,1],[u,j,-1]],0);
 for(let j=0;j<r;j++)for(let s=0;s<=1;s++){
  const a=[];for(let u=0;u<N;u++)if(types[u][0]===s)a.push([u,j,types[u][1]],[u,j-1,-types[u][1]]);
  row(a,E);
 }
 if(yi!==y.length||zi!==z.length||eta<=0n)throw Error("wrong row counts");
 const bound=rhs+BigInt(m)*co.reduce((s,x)=>x<0n?s-x:s,0n);
 if(bound>=0n)throw Error("not a dual exclusion");
 return {p,K,m,commonSlackUpperNumerator:String(bound),denominator:String(eta)};
}
const data=require('node:fs').readFileSync(process.argv[2],'utf8'); for(const c of JSON.parse(data))console.log(exactStrictGap(c));
