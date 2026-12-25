// Exact finite regression of forest interval regularity cone compression.
const det=(a,b)=>a[0]*b[1]-a[1]*b[0];
const dot=(a,b)=>a[0]*b[0]+a[1]*b[1];
const z=a=>a[0]===0n&&a[1]===0n;
const sgn=x=>x>0n?1:x<0n?-1:0;
function inPos(w,S){
 if(z(w)){
  if(S.some(z))return true;
  for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++){
   if(det(S[i],S[j])===0n&&dot(S[i],S[j])<0n)return true;
   for(let k=j+1;k<S.length;k++){
    let a=det(S[j],S[k]),b=det(S[k],S[i]),c=det(S[i],S[j]);
    if((a||b||c)&&((a>=0n&&b>=0n&&c>=0n)||(a<=0n&&b<=0n&&c<=0n)))return true;
   }
  }
  return false;
 }
 for(let v of S)if(det(w,v)===0n&&dot(w,v)>0n)return true;
 for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++){
  let d=det(S[i],S[j]);if(d===0n)continue;
  let a=det(w,S[j]),b=det(S[i],w);
  if(a*d>=0n&&b*d>=0n)return true;
 }
 return false;
}
function comp(V){
 let S=[];
 for(let v of V){
  if(inPos(v,S))continue;
  S.push(v);
  if(S.length<=4)continue;
  let ok=false;
  for(let i=0;i<5;i++){let T=S.filter((_,j)=>j!==i);if(inPos(S[i],T)){S=T;ok=true;break}}
  if(!ok)throw Error('compression fails');
 }
 return S;
}
function pairs(di,edges,n){
 let adj=Array.from({length:n},()=>[]);
 for(let [u,v,b,c] of edges){adj[u].push([v,b,c]);adj[v].push([u,c,b])}
 let vis=new Set(),all=[];
 function dfs(v,p){
  vis.add(v);let W=[[1n,0n]];
  for(let [u,b,c] of adj[v])if(u!==p){
   let H=dfs(u,v),Y=[];
   for(let [P,S] of W)for(let [D,Q] of H)for(let B of b)for(let C of c)Y.push([P*D,S*D+B*C*P*Q]);
   W=comp(Y);
  }
  return comp(W.flatMap(([P,S])=>di[v].map(a=>[a*P-S,P])));
 }
 for(let r=0;r<n;r++)if(!vis.has(r))all.push(dfs(r,-1));
 return all;
}
function regular(di,edges,n){return pairs(di,edges,n).every(S=>S.every(v=>v[0]>0n)||S.every(v=>v[0]<0n))}
function determinant(A){
 let n=A.length;
 if(!n)return 1n;
 let B=A.map(r=>r.slice()),s=1n,prev=1n;
 for(let i=0;i<n-1;i++){
  if(B[i][i]===0n){let k=i+1;while(k<n&&B[k][i]===0n)k++;if(k===n)return 0n;[B[i],B[k]]=[B[k],B[i]];s=-s}
  let p=B[i][i];
  for(let j=i+1;j<n;j++)for(let k=i+1;k<n;k++)B[j][k]=(B[j][k]*p-B[j][i]*B[i][k])/prev;
  for(let j=i+1;j<n;j++)B[j][i]=0n;
  prev=p;
 }
 return s*B[n-1][n-1];
}
let seed=8329342;const rnd=d=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%d;
const interval=()=>{let a=BigInt(rnd(11)-5),b=BigInt(rnd(6));return[a,a+b]};
let checked=0,vertices=0;
for(let n=1;n<=7;n++)for(let z=0;z<40;z++){
 let di=Array.from({length:n},interval),E=[];
 for(let v=1;v<n;v++)if(rnd(4)!==0)E.push([rnd(v),v,interval(),interval()]);
 let vals=di.map((x,i)=>[i,i,x]);for(let [u,v,b,c] of E)vals.push([u,v,b],[v,u,c]);
 let sg=new Set(),A=Array.from({length:n},()=>Array(n).fill(0n));
 for(let m=0;m<2**vals.length;m++){
  vals.forEach(([i,j,x],k)=>A[i][j]=x[(m>>k)&1]);let d=determinant(A);sg.add(sgn(d));vertices++;
  if(sg.has(0)||sg.size>1)break;
 }
 let brute=!sg.has(0)&&sg.size===1;
 if(regular(di,E,n)!==brute)throw Error('mismatch '+n+' '+z);
 checked++;
}
console.log('PASS',checked,'forest interval families,',vertices,'endpoint determinants');
