'use strict';
function target(n,h){
 const E=new Map(),key=(a,b)=>a<b?a*n+b:b*n+a;
 const add=(a,b)=>{let k=key(a,b);if(a===b||E.has(k))throw Error('duplicate');E.set(k,[a,b])};
 const del=(a,b)=>{if(!E.delete(key(a,b)))throw Error('missing')};
 let H=new Set();
 if(n===4){for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)add(a,b)}
 else if(n===5){for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)add(a,b);let r=(n-h)/2;for(let i=0;i<r;i++)del(2*i,2*i+1)}
 else if(n===6){for(let a=0;a<3;a++)for(let b=3;b<6;b++)add(a,b);if(h>=2)add(0,1);if(h>=4)add(3,4)}
 else{
  for(let i=0;i<n;i++)add(i,(i+1)%n);
  let l=Math.floor(n/2);
  if(n%2===0){
   let t=h/2;for(let i=0;i<l;i++)add(i,i+l);
   for(let i=0;i+1<t;i+=2){add(i,i+1+l);add(i+1,i+l)}
   if(t%2){del(t,t+l);add(t-1,t+l);add(t,t-1+l)}
  }else{
   let order=Array.from({length:n},(_,i)=>i*l%n);
   for(let i=0;i<n;i++)if(!(i>=h&&i<n-1&&(i-h)%2===0))add(order[i],order[(i+1)%n]);
  }
 }
 return [...E.values()];
}

function verify(n,h){
 const E=target(n,h),d=Array(n).fill(0),adj=Array(n).fill(0),N=(1<<n)-1;
 for(let [a,b] of E){d[a]++;d[b]++;adj[a]|=1<<b;adj[b]|=1<<a}
 if(d.filter(x=>x===4).length!==h||d.some(x=>x!==3&&x!==4))throw Error('degree');
 let cross=E.filter(([a,b])=>d[a]!==d[b]).length;
 if(cross>6)throw Error('cross');
 const shocks=[];
 for(let i=0;i<E.length;i++)for(let j=i+1;j<E.length;j++)if(E[i].some(v=>E[j].includes(v)))shocks.push([i,j]);
 function disconnected(idx){
  let U=[...new Set(idx)];
  for(let i of U){let [a,b]=E[i];adj[a]^=1<<b;adj[b]^=1<<a}
  let reach=1;
  while(true){let old=reach;for(let i=0;i<n;i++)if(reach&(1<<i))reach|=adj[i];if(reach===old)break}
  for(let i of U){let [a,b]=E[i];adj[a]^=1<<b;adj[b]^=1<<a}
  return reach!==N;
 }
 let fail1=0,fail2=0;
 for(let i=0;i<shocks.length;i++){if(disconnected(shocks[i]))fail1++;for(let j=i+1;j<shocks.length;j++)if(disconnected([...shocks[i],...shocks[j]]))fail2++}
 let expected=(21*(n-h)+6*h+cross)/2;
 if(fail1!==0||fail2!==expected)throw Error(JSON.stringify({n,h,fail1,fail2,expected,cross}));
 return [shocks.length,shocks.length*(shocks.length-1)/2,fail2];
}
let totals=[0,0,0],cases=0;
for(let n=4;n<=28;n++)for(let h=n%2;h<n;h+=2){if(3*n+h>n*(n-1))continue;let a=verify(n,h);cases++;for(let i=0;i<3;i++)totals[i]+=a[i]}
console.log(JSON.stringify({cases,oneShockChecks:totals[0],twoShockChecks:totals[1],totalFatalPairs:totals[2]}));
