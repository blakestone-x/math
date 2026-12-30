"use strict";
function run(){let graphCount=0,cases=0,lifts=0,colours=0,fail=[];const gcd=(a,b)=>b?gcd(b,a%b):a,mod=(x,m)=>((x%m)+m)%m;
for(let n=1;n<=5;n++){const E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);for(let mask=0;mask<(1<<E.length);mask++){const adj=Array.from({length:n},()=>[]);for(let j=0;j<E.length;j++)if(mask>>j&1){const [u,v]=E[j];adj[u].push(v);adj[v].push(u)}
const order=[0],par=Array(n).fill(-1),dist=Array(n).fill(-1);dist[0]=0;for(let i=0;i<order.length;i++)for(const v of adj[order[i]])if(dist[v]<0){dist[v]=dist[order[i]]+1;par[v]=order[i];order.push(v)}if(order.length!==n)continue;graphCount++;
for(let h=1;h<=3;h++)for(let D=1;D<=h;D++){cases++;const P=h+D,g=gcd(n,P),S1=new Set(),S2=new Set(),a=Array(n).fill(null);a[0]=0;
const ok=(x,width)=>width? x>=D&&x<=h :x>=D&&x<=h;
function rec(i,colour){if(i===n){const sum=a.reduce((s,x)=>s+x,0);if(colour){colours++;S2.add(mod(sum,g))}else{lifts++;S1.add(mod(sum,n))}return}
const v=order[i],u=par[v],old=a[u];const seen=new Set();for(let d=D;d<=h;d++)for(let s of [-1,1]){let z=old+d*s;if(colour)z=mod(z,P);if(seen.has(z))continue;seen.add(z);if(adj[v].every(w=>a[w]===null||ok(Math.abs(z-a[w]),colour))){a[v]=z;rec(i+1,colour);a[v]=null}}}
rec(1,false);rec(1,true);
const pred=[];for(let r=0;r<n;r++)if(S2.has(r%g))pred.push(r);if(pred.length!==S1.size||pred.some(x=>!S1.has(x)))fail.push([n,mask,h,D,"residue"]);if(D===h){const bip=adj.every((arr,u)=>arr.every(v=>(dist[u]+dist[v])%2===1));const rhs=mod(-h*dist.reduce((x,y)=>x+y,0),g);const target=Array.from({length:n},(_,r)=>r).filter(r=>bip&&r%g===rhs);if(target.length!==S1.size||target.some(x=>!S1.has(x)))fail.push([n,mask,h,D,"bip"])}}
}}return {graphCount,cases,lifts,colours,fail}}
console.log(JSON.stringify(run(),null,2));
