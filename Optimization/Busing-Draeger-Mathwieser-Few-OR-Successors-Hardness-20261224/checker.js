// Exact combinatorial checks of both BDM reductions. No floating point.
function analyze(k,mask){const n=2*k,V=Array.from({length:n},(_,i)=>i),A=Array.from({length:n},()=>Array(n).fill(false));let edges=[],z=0;for(let u=0;u<n;u++)for(let v=u+1;v<n;v++)if((u>>1)!=(v>>1)){if(mask>>z&1){A[u][v]=A[v][u]=true;edges.push([u,v])}z++}
let q=k*(k-1)/2, D=Math.max(k,...A.map(r=>r.filter(Boolean).length)),S=Array.from({length:n},()=>[]);edges.forEach(([u,v],j)=>{S[u].push(j);S[v].push(j)});let count=edges.length;for(let v=0;v<n;v++)while(S[v].length<D)S[v].push(count++);
let clique=false,minUnion=Infinity,B2=k*D-q+2*k,L2=count+2*n+k+1;
for(let w=0;w<2**k;w++){let C=Array.from({length:k},(_,i)=>2*i+(w>>i&1)),actual=0,U=new Set();for(let i=0;i<k;i++){for(let j=i+1;j<k;j++)if(A[C[i]][C[j]])actual++;for(let x of S[C[i]])U.add(x)}
if(U.size!==k*D-actual)throw Error("union identity");if(actual===q)clique=true;minUnion=Math.min(minUnion,U.size);}
if(L2<=B2 || (minUnion+2*k<=B2)!==clique)throw Error("linear gadget");
let pairs=[];for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)pairs.push(edges.filter(([u,v])=>(u>>1)===i&&(v>>1)===j));
let minV=Infinity;function f(i,W){if(i===pairs.length){minV=Math.min(minV,W.size);return}for(let [u,v] of pairs[i])f(i+1,new Set([...W,u,v]));}
f(0,new Set());if((minV+2*q<=k+2*q)!==clique)throw Error("binary gadget");return clique;}
let stats=[];for(let k=2;k<=3;k++){let tot=2**(4*k*(k-1)/2),yes=0;for(let m=0;m<tot;m++)if(analyze(k,m))yes++;stats.push({k,instances:tot,cliques:yes});}
console.log(JSON.stringify(stats));
