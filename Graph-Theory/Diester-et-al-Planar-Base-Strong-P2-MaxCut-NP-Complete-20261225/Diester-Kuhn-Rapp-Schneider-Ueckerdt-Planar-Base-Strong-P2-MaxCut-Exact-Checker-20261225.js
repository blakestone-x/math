// Exact integer checker for triangle+private pendant leaf strong-P2 reduction.
function check(ok,msg){if(!ok)throw Error(msg)}
function productMax(n,edges){
 const pe=[];for(let v=0;v<n;v++)pe.push([2*v,2*v+1]);
 for(let [u,v] of edges)for(let i=0;i<2;i++)for(let j=0;j<2;j++)pe.push([2*u+i,2*v+j]);
 let best=0;for(let b=0;b<2**(2*n);b++){let c=0;for(let [i,j] of pe)c+=((b>>i)^(b>>j))&1;if(c>best)best=c}
 return best
}
let local=0,core=0,full=0;
for(let u=-1;u<=1;u++)for(let v=-1;v<=1;v++){
 let best=-Infinity;
 for(let w=-1;w<=1;w++)for(let x=-1;x<=1;x++)best=Math.max(best,-2*(u*v+u*w+v*w+w*x)-w*w-x*x);
 check(best===((u||v)?2:0),"local table");local++;
}
for(let n=1;n<=6;n++){
 const E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 for(let mask=0;mask<2**E.length;mask++){
  const edges=E.filter((e,j)=>(mask>>j)&1),m=edges.length;
  let opt=-Infinity,tau=n;
  for(let a=0;a<2**n;a++){
   let b=0,covered=0;for(let i=0;i<n;i++)b+=(a>>i)&1;
   for(let [u,v] of edges)if(((a>>u)|(a>>v))&1)covered++;
   opt=Math.max(opt,2*covered-b);if(covered===m)tau=Math.min(tau,b);
  }
  check(opt===2*m-tau,"core reduction");core++;
  if(n+2*m<=7){
   let G=[];for(let j=0;j<m;j++){let [u,v]=edges[j],w=n+2*j,x=w+1;G.push([u,v],[u,w],[v,w],[w,x])}
   check(productMax(n+2*m,G)===12*m+n-tau,"literal product");full++;
  }
 }
}
console.log({local,core,full});
