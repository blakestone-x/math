// Exact generic exchange-tree family and shadow checks. Node.js, no dependencies.
// Expected: 59,716 subsets checked, 9 parameter cases, all matching.
"use strict";
function pop(x){let c=0;for(;x;x&=x-1)c++;return c}
function fall(n,r){let a=1n;for(let i=0;i<r;i++)a*=BigInt(n-i);return a}
let count=0, tests=0;
for(let k=2;k<=4;k++){
  let V=[];
  for(let x=0;x<(1<<(2*k-1));x++)if(pop(x)===k)V.push(x);
  for(let l=1;l<=k;l++){
    let generic=0,connected=0;
    function rec(A,start){
      if(A.length<l){
        for(let i=start;i<=V.length-(l-A.length);i++)rec([...A,V[i]],i+1);
        return;
      }
      count++;
      let adj=Array.from({length:l},()=>[]),used=0,distinct=true,edges=0;
      for(let i=0;i<l;i++)for(let j=i+1;j<l;j++){
        let x=A[i]^A[j];
        if(pop(x)===2){adj[i].push(j);adj[j].push(i);edges++;
          if(used&x)distinct=false;used|=x;}
      }
      let seen=new Set([0]),q=[0];
      while(q.length)for(let j of adj[q.pop()])if(!seen.has(j)){seen.add(j);q.push(j)}
      if(seen.size!==l)return;
      connected++;
      if(edges===l-1&&distinct){
        generic++;
        let N=new Set();
        for(let a of A)for(let x=a;x;x&=x-1)N.add(a-(x&-x));
        if(N.size!==l*k-l+1)throw Error("shadow size mismatch");
      }
    }
    rec([],0);
    let T=l===1?1n:BigInt(l)**BigInt(l-2);
    let want=BigInt(V.length)*T*fall(k,l-1)*fall(k-1,l-1)/fall(l,l);
    if(want!==BigInt(generic))throw Error([k,l,String(want),generic].join(","));
    tests++;
    console.log({k,l,connected,generic});
  }
}
console.log({count,tests});

