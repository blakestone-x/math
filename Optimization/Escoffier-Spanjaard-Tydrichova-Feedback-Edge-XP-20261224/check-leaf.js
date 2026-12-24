// Supplementary exact tests for leaf suppression and rank-drop marker bound.
// Graphs are simple, adjacency bitmasks; exhaustive all graphs through 6 vertices.
function pop(x){let c=0;for(;x;x&=x-1)c++;return c}
function conn(E,mask){if(!mask)return true;let reach=mask&-mask,last=0;while(last!==reach){last=reach;for(let i=0;i<E.length;i++)if(reach>>i&1)reach|=E[i]&mask}return reach===mask}
function edge(E,i,j){return !!(E[i]>>j&1)}
function add(E,i,j){E[i]|=1<<j;E[j]|=1<<i}
function cut(E,i,j){E[i]&=~(1<<j);E[j]&=~(1<<i)}
function h(E,V){return E.reduce((s,m,i)=>s+((V>>i&1)?pop(m&V):0),0)/2-pop(V)+1}
function core(E,V){let d=E.map(()=>0);for(let i=0;i<E.length;i++)for(let j=i+1;j<E.length;j++)if((V>>i&1)&&(V>>j&1)&&edge(E,i,j)){cut(E,i,j);if(conn(E,V)){d[i]++;d[j]++}add(E,i,j)}return d}
let graphs=0,transforms=0,prefixChecks=0,drops=0,fail=[];
function check(E,V){let n=E.length,oldh=h(E,V),oldcore=core(E,V);graphs++;
 for(let v=0;v<n;v++)if(oldcore[v]<=2)for(let u=0;u<n;u++)if(u!==v){
  let W=V^(1<<v),F=E.slice(),components=[],seen=0;
  for(let i=0;i<n;i++)if((W>>i&1)&&!(seen>>i&1)){let C=1<<i,last=0;while(last!==C){last=C;for(let j=0;j<n;j++)if(C>>j&1)C|=E[j]&W}seen|=C;let N=C&E[v];components.push([C,N])}
  for(let x=0;x<n;x++)if(edge(F,v,x))cut(F,v,x);
  let Cu=components.find(([C])=>C>>u&1);
  if(pop(Cu[1])===1){for(let [C,N] of components)if(C!==Cu[0])for(let x=0;x<n;x++)if(N>>x&1)add(F,u,x)}
  else{let a=31-Math.clz32(Cu[1]&-Cu[1]),b=31-Math.clz32(Cu[1]^(1<<a));add(F,a,b);for(let [C,N] of components)if(C!==Cu[0])for(let x=0;x<n;x++)if(N>>x&1)add(F,u,x)}
  transforms++;let newh=h(F,W),now=core(F,W),loss=now.filter((d,i)=>i!==v&&d<oldcore[i]).length;
  if(newh<oldh)drops++;
  if(!conn(F,W)||newh>oldh||oldh-newh>1||loss>2*(oldh-newh))fail.push({E,v,u,F,oldh,newh,loss});
  for(let P=1;P<=V;P++)if((P>>v&1)&&(P>>u&1)&&conn(E,P)){prefixChecks++;if(!conn(F,P&W))fail.push({E,v,u,P,F})}
 }
}
for(let n=2;n<=6;n++){let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);let V=(1<<n)-1;
 for(let mask=0;mask<(1<<pairs.length);mask++){let E=Array(n).fill(0);for(let i=0;i<pairs.length;i++)if(mask>>i&1)add(E,...pairs[i]);if(conn(E,V))check(E,V)}
}
console.log(JSON.stringify({graphs,transforms,prefixChecks,drops,failures:fail.slice(0,3),totalFailures:fail.length},null,2));if(fail.length)process.exitCode=1;
