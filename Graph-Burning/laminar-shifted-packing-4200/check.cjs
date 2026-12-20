'use strict';
const shape=[[[0,1],2],[3,4]];
const masks=(n,r)=>{
 const out=[];
 if(r<0||r>n)return out;
 function go(i,c,T){if(c===0){out.push(T);return;}for(let j=i;j<=n-c;j++)go(j+1,c-1,T.concat(j));}
 go(0,r,[]);return out;
};
function branches(r,D,n){
 if(r===0)return [[]];
 const out=[];
 function f(a,k,sum){out.push(Array(r-a.length).fill(0).concat(a).map((e,i)=>i+e));
 if(a.length<r)for(let b=k;b<=Math.min(D-sum,n-r);b++)f(a.concat(b),b,sum+b);}
 f([],1,0);return out;
}
function rankRuns(r){
 const out=[];
 for (const v of r) if (out.length&&out.at(-1)[1]+1===v)out.at(-1)[1]=v;else out.push([v,v]);
 return out;
}
function eq(a,b,msg){if(a!==b)throw Error(msg+': '+a+' != '+b);}
const ids=T=>Number.isInteger(T)?[T]:T.flatMap(ids);
function run(n,holes,D,q,t) {
 const A=Array.from({length:n},(_,j)=>j+1).filter(j=>!holes.includes(j));
 const m=A.length,K=[1+q,2-q,1,1,m-5],root=A.map((_,i)=>i+1);
 const getV=r=>A[r-1], T=x=>x*(x+1)/2;
 function checkedOriginalPrefix(r) {
  if(!r)return 0;
  let permits=[];
  for(let j=0;j<=holes.length;j++){
    const u=r+j;
    if((holes[j-1]??0)<u&&u<(holes[j]??n+1))
      permits.push(T(u)-holes.slice(0,j).reduce((s,x)=>x+s,0));
  }
  eq(permits.length,1,'unique original prefix');eq(permits[0],A.slice(0,r).reduce((s,x)=>s+x,0),'original prefix');
  guards++;return permits[0];
 }
 function locate(rs,ord) {
  if(ord<=0)throw Error('rank 0');
  for(const [lo,hi] of rs){const size=hi-lo+1;if(ord<=size)return lo+ord-1;ord-=size;}
  throw Error('rank not located');
 }
 const mass=(s,k)=>(2n*t-1n)*BigInt(k)+2n*BigInt(s);
 const sumB=P=>P.reduce((a,b)=>a+getV(b),0);
 const sumVia=P=>rankRuns(P).reduce((s,[lo,hi])=>s+checkedOriginalPrefix(hi)-checkedOriginalPrefix(lo-1),0);
 const signatures=new Set();
 function brute(i,left,alloc) {
  if(i===K.length){
   function ok(T){
    if(Number.isInteger(T)||ids(T).length===2)return true;
    const lo=ids(T[0]).flatMap(j=>alloc[j]).sort((a,b)=>a-b);
    const pool=ids(T).flatMap(j=>alloc[j]).sort((a,b)=>a-b);
    return sumB(lo)-sumB(pool.slice(0,lo.length))<=D&&ok(T[0])&&ok(T[1]);
   }
   if(ok(shape))signatures.add(alloc.map(P=>mass(sumB(P),P.length)).join(','));
   full++;return;
  }
  for(const J of masks(left.length,K[i])) {
    const z=new Set(J);
    brute(i+1,left.filter((_,j)=>!z.has(j)),alloc.concat([J.map(j=>left[j])]));
  }
 }
 function solver(T,P,depth) {
  eq(sumVia(P),sumB(P),'node/rank representation sum');pools++;
  if(P.length&&!Number.isInteger(T)){
   const h=(getV(P.at(-1))-getV(P[0])+1)-P.length;
   if(h>holes.length+2*depth*D)throw Error('hull bound');
  }
  if(Number.isInteger(T)){eq(P.length,K[T],'singleton count');return [[mass(sumVia(P),P.length)]];}
  const k=ids(T[0]).reduce((a,i)=>a+K[i],0), threshold=ids(T).length===2?2048*Math.max(holes.length+2*D*K.length,2)**2-1:D;
  const rs=rankRuns(P), base=sumVia(P.slice(0,k)),out=[];
  // The finite pools all have span below the central cutoff, so only tail branches apply.
  for(const J of branches(k,Math.min(threshold,P.length*P.length),P.length)){
    const Q=J.map(j=>locate(rs,j+1)), z=new Set(Q),R=P.filter(v=>!z.has(v));
    if(sumVia(Q)-base>threshold) continue;
    if(ids(T).length!==2) internal++;
    for(const a of solver(T[0],Q,depth+1))for(const b of solver(T[1],R,depth+1))out.push(a.concat(b));
  }
  return out;
 }
 brute(0,root,[]);
 const actual=new Set(solver(shape,root,0).map(v=>v.join(',')));
 eq(actual.size,signatures.size,'signature count');
 for(const x of actual)if(!signatures.has(x))throw Error('membership difference');
 return actual.size;
}
let full=0,pools=0,guards=0,internal=0,trials=0,feasible=0;
for(let n=6;n<=9;n++)for(const holes of [[],[2],[n-1],[2,n-1]]) {
 if(n-holes.length<5)continue;
 for(let q=0;q<=1;q++)for(let D=0;D<=3;D++){
  trials++;
  feasible+=run(n,holes,D,q,trials%2?0n:10n**70n+BigInt(trials));
 }
}
console.log({trials,completeBruteAssignments:full,reachedSignatures:feasible,rankPrefixGuards:guards,constructedNodePools:pools,passingInternalSplits:internal});
