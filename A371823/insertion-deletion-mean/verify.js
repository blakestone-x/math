"use strict";
const choose=(m,k)=>{let b=1;for(let i=1;i<=k;i++)b=b*(m-i+1)/i;return b;};
function breadth(p){const n=p.length;let z=2*n;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)z=Math.min(z,Math.min(j-i,n-j+i)+Math.abs(p[i]-p[j]));return z;}
function patterns(p,k){
 const n=p.length,keep=new Set(),skip=new Int8Array(n),pos=Array(n+1);
 p.forEach((v,i)=>pos[v]=i);
 function go(i,r){
  if(!r){
   const ranks=new Int8Array(n+1);let rank=0,patt="";
   for(let j=1;j<=n;j++)if(!skip[pos[j]])ranks[j]=++rank;
   for(let j=0;j<n;j++)if(!skip[j])patt+=String.fromCharCode(32+ranks[p[j]]);
   keep.add(patt);return;
  }
  for(let j=i;j<=n-r;j++){skip[j]=1;go(j+1,r-1);skip[j]=0;}
 }
 go(0,k);return keep.size;
}
const inputs=[[13,5,3],[15,4,3],[17,7,3],[18,5,4],[21,8,4],[22,9,3]];
for(const [m,d,k] of inputs){
 const p=Array.from({length:m},(_,i)=>(i*d)%m+1),N=m+1;
 if(new Set(p).size!==m||breadth(p)<k+2)throw Error('invalid parent');
 let sum=0,hist={};
 for(let gap=0;gap<m;gap++){
  const c=[...p.slice(0,gap+1),N,...p.slice(gap+1)];
  for(let cut=0;cut<N;cut++){
    const r=c.slice(cut).concat(c.slice(0,cut)), loss=choose(N,k)-patterns(r,k);
    sum+=loss;hist[loss]=(hist[loss]??0)+1;
  }
 }
 const expected=2*(N*choose(N,k-1)-choose(N+1,k-1));
 if(expected!==sum)throw Error("mean mismatch");
 if(k===3){
   function dist(x,y){const z=Math.abs(p.indexOf(x)-p.indexOf(y));return Math.min(z,m-z);}
   const T=(N-5)*Number(dist(m,m-1)===4)+(N-4)*Number(dist(m,m-2)===3);
   const expected={0:m*N-12*N+20+T,1:6*N-12-2*T,2:T,[m-2]:4*N-6,[choose(m-1,2)]:2*N-2};
   for(const [j,v] of Object.entries(expected))if((hist[j]??0)!==v)throw Error("histogram mismatch");
 }
 console.log("m="+m+" slope="+d+" k="+k+" children="+m*N+" total loss="+sum+"; histogram "+JSON.stringify(hist));
}
