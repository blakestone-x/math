// Exact finite checks for all-order Kirchhoff minima, no floating eigenvalues.
function assert(x,s){if(!x)throw Error(s)}
function det(A){const a=A.map(r=>r.slice());let d=1n;for(let k=0;k+1<a.length;k++){const p=a[k][k];assert(p!==0n,"zero Bareiss pivot");for(let i=k+1;i<a.length;i++)for(let j=k+1;j<a.length;j++){const b=a[i][j]*p-a[i][k]*a[k][j];assert(b%d===0n,"nonexact Bareiss");a[i][j]=b/d}d=p;for(let i=k+1;i<a.length;i++)a[i][k]=0n}return a.length?a[a.length-1][a.length-1]:1n}
function value(adj){const n=adj.length,d=adj.map(r=>r.reduce((a,b)=>a+b,0));const A=adj.map((r,i)=>r.map((x,j)=>BigInt(i===j?n-d[i]:x)));const D=det(A);let T=0n;for(let i=0;i<n;i++)T+=det(A.filter((_,j)=>j!==i).map(r=>r.filter((_,j)=>j!==i)));return [BigInt(n)*T-D,D]}
function cmp(x,y){const d=x[0]*y[1]-y[0]*x[1];return d<0n?-1:d>0n?1:0}
function shape(adj){const n=adj.length,seen=new Set(),S=[];for(let v=0;v<n;v++){if(seen.has(v))continue;let Q=[v];seen.add(v);for(let k=0;k<Q.length;k++)for(let w=0;w<n;w++)if(adj[Q[k]][w]&&!seen.has(w)){seen.add(w);Q.push(w)}const d=Q.map(v=>adj[v].reduce((a,b)=>a+b,0));if(Q.length===1)S.push("I");else if(d.every(a=>a===2))S.push("C"+Q.length);else if(d.filter(a=>a===1).length===2&&d.every(a=>a===1||a===2))S.push("P"+Q.length);else S.push("other"+Q.length+":"+d.sort().join(","))}return S.sort().join("|")}
function expect(n,p){const a=[];if(2*p<=n){for(let i=0;i<p;i++)a.push("P2");for(let i=0;i<n-2*p;i++)a.push("I")}else if(p===n){let t=n%3,b=Math.floor(n/3);if(t){a.push("C"+(t+3));b--}while(b--)a.push("C3")}else{let t=2*p-n,c=n-p,b=Math.floor(t/3),r=t%3;while(b--)a.push("C3");if(r===1){a.push("P3");c--}if(r===2){if(c>=2){a.push("P3","P3");c-=2}else{a.push("P4");c--}}while(c--)a.push("P2")}return a.sort().join("|")}
let rows=[],nGraphs=0,nWinner=0;
for(let n=5;n<=7;n++){const E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);const adj=Array.from({length:n},()=>Array(n).fill(0)),best=Array(n+1).fill(null),winners=Array(n+1).fill(0),winShape=Array.from({length:n+1},()=>new Set());let visits=0;
 function scan(p){const ck=[0],seen=new Set(ck);for(let l=0;l<ck.length;l++)for(let j=0;j<n;j++)if(j!==ck[l]&&!adj[ck[l]][j]&&!seen.has(j)){seen.add(j);ck.push(j)}if(ck.length!==n)return;visits++;const v=value(adj);let c=best[p]===null?-1:cmp(v,best[p]);if(c<0){best[p]=v;winShape[p].clear();winners[p]=0}if(c<=0){winners[p]++;winShape[p].add(shape(adj))}}
 function go(i,p){scan(p);if(p===n)return;for(let k=i;k<E.length;k++){const [u,v]=E[k];adj[u][v]=adj[v][u]=1;go(k+1,p+1);adj[u][v]=adj[v][u]=0}}
 go(0,0);for(let p=0;p<=n;p++)assert(winShape[p].size===1&&winShape[p].has(expect(n,p)),"wrong shape "+n+","+p+":"+[...winShape[p]]);
 let wins=winners.reduce((a,b)=>a+b,0);rows.push({n,visits,wins});nGraphs+=visits;nWinner+=wins}
function cycle(l){const A=Array.from({length:l},()=>Array(l).fill(0));for(let i=0;i<l;i++)A[i][(i+1)%l]=A[(i+1)%l][i]=1;return A}
function subtract(x,y){return[x[0]*y[1]-x[1]*y[0],x[1]*y[1]]}
function cycleExtra(n){return subtract(subtract(value(cycle(n)),[BigInt(n-1),1n]),[BigInt(2*n),BigInt(n-3)])}
assert(cmp(cycleExtra(7),[5n,26n])===0,"C7 extra");assert(cmp(cycleExtra(8),[29n,255n])===0,"C8 extra");
console.log({rows,nGraphs,nWinner,cycleComparisons:2,pass:true});
