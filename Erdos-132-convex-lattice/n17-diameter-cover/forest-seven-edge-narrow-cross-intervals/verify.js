"use strict";
function popcount(n){let k=0;while(n){n&=n-1;k++;}return k;}
function digits(n,k){return Array.from({length:6},()=>{const d=n%k;n=Math.floor(n/k);return d;});}
function h(nodes,w,geom){
 const n=nodes.length, indeg=new Int8Array(n), edges=new Uint32Array(n),dp=new Uint8Array(n);
 function le(a,b){for(let j=0;j<a.length;j++)if(a[j]>b[j])return false;return true}
 function pair(a,b){return le(a[0],b[0])&&le(a[1],b[1])||le(a[0],b[1])&&le(a[1],b[0]);}
 for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(i!==j){
   const a=nodes[i],b=nodes[j];
   const inset=geom&&w[a.i]===w[b.i]&&a.i>=b.i&&a.j<=b.j&&(a.i>b.i||a.j<b.j);
   if(inset||a.p&&b.p&&pair(a.p,b.p)&&!pair(b.p,a.p)){
     edges[i]|=1<<j;indeg[j]++;
   }
 }
 let seen=0,best=0;const stack=[];
 for(let i=0;i<n;i++){dp[i]=1;if(!indeg[i])stack.push(i);}
 while(stack.length){
  const k=stack.pop();seen++;best=Math.max(best,dp[k]);
  for(let j=0;j<n;j++)if(edges[k]>>j&1){
    dp[j]=Math.max(dp[j],dp[k]+1);
    if(--indeg[j]===0)stack.push(j);
  }
 }
 if(seen!==n)throw Error("comparison cycle");
 return best;
}
for(let k=1;k<=6;k++){
 const count=[0,0,0,0];
 for(let bits=0;bits<64;bits++){
  const w=digits(bits,2);
  if(w.some((v,i)=>i>=2&&w[i-1]===v&&w[i-2]===v))continue;
  const templates=[];
  for(let i=0;i<6;i++)for(let j=i+1;j<6;j++)if(w[i]!==w[j]){
   let t=i;while(w[t]===w[i])t++;
   templates.push({i,j,t,one:w.slice(t,j+1).every(c=>c===w[j])});
  }
  for(let a=0;a<k**6;a++){
   const c=digits(a,k);
   let mask=0;for(const v of c)mask|=1<<v;if(popcount(mask)!==k)continue;
   count[0]++;
   const R=popcount(bits), M=Math.max(...c.map((v,i)=>v+(w[i]?R:6-R)));
   const tail=(i,j)=>{
    const r=Array(k).fill(0);
    for(let t=i;t<=j;t++)for(let l=0;l<=c[t];l++)r[l]++;
    return r;
   };
   const nodes=templates.map(({i,j,t,one})=>({i,j,p:one?[tail(i,t-1),tail(t,j)]:null}));
   if(M+h(nodes.filter(x=>x.j===x.i+1),w,false)>=8)continue;
   count[1]++;
   if(M+h(nodes.filter(x=>x.p),w,false)>=8)continue;
   count[2]++;
   if(M+h(nodes,w,true)<8)count[3]++;
  }
 }
 console.log(k+": "+count.join(" "));
}
