'use strict';
function run(n){
 const all=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)all.push([i,j]);
 const m=n+2,full=(1<<n)-1;
 let graphs=0,connected=0,checks=0,equalities=0;
 function isConn(E,bad){let reach=1;while(true){let old=reach;for(let i=0;i<E.length;i++)if(!bad.includes(i)){let [a,b]=E[i];if((reach>>a)&1)reach|=1<<b;if((reach>>b)&1)reach|=1<<a}if(reach===old)return reach===full}}
 function evaluate(E){graphs++;if(!isConn(E,[]))return;connected++;
  const d=Array(n).fill(0);for(const [a,b] of E){d[a]++;d[b]++}
  let N=d.reduce((s,v)=>s+v*(v-1)/2,0),c1=0,c2=0,c3=0;
  const adj=(i,j)=>E[i].some(v=>E[j].includes(v));
  for(let i=0;i<m;i++)for(let j=i+1;j<m;j++){
   if(adj(i,j)&&isConn(E,[i,j]))c1++;
   for(let k=j+1;k<m;k++){const a=Number(adj(i,j))+Number(adj(i,k))+Number(adj(j,k));if(a>=2&&isConn(E,[i,j,k])){c2+=a*(a-1)/2;if(a===3)c3++}}
  }
  let s=N-(n+8),goal=n===4?[1,12,24,4]:[1,12,20,2],coeff=goal.slice();
  if(s<0)throw Error('N bound');
  for(let k=0;k<s;k++){let q=[0,...coeff];coeff.push(0);coeff=coeff.map((v,i)=>v+q[i])}
  let actual=[1,c1,c2,c3];
  for(let k=0;k<4;k++)if(actual[k]>coeff[k])throw Error('coefficient violation');
  const equal=s===0&&actual.every((v,i)=>v===goal[i]);
  if(equal){equalities++;const branches=d.map((v,i)=>v===3?i:-1).filter(i=>i>=0);const direct=E.filter(([u,v])=>branches.includes(u)&&branches.includes(v)).length;if(branches.length!==4||d.some(x=>x!==2&&x!==3)||direct!==(n===4?6:5))throw Error('unexpected equality')}
  checks++;
 }
 function rec(start,E){if(E.length===m){evaluate(E);return}for(let i=start;i<=all.length-(m-E.length);i++){E.push(all[i]);rec(i+1,E);E.pop()}}
 rec(0,[]);return{n,graphs,connected,checks,equalities}
}
for(let n=4;n<=7;n++)console.log(JSON.stringify(run(n)));
