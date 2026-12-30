function fail(s){throw Error(s)}
function graph(n,k,h){
 let s=k-1,L=new Set(),B=new Set(),R=new Set();const key=(i,j)=>i<j?i*n+j:j*n+i;
 for(let i=0;i<n;i++)for(let j=1;j<=s;j++)B.add(key(i,(i+j)%n));
 if(!(n%2)){let l=n/2,t=h/2;for(let i=0;i<l;i++)R.add(key(i,i+l));for(let i=0;i<t;i++)L.add(i),L.add(i+l);
 for(let i=0;i+1<t;i+=2){R.add(key(i,i+1+l));R.add(key(i+1,i+l));}
 if(t%2){let i=t-1;R.delete(key(i+1,i+1+l));R.add(key(i,i+1+l));R.add(key(i+1,i+l));}
 }else{let l=(n-1)/2,ord=Array.from({length:n},(_,i)=>(i*l)%n);for(let i=0;i<n;i++)R.add(key(ord[i],ord[(i+1)%n]));for(let i=0;i<h;i++)L.add(ord[i]);for(let i=h;i<n;i+=2)R.delete(key(ord[i],ord[i+1]));}
 if([...R].some(e=>B.has(e)))fail("edge overlap");
 let E=[...B,...R].map(e=>[Math.floor(e/n),e%n]);let adj=Array.from({length:n},()=>[]);E.forEach(([i,j],e)=>{adj[i].push([j,e]);adj[j].push([i,e])});
 return {H:L,E,adj}
}
let fixtures=0,subsetChecks=0,starChecks=0,shockSubsets=0,maxCross=0,minSlack=100;
for(let n=7;n<=16;n++)for(let k=3;2*k-1<n-1;k++)for(let h=n%2;h<n;h+=2){
 let {H,E,adj}=graph(n,k,h);if(H.size!==h)fail("high count");
 if(adj.some((a,i)=>a.length!==2*k-1+Number(H.has(i))))fail("degree");
 let X=E.filter(([i,j])=>H.has(i)!==H.has(j)).length;if(X>2*k*(k-1)+2)fail("cross");
 maxCross=Math.max(maxCross,X);fixtures++;
 for(let mask=1;mask<(1<<n)-1;mask++){let a=0;for(let i=0;i<n;i++)a+=(mask>>i)&1;if(a<2||a>n-2)continue;let c=E.filter(([i,j])=>(((mask>>i)^(mask>>j))&1)).length;if(c<=2*k)fail("cut "+[n,k,h,mask,c]);minSlack=Math.min(minSlack,c-2*k);subsetChecks++}
 if(k===3&&n<=9){let pair=new Set();for(let v=0;v<n;v++)for(let a=0;a<adj[v].length;a++)for(let b=a+1;b<adj[v].length;b++){let i=adj[v][a][1],j=adj[v][b][1];pair.add(i<j?i*E.length+j:j*E.length+i)}
 let P=[...pair].map(x=>[Math.floor(x/E.length),x%E.length]);for(let v=0;v<n;v++){let deg=adj[v].length,idx=new Map(adj[v].map(([u,e],i)=>[e,i]));let A=P.map(([a,b])=>((idx.has(a)?1<<idx.get(a):0)|(idx.has(b)?1<<idx.get(b):0))).filter(x=>x!==0);let count=0;
 for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++)for(let l=j+1;l<A.length;l++){shockSubsets++;if((A[i]|A[j]|A[l])===(1<<deg)-1)count++}
 let want=deg===6?15:30+3*adj[v].reduce((t,[u])=>t+adj[u].length-1,0);if(count!==want)fail("star count "+[n,h,v,count,want]);starChecks++;
 }
 }
}
console.log({fixtures,subsetChecks,starChecks,shockSubsets,maxCross,minSlack});
