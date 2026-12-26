// Exhaustive fixed-order failure-overlap replay for two-prisoner game.
// No dependencies; run node checker.js. N<=8, all nontrivial budgets.
// Each row y (P1 partner position) capacity is b or b-1; each col x
// (P2 partner position) same. Common failure cell is allowed iff
// it is permitted for each player's fixed empty-history order.
"use strict";
function maxFlow(N,a,perm){
  const b=N-a, rank=Array(N);
  perm.forEach((x,i)=>rank[x]=i);
  const L=2*N+2, s=2*N, t=s+1;
  const cap=Array.from({length:L},()=>Array(L).fill(0));
  for(let i=0;i<N;i++){
    cap[s][i]=b-(i>=a?1:0);
    cap[N+i][t]=b-(rank[i]>=a?1:0);
  }
  for(let y=0;y<N;y++)for(let x=0;x<N;x++){
    if(x===y)continue;
    // If partner lies outside baseline prefix, failures fixed outside
    // prefix. Otherwise failures may be any position after partner.
    const allowed1=(y>=a?x>=a:x>y);
    const allowed2=(rank[x]>=a?rank[y]>=a:rank[y]>rank[x]);
    if(allowed1&&allowed2)cap[y][N+x]=1;
  }
  let ff=0;
  for(;;){
    const dad=Array(L).fill(-1);dad[s]=s;
    const q=[s];
    for(let i=0;i<q.length&&dad[t]<0;i++){
      const v=q[i];
      for(let w=0;w<L;w++)if(cap[v][w]>0&&dad[w]<0){
        dad[w]=v;q.push(w);
      }
    }
    if(dad[t]<0)break;
    let d=Infinity;
    for(let v=t;v!==s;v=dad[v])d=Math.min(d,cap[dad[v]][v]);
    for(let v=t;v!==s;v=dad[v]){
      cap[dad[v]][v]-=d;cap[v][dad[v]]+=d;
    }
    ff+=d;
  }
  return ff;
}
function choose2(n){return n*(n-1)/2;}
let nchecks=0;
for(let N=2;N<=8;N++){
  for(let a=1;a<N;a++){
    let best=-1;
    const arr=Array.from({length:N},(_,i)=>i);
    function rec(i){
      if(i===N){best=Math.max(best,maxFlow(N,a,arr));nchecks++;return;}
      for(let j=i;j<N;j++){
        [arr[i],arr[j]]=[arr[j],arr[i]];
        rec(i+1);
        [arr[i],arr[j]]=[arr[j],arr[i]];
      }
    }
    rec(0);
    // F1∩F2 count converts to S1∩S2 by inclusion-exclusion.
    const bestBoth=best+N*(N-1)-2*(N-a)*(N-1);
    const goal=2*a<=N?a*a+choose2(a):a*(N-1)-choose2(N-a);
    if(bestBoth!==goal)throw Error(JSON.stringify({N,a,bestBoth,goal}));
    // Independently count actual opposite-direction switching plan.
    let actual=0;
    for(let x=1;x<=N;x++)for(let y=1;y<=N;y++)if(x!==y){
      const t1=x<y?x:y+N-x+1;
      const t2=x<y?N-y+1:N-x+1+y;
      if(t1<=a&&t2<=a)actual++;
    }
    if(actual!==goal)throw Error(JSON.stringify({N,a,actual,goal}));
    console.log("PASS",N,a,goal);
  }
}
console.log("All relative-order flow checks:",nchecks);
