// Exact integer diagnostic for the degree-fiber universality theorem.
// No dependencies, no floating arithmetic, no random search.
'use strict';
const assert=(t,s='assertion')=>{if(!t)throw Error(s);};
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b];}return a;}
function subsets(n,k,fn,start=0,S=[]){if(k===0){fn(S);return;}for(let e=start;e<=n-k;e++){S.push(e);subsets(n,k-1,fn,e+1,S);S.pop();}}
function kernel(A,n){
 let R=A.map(row=>row.map(BigInt)),piv=[],s=0;
 for(let e=0;e<n&&s<R.length;e++){
  let t=s;while(t<R.length&&R[t][e]===0n)t++;if(t===R.length)continue;
  [R[s],R[t]]=[R[t],R[s]];
  for(let i=0;i<R.length;i++)if(i!==s&&R[i][e]!==0n){
   let a=R[s][e],b=R[i][e];R[i]=R[i].map((x,j)=>a*x-b*R[s][j]);let div=R[i].reduce(gcd,0n);if(div>1n)R[i]=R[i].map(x=>x/div);
  }
  piv.push(e);s++;
 }
 let D=1n;for(let i=0;i<s;i++)D*=abs(R[i][piv[i]]);
 let Z=[];
 for(let e=0;e<n;e++)if(!piv.includes(e)){
  let z=Array(n).fill(0n);z[e]=D;
  for(let i=0;i<s;i++)z[piv[i]]=-(D/R[i][piv[i]])*R[i][e];
  assert(A.every(row=>row.reduce((t,x,j)=>t+BigInt(x)*z[j],0n)===0n),'kernel');Z.push(z);
 }
 return Z;
}
let stats={cases:0,sets:0,transversals:0,solutions:0,metricPairs:0};
function test(k,M,F,p){
 let d=k-1,occ=Array.from({length:p},()=>[]),idx=F.map((C,c)=>C.map(i=>{let j=occ[i].length;occ[i].push(c);return j;})),N=occ.map(o=>M*o.length),off=[0];
 for(let i=0;i<p;i++)off.push(off[i]+2*N[i]);let V=off[p],E=[],part=[],b=[],stars=Array(V).fill(0n);
 const L=(i,s)=>off[i]+s,R=(i,s)=>off[i]+N[i]+s;
 function add(A,h,c){let e=E.length;E.push(A);part.push(h);b.push(c);for(const v of A)stars[v]|=1n<<BigInt(e);}
 for(let i=0;i<p;i++)for(let s=0;s<N[i];s++)for(let h=0;h<d;h++)add([L(i,s),R(i,(s+h)%N[i])],h,1);
 for(let c=0;c<F.length;c++)for(let q=0;q<M;q++){
  add(F[c].map((i,j)=>L(i,q*occ[i].length+idx[c][j])),d,1);
  add(F[c].map((i,j)=>R(i,q*occ[i].length+idx[c][j])),d,2);
 }
 let n=E.length;assert(n===(3*k-1)*M*F.length);
 let A=Array.from({length:V},(_,v)=>E.map(e=>e.includes(v)?1:0));assert(A.every(row=>row.reduce((s,x)=>s+x,0)===k));
 let Z=kernel(A,n),U=Z.flat().reduce((a,b)=>a>abs(b)?a:abs(b),0n),base=BigInt(k)*U+2n,w=Array(n).fill(0n),pow=1n;
 for(const z of Z){for(let e=0;e<n;e++)w[e]+=pow*z[e];pow*=base;}
 assert(new Set(w.map(String)).size===n,'distinct weights');assert(w.reduce((s,x,e)=>s+BigInt(b[e])*x,0n)===0n,'fractional target');
 let starSet=new Set(stars.map(String)),zero=0,zPart=0,dg=[...b],dp=[...b];assert(starSet.size===V);
 subsets(n,k,S=>{let t=S.reduce((s,e)=>s+w[e],0n),mask=S.reduce((s,e)=>s|(1n<<BigInt(e)),0n),trans=new Set(S.map(e=>part[e])).size===k;assert((t===0n)===starSet.has(String(mask)),'zero support');if(t===0n){zero++;if(trans)zPart++;}if(t>0n)for(let e of S){dg[e]++;if(trans)dp[e]++;}stats.sets++;if(trans)stats.transversals++;});
 assert(zero===V&&zPart===V);assert(new Set(dg).size===n,'distinct degrees');
 for(let h=0;h<k;h++){let D=dp.filter((x,e)=>part[e]===h);assert(new Set(D).size===D.length,'distinct part degrees');}
 const want=[];
 for(let S=0;S<(1<<p);S++)if(F.every(C=>C.reduce((s,i)=>s+((S>>i)&1),0)===1))want.push(S);
 let got=[];
 function solve(x){
  let changed=true;
  while(changed){changed=false;for(let e=0;e<n;e++){
   let sum=0,free=[];for(const v of E[e])if(x[v]<0)free.push(v);else sum+=x[v];
   if(sum>b[e]||sum+free.length<b[e])return;
   if(free.length&&(sum===b[e]||sum+free.length===b[e])){for(const v of free)x[v]=sum===b[e]?0:1;changed=true;}
  }}
  let v=x.indexOf(-1);if(v>=0){let y=x.slice();y[v]=0;solve(y);x[v]=1;solve(x);return;}
  let s=0;for(let i=0;i<p;i++){s|=x[L(i,0)]<<i;for(let j=0;j<N[i];j++)assert(x[L(i,j)]===((s>>i)&1)&&x[R(i,j)]===1-((s>>i)&1),'core bits');}
  got.push([s,x]);stats.solutions++;
 }
 solve(Array(V).fill(-1));assert(got.map(z=>z[0]).sort((a,b)=>a-b).join(',')===want.join(','),'exact residual count');
 for(const[s,x]of got)for(const[t,y]of got){let del=x.filter((v,i)=>v&&!y[i]).length,target=N.reduce((u,n,i)=>u+((((s^t)>>i)&1)?n:0),0);assert(del===target,'metric');stats.metricPairs++;}
 stats.cases++;
}
test(3,4,[[0,1,2]],3);
test(3,4,[[0,1,2],[0,1,3],[2,3,4]],5);
test(3,4,[[0,1,2],[0,1,3],[0,2,3],[1,2,3]],4);
test(3,5,[[0,1,2],[0,3,4]],5);
test(4,5,[[0,1,2]],3);
console.log('PASS',JSON.stringify(stats));