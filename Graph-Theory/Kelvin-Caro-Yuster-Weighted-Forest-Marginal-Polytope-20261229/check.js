function main(){
let seed=1234567;
function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
function add([a,b],[c,d]){let n=a*d+b*c,m=b*d,g=gcd(n,m);return[n/g,m/g]}
function fr(r,d){r=BigInt(r);d=BigInt(d);return [r*d*(d+r)+r*(r+1n)*(d-r+1n),(r+1n)*d*(d+r)]}
let cases=0,scan=0,stars=0,rr=[];
for(let r=1;r<=50;r++){
 let t=0,N=(r-1)*(2*r-1);while((t+1)*(t+1)<=N)t++;let lo=r-1+t,hi=lo+Number(t*t!==N),ds=[Math.max(r,lo),Math.max(r,hi)],best=[1n,1n],bd=0;
 for(let d of ds){let f=fr(r,d);if(f[0]*best[1]>f[1]*best[0]){best=f;bd=d}}
 for(let d=r;d<=10*r*r;d++){let f=fr(r,d);if(f[0]*best[1]>f[1]*best[0])throw Error("opt");scan++}
 if(r>=4){let f=fr(r,2*r);if(f[0]<=f[1])throw Error("star");stars++}
 for(let tc=0;tc<100;tc++){
  let n=2+rng(60),adj=Array.from({length:n},()=>[]),w=Array.from({length:n},()=>1+rng(100));
  for(let v=1;v<n;v++){let p=rng(v);adj[p].push(v);adj[v].push(p)}
  function dp(v,par){
   let list=adj[v].filter(u=>u!==par).map(u=>dp(u,v)),excluded=list.reduce((s,a)=>s+Math.max(a[0],a[1]),0),base=w[v]+list.reduce((s,a)=>s+a[0],0),gains=list.map(a=>a[2]-a[0]).sort((a,b)=>b-a);
   return [excluded,base+gains.slice(0,r-1).reduce((s,g)=>s+Math.max(0,g),0),r===1?-1e9:base+gains.slice(0,r-2).reduce((s,g)=>s+Math.max(0,g),0)]
  }
  let ans=dp(0,-1),opt=Math.max(ans[0],ans[1]),sum=[0n,1n];
  for(let v=0;v<n;v++)sum=add(sum,[BigInt(w[v]*r),BigInt(adj[v].length+r)]);
  if(BigInt(opt)*best[0]*sum[1]<best[1]*sum[0])throw Error("tree");cases++;
 }
}
let forests=0,bags=0,classes=0,cells=0;
for(let it=0;it<2000;it++){
 let n=1+rng(30),m=1+rng(20),adj=Array.from({length:n},()=>[]);
 for(let v=1;v<n;v++)if(rng(5)){let p=rng(v);adj[p].push(v);adj[v].push(p)}
 let k=adj.map(a=>rng(a.length+1)),a=Array(n).fill(0);
 // Obtain feasible rational marginals from a collection of actual sets.
 for(let c=0;c<m;c++){
  let s=Array(n).fill(false),ord=Array.from({length:n},(_,i)=>i);
  for(let i=n-1;i>0;i--){let j=rng(i+1);[ord[i],ord[j]]=[ord[j],ord[i]]}
  for(let v of ord)if(rng(3)){
   s[v]=true;
   if(s.some((on,u)=>on&&adj[u].reduce((b,z)=>b+Number(s[z]),0)>k[u]))s[v]=false;
  }
  for(let v=0;v<n;v++)a[v]+=Number(s[v]);
 }
 let t=(u,v)=>Math.max(0,a[u]+a[v]-m);
 let global=Array(n).fill(null),visited=Array(n).fill(false);
 function root(v,p){
  visited[v]=true;
  let local=new Map(),z=Array(m).fill(false);
  for(let c=0;c<a[v];c++)z[c]=true;
  local.set(v,z);
  let off=0;
  if(adj[v].reduce((b,u)=>b+t(u,v),0)>k[v]*a[v])throw Error("local necessity");
  for(let u of adj[v]){
   let x=Array(m).fill(false),over=t(u,v);
   for(let j=0;j<over;j++)x[(off+j)%a[v]]=true;
   off+=over;
   for(let j=0;j<a[u]-over;j++)x[a[v]+j]=true;
   local.set(u,x);
  }
  let map=Array.from({length:m},(_,j)=>j);
  if(p>=0){
   let lhs=Array.from({length:4},()=>[]),rhs=Array.from({length:4},()=>[]);
   for(let c=0;c<m;c++){
    lhs[2*Number(local.get(p)[c])+Number(local.get(v)[c])].push(c);
    rhs[2*Number(global[p][c])+Number(global[v][c])].push(c);
   }
   for(let q=0;q<4;q++){
    if(lhs[q].length!==rhs[q].length)throw Error("separator");cells++;
    for(let j=0;j<lhs[q].length;j++)map[lhs[q][j]]=rhs[q][j];
   }
  }
  for(let [u,x] of local){
   let arr=Array(m).fill(false);
   for(let c=0;c<m;c++)arr[map[c]]=x[c];
   if(global[u]!==null&&arr.some((b,c)=>b!==global[u][c]))throw Error("glue");
   global[u]=arr;
  }
  bags++;
  for(let u of adj[v])if(u!==p)root(u,v);
 }
 for(let v=0;v<n;v++)if(!visited[v])root(v,-1);
 for(let v=0;v<n;v++)if(global[v].reduce((s,b)=>s+Number(b),0)!==a[v])throw Error("marginal");
 for(let c=0;c<m;c++){
  for(let v=0;v<n;v++)if(global[v][c]&&adj[v].reduce((s,u)=>s+Number(global[u][c]),0)>k[v])throw Error("degree");
  classes++;
 }
 forests++;
}
return {cases,scan,stars,forests,bags,classes,cells};
}
console.log(main());

