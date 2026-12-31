// Exact checks of the finite strict-velocity phase criterion, not a stochastic simulation.
function drift(N,w,A){return N.map((L,i)=>(A>>i&1?L.length*w[i]:0)-L.reduce((s,j)=>s+(A>>j&1?w[j]:0),0))}
function allowed(N,w,k,A){let v=drift(N,w,A);return N.every((L,i)=>A>>i&1?L.filter(j=>v[j]<v[i]).length>=k[i]:L.filter(j=>v[j]<=v[i]).length<k[i])}
function mis(N,S){return N.every((L,i)=>S>>i&1?L.every(j=>!(S>>j&1)):L.some(j=>S>>j&1))}
function graph(n,edges){let N=Array.from({length:n},()=>[]);for(let [i,j] of edges){N[i].push(j);N[j].push(i)}return N}
let graphs=0,phaseChecks=0,completeChecks=0,witnesses=0;
for(let n=2;n<=5;n++){
  const edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
  for(let mask=1;mask<(1<<edges.length);mask++){
    const N=graph(n,edges.filter((_,i)=>mask>>i&1));
    if(N.some(L=>L.length===0))continue;
    graphs++;
    for(let A=0;A<1<<n;A++){
      const S=((1<<n)-1)^A,w=N.map(()=>1);
      if(allowed(N,w,N.map(()=>1),A)!==mis(N,S))throw Error("least");
      if(allowed(N,w,N.map(L=>L.length),A)!==mis(N,A))throw Error("all");
      phaseChecks+=2;
    }
  }
  let N=graph(n,edges);
  for(let k=1;k<n;k++)for(let A=0;A<1<<n;A++){
    let s=n-[...Array(n).keys()].filter(i=>A>>i&1).length;
    if(allowed(N,N.map(()=>1),N.map(()=>k),A)!==(s===k))throw Error("complete");
    completeChecks++;
  }
}
{
 const N=graph(5,[[0,1],[0,2],[0,3],[0,4],[1,4],[2,3]]),w=[1,1,1,1,1],k=[2,2,2,2,2],A=6;
 if(!allowed(N,w,k,A)||drift(N,w,A).join()!=[-2,2,2,-1,-1].join())throw Error("balanced witness");
 if(N.every((L,i)=>A>>i&1?L.filter(j=>!(A>>j&1)).length>=k[i]:L.filter(j=>A>>j&1).length>=L.length-k[i]+1))throw Error("robust");
 witnesses++;
}
{
 const N=graph(5,[[0,1],[0,3],[1,2],[1,3],[1,4],[2,3],[2,4]]),w=[5,1,5,4,5],k=[2,1,1,2,1],A=14;
 if(!allowed(N,w,k,A)||drift(N,w,A).join()!=[-5,-5,10,6,-6].join())throw Error("unbalanced witness");
 witnesses++;
}
console.log(JSON.stringify({graphs,phaseChecks,completeChecks,witnesses}));

