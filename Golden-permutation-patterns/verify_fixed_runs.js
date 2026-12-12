"use strict";
// Count distinct rank patterns in a permutation with contiguous increasing blocks.
// Intended to illustrate the fixed-block polynomial proof (not tuned for large t).
function runProfile(q) {
 const n=q.length,color=new Int32Array(n+1);
 let t=0;for(let i=0;i<n;i++){if(!i||q[i]<q[i-1])t++;color[q[i]]=t;}
 const next=Array.from({length:n+1},()=>new Int32Array(t+1).fill(n+1));
 for(let p=n-1;p>=0;p--){next[p].set(next[p+1]);next[p][color[p+1]]=p+1;}
 const h=Array(n).fill(0n);
 for(let r=1;r<=t;r++){
  const groups=[];
  function f(g,m){if(g.length===r-1){groups.push([0,...g,t]);return;}
   for(let b=m;b<t;b++)f(g.concat(b),b+1);}
  f([],1);
  const keyLast=z=>z.join(",");
  const arrayKey=M=>[...M.entries()].sort((a,b)=>a[0].localeCompare(b[0])).map(([a,b])=>a+"@"+b).join(";");
  function joinKey(seen,desc,M){return [seen,desc,arrayKey(M)].join("|");}
  const zero=new Map(groups.map((_,j)=>[keyLast([j,...Array(r).fill(0)]),0]));
  let curr=new Map([[joinKey(0,0,zero),{M:zero,seen:0,desc:0,total:1n}]]);
  for(let length=1;length<=n&&curr.size;length++){
   const subsequent=new Map();
   for(const {M,seen,desc,total} of curr.values()){
    for(let s=0;s<r;s++){
     const K=new Map(),w=seen|1<<s,d=desc|((seen&(2<<s))?1<<s:0);
     for(const [state,i] of M){
      const [g,...last]=state.split(",").map(Number),part=groups[g];
      for(let b=Math.max(part[s]+1,last[s]);b<=part[s+1];b++){
       const j=next[i][b];if(j>n)continue;
       const row=last.slice();row[s]=b;const z=keyLast([g,...row]);
       if(!K.has(z)||K.get(z)>j)K.set(z,j);
      }
     }
     if(!K.size)continue;
     const k=joinKey(w,d,K);
     if(subsequent.has(k))subsequent.get(k).total+=total;
     else subsequent.set(k,{M:K,seen:w,desc:d,total});
    }
   }
   for(const {seen,desc,total} of subsequent.values())if(seen===(1<<r)-1&&desc===(1<<(r-1))-1)h[length-1]+=total;
   curr=subsequent;
  }
 }
 return h;
}
function literal(q){const a=Array.from({length:q.length},()=>new Set());for(let s=1;s<2**q.length;s++){const w=q.filter((x,i)=>s&(1<<i)),v=w.slice().sort((a,b)=>a-b);a[w.length-1].add(w.map(x=>v.indexOf(x)).join());}return a.map(x=>BigInt(x.size));}
let ct=0;
function perm(a,r){if(r.length){for(const v of r)perm(a.concat(v),r.filter(x=>x!==v));return;}
 if(String(runProfile(a))!==String(literal(a)))throw Error("profile mismatch: "+a);
 ct++;
}
for(let n=1;n<=6;n++)perm([],Array.from({length:n},(_,i)=>i+1));
console.log("literal profiles checked",ct);
