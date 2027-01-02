// Exact q=2,3 Sp4 projective enumeration and all-downset Hall min-cut.
// Run: node check_small.js
const result=(()=>{
function vlist(q){const v=[];for(let i=0;i<q**4;i++){let x=i,w=[];for(let k=0;k<4;k++){w.push(x%q);x=Math.floor(x/q);}v.push(w);}return v;}
function pair(a,b,q){return ((a[0]*b[1]-a[1]*b[0]+a[2]*b[3]-a[3]*b[2])%q+q)%q;}
function mul(A,B,q){let C=new Array(16).fill(0);for(let i=0;i<4;i++)for(let k=0;k<4;k++)if(A[4*i+k])for(let j=0;j<4;j++)C[4*i+j]+=A[4*i+k]*B[4*k+j];return C.map(x=>x%q);}
const I=[1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1];
function pow(A,n,q){let R=I;while(n){if(n&1)R=mul(R,A,q);n>>=1;if(n)A=mul(A,A,q);}return R;}
function projId(A,q){let s=A[0];if(s!==1&&s!==q-1)return false;for(let i=0;i<4;i++)for(let j=0;j<4;j++)if(A[4*i+j]!== (i===j?s:0))return false;return true;}
function order(A,N,q){let n=N;for(let p of [2,3,5])while(n%p===0&&projId(pow(A,n/p,q),q))n/=p;return n;}
function phi(n){let r=n;for(let p of [2,3,5])if(n%p===0)r=r/p*(p-1);return r;}
function hall(N,counts){const ds=[];for(let d=1;d<=N;d++)if(N%d===0)ds.push(d);const n=ds.length,s=n,t=n+1,g=Array.from({length:n+2},()=>[]);function edge(a,b,c){const x={b,c,rev:g[b].length},y={b:a,c:0,rev:g[a].length};g[a].push(x);g[b].push(y);}let plus=0;for(let i=0;i<n;i++){let w=phi(ds[i])-(counts[ds[i]]||0);if(w>0){plus+=w;edge(s,i,w);}if(w<0)edge(i,t,-w);for(let p of [2,3,5])if(ds[i]%p===0)edge(i,ds.indexOf(ds[i]/p),N+1);}
let flow=0;for(;;){let lev=Array(n+2).fill(-1),Q=[s];lev[s]=0;for(let i=0;i<Q.length;i++){let x=Q[i];for(let e of g[x])if(e.c>0&&lev[e.b]<0){lev[e.b]=lev[x]+1;Q.push(e.b);}}if(lev[t]<0)break;let it=Array(n+2).fill(0);function dfs(x,f){if(x===t)return f;for(;it[x]<g[x].length;it[x]++){let e=g[x][it[x]];if(e.c>0&&lev[e.b]===lev[x]+1){let y=dfs(e.b,Math.min(f,e.c));if(y){e.c-=y;g[e.b][e.rev].c+=y;return y;}}}return 0;}for(;;){let f=dfs(s,N+1);if(!f)break;flow+=f;}}return {divisors:n,positiveWeight:plus,maximumViolation:plus-flow};}
function enumerate(q){const vs=vlist(q),center=q===2?1:2,N=q**4*(q*q-1)*(q**4-1)/center;let count={},seen=0;for(const a of vs.slice(1))for(const b of vs)if(pair(a,b,q)===1){const cands=vs.filter(x=>pair(a,x,q)===0&&pair(b,x,q)===0);for(const c of cands.slice(1))for(const d of cands)if(pair(c,d,q)===1){let A=[];for(let i=0;i<4;i++)A.push(a[i],b[i],c[i],d[i]);let o=order(A,N,q);if(!projId(pow(A,o,q),q))throw Error('order failure');count[o]=(count[o]||0)+1;seen++;}}
if(seen!==N*center)throw Error('wrong matrix count '+seen);for(let o in count){if(count[o]%center)throw Error('center count'); count[o]/=center;}const result=hall(N,count);if(result.maximumViolation!==0)throw Error('Hall fails');return {q,N,matrices:seen,orderCounts:count,...result};}
return [enumerate(2),enumerate(3)];
})();
console.log(JSON.stringify(result,null,2));

