"use strict";
const n=10,A=Array(n).fill(0);
function edge(i,j){A[i]|=1<<j;A[j]|=1<<i;}
for(let i=0;i<5;i++){
  edge(i,(i+1)%5);edge(i,5+i);edge((i+1)%5,5+i);
}
edge(0,2);edge(1,3);
const N=1<<n,pc=Array(N).fill(0),bi=Array(N).fill(false),
  cl=Array(N).fill(false),alpha=Array(N).fill(0),theta=Array(N).fill(0),fails=[];
for(let m=0;m<N;m++){
  if(m)pc[m]=pc[m>>1]+(m&1);
  const color=Array(n).fill(-1);
  let ok=true;
  for(let i=0;i<n;i++)if((m>>i&1)&&color[i]<0){
    color[i]=0;const q=[i];
    for(let r=0;r<q.length;r++){
      const v=q[r];
      for(let j=0;j<n;j++)if((m>>j&1)&&(A[v]>>j&1)){
        if(color[j]<0){color[j]=1-color[v];q.push(j);}
        else if(color[j]===color[v])ok=false;
      }
    }
  }
  bi[m]=ok;cl[m]=true;
  for(let i=0;i<n;i++)if((m>>i&1)&&(m&~(1<<i)&~A[i]))cl[m]=false;
  if(!m)continue;
  alpha[m]=ok?pc[m]:0;
  for(let i=0;i<n;i++)if(m>>i&1)alpha[m]=Math.max(alpha[m],alpha[m^(1<<i)]);
  theta[m]=pc[m];const b=m&-m;
  for(let s=m;s;s=(s-1)&m)if((s&b)&&cl[s])
    theta[m]=Math.min(theta[m],Math.min(2,pc[s])+theta[m^s]);
  if(alpha[m]!==theta[m])fails.push([m,pc[m],alpha[m],theta[m]]);
}
function eq(a,b){return JSON.stringify(a)===JSON.stringify(b);}
if(!eq(A,[566,109,203,406,777,3,6,12,24,17])||
    !eq(fails,[[1023,10,7,8]]))throw Error("certificate mismatch");
console.log("PASS all 1024 subsets; only full graph fails",JSON.stringify(fails));

