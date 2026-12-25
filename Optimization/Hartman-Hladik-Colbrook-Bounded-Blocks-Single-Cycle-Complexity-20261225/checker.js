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

let seed=932841761;
const rnd=d=>Math.floor((seed=(Math.imul(seed,1664525)+1013904223)>>>0)/4294967296*d);
const intv=()=>{const a=BigInt(rnd(9)-4);return rnd(4)===0?[a,a+BigInt(rnd(3)+1)]:[a]};
function permutations(n) {
 const out=[];function rec(p,used,sign){if(p.length===n){out.push([p,sign]);return}
 for(let j=0;j<n;j++)if(!(used&(1<<j))){
 let inv=p.filter(k=>k>j).length;rec([...p,j],used|(1<<j),inv%2?-sign:sign);
 }}rec([],0,1n);return out;
}
function product(lists,f,i=0,items=[]){if(i===lists.length)return f(items);for(const x of lists[i])product(lists,f,i+1,[...items,x])}
function blockDP(di,blocks){
 let byParent=Array.from({length:di.length},()=>[]);for(const B of blocks)byParent[B.v[0]].push(B);
 function dfs(v){
 let W=[[1n,0n]];
 for(const B of byParent[v]){
 let l=B.v.length,perms=permutations(l),sub=B.v.slice(1).map(dfs),actual=[];
 product([...sub,...B.e.map(x=>x[2])],xs=>{
 let M=Array.from({length:l},()=>Array(l).fill(0n));B.e.forEach(([i,j],k)=>M[i][j]=xs[l-1+k]);
 let P=0n,R=0n;
 for(const [p,s] of perms){
  let c=s;
  for(let i=1;i<l;i++)c*=p[i]===i?xs[i-1][0]:xs[i-1][1]*M[i][p[i]];
  if(p[0]===0)P+=c;else R-=c*M[0][p[0]];
 }
 actual.push([P,R]);
 });
 const Y=comp(actual),Z=[];for(const [P,R] of W)for(const [Q,S] of Y)Z.push([P*Q,R*Q+P*S]);W=comp(Z);
 }
 return comp(W.flatMap(([P,R])=>di[v].map(a=>[a*P-R,P])));
 }
 let S=dfs(0);return S.every(x=>x[0]>0n)||S.every(x=>x[0]<0n);
}
let cases=0,count=0;
for(let k=0;k<300;k++){
 let n=1,blocks=[];
 let target=3+rnd(7);
 while(n<target){
  let len=Math.min(2+rnd(3),target-n+1),v=[rnd(n)];
  for(let i=1;i<len;i++)v.push(n++);
  let e=[];for(let i=0;i<len;i++)for(let j=i+1;j<len;j++){
   if(len===4 && j-i===2 && rnd(2)===0)continue;
   e.push([i,j,intv()],[j,i,intv()]);
  }blocks.push({v,e});
 }
 let di=Array.from({length:n},intv),A=Array.from({length:n},()=>Array(n).fill(0n)),vars=[];
 for(let i=0;i<n;i++)vars.push([i,i,di[i]]);
 for(let B of blocks)for(let [i,j,e] of B.e)vars.push([B.v[i],B.v[j],e]);
 let sign=null,ok=true;
 product(vars.map(x=>x[2]),xs=>{
  if(!ok)return;
  vars.forEach(([i,j],k)=>A[i][j]=xs[k]);let d=sgn(determinant(A));count++;
  if(!d||(sign!==null&&d!==sign))ok=false;else sign=d;
 });
 if(blockDP(di,blocks)!==ok)throw Error("mismatch "+k);
 cases++;
}
console.log("PASS",cases,"block forests,",count,"endpoint determinants");

function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a}
function rat(a,b=1n){if(!b)throw Error("zero denom");if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
function add(a,b){return rat(a[0]*b[1]+b[0]*a[1],a[1]*b[1])}
function mul(a,b){return rat(a[0]*b[0],a[1]*b[1])}
function neg(a){return[-a[0],a[1]]}
function div(a,b){return rat(a[0]*b[1],a[1]*b[0])}
function sub(a,b){return add(a,neg(b))}
function rdet(A){let d=1n;const B=A.map(r=>{let l=1n;for(let x of r)l=l/gcd(l,x[1])*x[1];d*=l;return r.map(x=>x[0]*(l/x[1]))});return rat(determinant(B),d)}
function zero(){return rat(0n)}
function eq(a,b){return a[0]===b[0]&&a[1]===b[1]}
function positive(a){return a[0]>0n}
function cycleCase(weights){
 const m=weights.length,W=weights.reduce((s,w)=>s+BigInt(w),0n),d=rat(1n,10n*W*W),one=rat(1n),tau=sub(one,mul(rat(1n,2n),mul(d,d)));
 const rot=weights.map(w=>{let x=mul(d,rat(BigInt(w))),x2=mul(x,x),c=div(sub(one,x2),add(one,x2)),s=div(mul(rat(2n),x),add(one,x2));return [[s,neg(c)],[neg(div(s,c)),neg(div(one,c))]]});
 const n=4*m-2;
 function get(q){
  let steps=[];for(let i=0;i<m;i++){steps.push(...rot[i]);if(i<m-1)steps.push([zero(),rat(BigInt(q[i]))],[zero(),rat(-1n)])}
  let A=Array.from({length:n},()=>Array.from({length:n},zero));
  for(let j=0;j<n;j++){A[j][j]=steps[j][0];if(j>0)A[j][j-1]=steps[j][1];if(j<n-1)A[j][j+1]=one}
  let T=rdet(A);A[n-1][0]=tau;let M=rdet(A);
  if(!eq(M,sub(T,tau)))throw Error("corner determinant equality");
  return M;
 }
 if(positive(get(Array(m-1).fill(0))))throw Error("positive center");
 if(positive(get(Array(m-1).fill(-1))))throw Error("known low endpoint");
 let yes=false;for(let j=0;j<2**m;j++){let s=weights.reduce((v,w,i)=>v+((j>>i&1)?w:-w),0);if(s===0)yes=true}
 let hasPos=false;
 for(let j=0;j<2**(m-1);j++){let v=get(Array.from({length:m-1},(_,i)=>(j>>i&1)?1:-1));if(v[0]===0n)throw Error("unexpected zero endpoint");if(positive(v))hasPos=true}
 if(yes!==hasPos)throw Error("partition reduction failure");
}
let cycles=0;
for(let i=0;i<90;i++){cycleCase(Array.from({length:2+rnd(4)},()=>1+rnd(20)));cycles++}
console.log("PASS",cycles,"exact rational cycle/partition reductions, including nonsingular centers and strict endpoints");
