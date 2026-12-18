const T=[[0,0,1],[0,1,1],[1,0,1],[1,1,-1]];
const S=[[0,0,1],[2,0,1],[2,1,-1],[1,1,1]]; // rows s0,s4,s2 and cols s1,s3
function* comp(n,k){if(k===1){yield [n];return;}for(let i=0;i<=n;i++)for(const a of comp(n-i,k-1))yield [i,...a];}
function* words(ids,a,n,w=[]){if(!n){yield w;return;}for(const i of ids)if(a[i]){a[i]--;yield* words(ids,a,n-1,[...w,i]);a[i]++;}}
function cores(n,E){const R=Math.max(...E.map(x=>x[0]))+1,C=Math.max(...E.map(x=>x[1]))+1;
 const labels=[...Array.from({length:C},(_,j)=>E.map((e,i)=>e[1]===j?i:-1).filter(i=>i>=0)),
  ...Array.from({length:R},(_,j)=>E.map((e,i)=>e[0]===j?i:-1).filter(i=>i>=0))];
 const out=[];for(const a of comp(n,E.length)){const ws=labels.map(v=>[...words(v,a,v.reduce((s,i)=>s+a[i],0))]);
 function run(j,w){if(j<ws.length){for(const x of ws[j])run(j+1,[...w,x]);return;}
 const x=E.map(()=>[]),y=E.map(()=>[]);let p=0,q=0;
 for(const v of w.slice(0,C))for(const i of v)x[i].push(p++);
 for(const v of w.slice(C))for(const i of v)y[i].push(q++);
 let pi=[];for(let i=0;i<E.length;i++)for(let k=0;k<a[i];k++)pi[x[i][k]]=y[i][E[i][2]>0?k:a[i]-1-k];
 out.push([pi,w.slice(0,C).map(v=>v.length),w.slice(C).map(v=>v.length)]);}
 run(0,[]);}return out;}
function xy(order,width){const off=[[],[]];let at=0;for(const [group,strip] of order){const s=width[group].slice(0,strip).reduce((a,b)=>a+b,0);
 for(let j=0;j<width[group][strip];j++)off[group][s+j]=at++;}return off;}
const rows=[[1,0],[0,0],[1,1],[1,2],[0,1]];
const cols=[[1,0],[0,0],[0,1],[1,1]];
const max=7;
const A=Array.from({length:max+1},(_,i)=>cores(i,T)), B=Array.from({length:max+1},(_,i)=>cores(i,S));
for(let n=0;n<=max;n++){
 if(B[n].length!==(3**(n+1)-1)/2)throw Error("source series");
 const target=new Set(A[n].map(x=>x[0].join(','))), full=new Set();
 let mark=0;
 for(let i=0;i<=n;i++)for(const a of A[i])for(const b of B[n-i]){
 const X=xy(cols,[a[1],b[1]]),Y=xy(rows,[a[2],b[2]]),p=[];
 for(const [j,d] of [a,b].entries())for(let f=0;f<d[0].length;f++)p[X[j][f]]=Y[j][d[0][f]];
 const k=p.join(',');if(!target.has(k))throw Error("not in retained template");full.add(k);mark++;}
 if(full.size!==target.size)throw Error("missing outputs");
 console.log(n,A[n].length,B[n].length,mark,full.size);
}