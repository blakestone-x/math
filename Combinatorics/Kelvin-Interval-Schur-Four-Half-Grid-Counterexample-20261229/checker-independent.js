'use strict';
function search(lo,hi,initial,onSolution,stop=false){
 const A=new Int8Array(hi+1).fill(-1),S=Array.from({length:4},()=>[]),degree=new Int16Array(hi+1);
 let nodes=0,dead=0,forced=0,leaves=0;
 for(let x=lo;x<=hi;x++)for(let y=x;x+y<=hi;y++){
  degree[x]++;if(y!==x)degree[y]++;degree[x+y]++;
 }
 function push(v,c){if(A[v]!==-1)throw Error('assigned');A[v]=c;S[c].push(v);}
 function pop(v,c){if(S[c].pop()!==v)throw Error('stack');A[v]=-1;}
 for(const [v,c] of initial)push(v,c);
 function dfs(){
  nodes++;
  const D=new Uint8Array(hi+1).fill(15);
  function forbid(v,c){if(v<lo||v>hi)return true;if(A[v]===c)return false;D[v]&=~(1<<c);return true;}
  for(let c=0;c<4;c++){
   const Z=S[c];
   for(let i=0;i<Z.length;i++){
    const x=Z[i];if(x%2===0&&!forbid(x/2,c)){dead++;return false;}
    for(let j=i;j<Z.length;j++){
     const y=Z[j];
     if(!forbid(x+y,c)||!forbid(Math.abs(x-y),c)){dead++;return false;}
    }
   }
  }
  let w=-1,best=5,bd=-1;
  const bits=[0,1,1,2,1,2,2,3,1,2,2,3,2,3,3,4];
  for(let v=lo;v<=hi;v++)if(A[v]===-1){
    const k=bits[D[v]];if(!k){dead++;return false;}
    if(k<best||(k===best&&degree[v]>bd)){w=v;best=k;bd=degree[v];}
  }
  if(w===-1){
   for(let x=lo;x<=hi;x++)for(let y=x;x+y<=hi;y++)if(A[x]===A[y]&&A[y]===A[x+y])throw Error('invalid leaf');
   leaves++;onSolution(Array.from(A.slice(lo)));return stop;
  }
  if(best===1)forced++;
  let unseen=false;
  for(let c=0;c<4;c++)if(D[w]&(1<<c)){
   if(S[c].length===0){if(unseen)continue;unseen=true;}
   push(w,c);const done=dfs();pop(w,c);if(done)return true;
  }
  return false;
 }
 dfs();return {nodes,dead,forced,leaves};
}
let reps=[],canon=new Set();
const base=search(1,44,[],a=>{
 let d=new Map(),next=0;const k=a.map(c=>{if(!d.has(c))d.set(c,next++);return d.get(c);}).join('');
 if(canon.has(k))throw Error('duplicate');canon.add(k);reps.push(a);
});
let ext={nodes:0,dead:0,forced:0,leaves:0};
for(const a of reps){const r=search(2,88,a.map((c,i)=>[2*(i+1),c]),()=>{throw Error('counterexample to theorem')},true);for(const k of Object.keys(ext))ext[k]+=r[k];}
console.log(JSON.stringify({representatives:reps.length,base,extension:ext}));

