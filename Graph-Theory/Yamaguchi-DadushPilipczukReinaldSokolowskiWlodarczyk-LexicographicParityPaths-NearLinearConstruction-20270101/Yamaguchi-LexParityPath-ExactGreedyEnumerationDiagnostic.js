"use strict";
let count=0;
function check(n,A,s,t,b){
  const all=[];
  function dfs(u,mask,par,path){
    if(u===t){if(par===b)all.push(path.join(","));return;}
    for(let v=0;v<n;v++)if(A[u][v]>=0&&!(mask>>v&1))
      dfs(v,mask|1<<v,par^A[u][v],[...path,v]);
  }
  dfs(s,1<<s,0,[s]);
  function exists(u,mask,p){
    if(u===t)return p===0;
    for(let v=0;v<n;v++)if(A[u][v]>=0&&!(mask>>v&1)&&exists(v,mask|1<<v,p^A[u][v]))return true;
    return false;
  }
  const out=[];
  function enumr(u,mask,p,path){
    if(u===t){if(p!==0)throw Error("residual");out.push(path.join(","));return;}
    for(let v=0;v<n;v++)if(A[u][v]>=0&&!(mask>>v&1)&&exists(v,mask|1<<v,p^A[u][v]))
      enumr(v,mask|1<<v,p^A[u][v],[...path,v]);
  }
  if(exists(s,1<<s,b))enumr(s,1<<s,b,[s]);
  if(JSON.stringify(all)!==JSON.stringify(out))throw Error("enum mismatch");
  let g=[];
  if(exists(s,1<<s,b)){
    let u=s,mask=1<<s,p=b;g=[s];
    while(u!==t){
      let v=0;
      while(v<n&&(A[u][v]<0||(mask>>v&1)||!exists(v,mask|1<<v,p^A[u][v])))v++;
      if(v===n)throw Error("infeasible");
      p^=A[u][v];mask|=1<<v;g.push(v);u=v;
    }
  }
  if((all[0]??"")!==g.join(","))throw Error("greedy mismatch");
}
for(const [n,radix] of [[5,2],[4,3]]){
  const e=[];
  for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)e.push([i,j]);
  for(let k=0;k<radix**e.length;k++){
    const A=Array.from({length:n},()=>Array(n).fill(-1));let z=k;
    for(const [u,v] of e){
      const d=z%radix;z=Math.floor(z/radix);
      if(d)A[u][v]=A[v][u]=radix===2?1:d-1;
    }
    for(let s=0;s<n;s++)for(let t=0;t<n;t++)if(s!==t)for(let b=0;b<2;b++){
      check(n,A,s,t,b);count++;
    }
  }
}
if(count!==58456)throw Error("wrong count");
console.log("PASS 58456 exhaustive path-selection instances; exact DFS oracle only");

