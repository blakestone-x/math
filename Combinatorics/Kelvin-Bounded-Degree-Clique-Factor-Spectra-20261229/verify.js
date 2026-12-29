function cliques(adj,r){let n=adj.length,C=[];function go(L,start){if(L.length===r){C.push(L);return}for(let i=start;i<n;i++)if(L.every(j=>adj[i].has(j)))go([...L,i],i+1)}go([],0);return C}
function graph(n,E){let a=Array.from({length:n},()=>new Set);for(let [u,v] of E){a[u].add(v);a[v].add(u)}return a}
function build(n,C,r){let fibers=Array.from({length:n},()=>[]),E=[],expect=[],N=0;for(let c of C){let D=c.map(v=>{let x=N++;fibers[v].push(x);return x});expect.push(D)}for(let f of fibers){if(!f.length){f.push(N++);continue}for(let i=1;i<f.length;i++){let A=Array.from({length:r-1},()=>N++);expect.push([...A,f[i-1]],[...A,f[i]])}}for(let c of expect)for(let i=0;i<c.length;i++)for(let j=i+1;j<c.length;j++)E.push([c[i],c[j]]);return {adj:graph(N,E),expect}}
function feasible(adj,r,t){let C=cliques(adj,r),I=adj.map((_,v)=>C.filter(c=>c.includes(v))),s=adj.map(()=>t),mem=new Set;function go(){let v=-1,min=Infinity,L;for(let j=0;j<s.length;j++)if(s[j]){let cs=I[j].filter(c=>c.every(u=>s[u]>0));if(!cs.length)return false;if(cs.length<min){v=j;min=cs.length;L=cs}}if(v<0)return true;let k=s.join(",");if(mem.has(k))return false;for(let c of L){for(let u of c)s[u]--;if(go())return true;for(let u of c)s[u]++}mem.add(k);return false}return go()}
function run(){let ncases=0,qs=0,max=0;let seed=1729,rand=()=>((seed=(1664525*seed+1013904223)>>>0)/2**32);
for(let r of [2,3,4])for(let n=r;n<=r+3;n++)for(let s=0;s<8;s++){let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand()<.2+.1*s)E.push([i,j]);let G=graph(n,E),C=cliques(G,r),H=build(n,C,r),actual=cliques(H.adj,r).map(c=>c.join(",")).sort(),expected=H.expect.map(c=>[...c].sort((a,b)=>a-b).join(",")).sort();if(actual.join(";")!==expected.join(";"))throw ["extra clique",r,n,s];let d=Math.max(0,...H.adj.map(a=>a.size));if(d>3*(r-1))throw ["degree",r,n,s,d];max=Math.max(max,H.adj.length);ncases++;for(let t=0;t<=2;t++){if(feasible(G,r,t)!==feasible(H.adj,r,t))throw ["spectrum",r,n,s,t];qs++}}
return {ncases,qs,max}}
function universal(r,M){let N=r,C=[],colors=Array.from({length:r},(_,k)=>k);for(let m of M){let rows=Array.from({length:r-1},(_,j)=>Array.from({length:m},(_,i)=>Array.from({length:r},(_,k)=>{colors[N]=(k+j+1)%r;return N++})));for(let fam of rows)C.push(...fam);for(let i=0;i<m;i++)for(let k=0;k<r;k++)C.push([k,...rows.map((fam,j)=>fam[(i+j*k)%m][k])])}return {N,C,colors}}
function partial(U,r){let {N,C,colors}=U;let fib=Array.from({length:r},()=>[]),D=[],n=r,cols=[];let p=Array.from({length:N},(_,i)=>i<r?-1:i-r);n=N-r;cols=colors.slice(r);for(let c of C){let d=c.map(v=>{if(v>=r)return p[v];let j=n++;fib[v].push(j);cols[j]=v;return j});D.push(d)}for(let v=0;v<r;v++)for(let i=1;i<fib[v].length;i++){let A=[];for(let k=0;k<r;k++)if(k!==v){A.push(n);cols[n++]=k}D.push([...A,fib[v][i-1]],[...A,fib[v][i]])}let E=[];for(let d of D)for(let i=0;i<d.length;i++)for(let j=i+1;j<d.length;j++){if(cols[d[i]]===cols[d[j]])throw "bad coloring";E.push([d[i],d[j]])}return {adj:graph(n,E),D,cols}}
function membership(M,t){let p=[true];for(let i=1;i<=t;i++)p[i]=M.some(m=>m<=i&&p[i-m]);return p[t]}

console.log(run());
for(let r of [3,4])for(let M of [[1],[2],[2,3],[3,5]]){
 let U=universal(r,M),H=partial(U,r);
 let actual=cliques(H.adj,r).map(c=>c.join(",")).sort(),expected=H.D.map(c=>[...c].sort((a,b)=>a-b).join(",")).sort();
 if(actual.join(";")!==expected.join(";"))throw "extra clique";
 let sizes=Array.from({length:r},(_,i)=>H.cols.filter(c=>c===i).length);
 if(sizes.some(s=>s!==sizes[0]))throw "unbalanced";
 let d=Math.max(...H.adj.map(a=>a.size));if(d>3*(r-1))throw "degree";
 let seen=new Set([0]),queue=[0];for(let v of queue)for(let u of H.adj[v])if(!seen.has(u)){seen.add(u);queue.push(u)}
 if(seen.size!==H.adj.length)throw "disconnect";
 let spec=[];for(let t=0;t<=3;t++){let f=feasible(H.adj,r,t);spec.push(f);if(f!==membership(M,t))throw [r,M,t]}
 console.log({r,M,n:H.adj.length,d,sizes,spec});
}
