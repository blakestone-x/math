// Exact BigInt regression for signed clique-tree conditional counting.
// Independent brute orientations; greedy simplicial elimination; exact tree elimination.
const add=(a,b)=>a+b, mul=(a,b)=>a*b;
function peo(n,edges){let A=Array.from({length:n},()=>new Set),Q=new Set(Array.from({length:n},(_,i)=>i)),bags=[],ord=[];for(let [u,v] of edges){A[u].add(v);A[v].add(u)}
 while(Q.size){let ok=-1,L;for(let v of Q){let N=[...A[v]].filter(u=>Q.has(u));if(N.every(x=>N.every(y=>x===y||A[x].has(y)))){ok=v;L=N;break}}if(ok<0)return null;bags.push([ok,...L]);ord.push(ok);Q.delete(ok)}
 let pos=Array(n);ord.forEach((v,i)=>pos[v]=i);let links=[];for(let i=0;i<n;i++){let P=bags[i].slice(1).map(v=>pos[v]);links.push([i,P.length?Math.min(...P):n])}bags.push([]);return{bags,links}}
function brute(n,E,W,s,t){let z=0n;for(let mask=0;mask<2**E.length;mask++){let i=Array(n).fill(0),o=i.slice(),p=1n;for(let k=0;k<E.length;k++){let [u,v]=E[k],d=(mask>>k)&1;p*=W[k][d];if(d)[u,v]=[v,u];o[u]++;i[v]++}for(let v=0;v<n;v++){if(!i[v])p*=s;if(!o[v])p*=t}z+=p}return z}
function treeModel(n,E,W,s,t,dec){let deg=Array(n).fill(0);for(let [u,v] of E){deg[u]++;deg[v]++}let {bags,links}=dec;let q=bags.map(B=>{let st=[];for(let u of [-1,...B])for(let v of [-1,...B])if(u===-1||v===-1||u!==v)st.push([u,v]);return st});
 let owner=V=>{for(let i=bags.length-1;i>=0;i--)if(V.every(v=>bags[i].includes(v)))return i;throw Error('missing owner')};
 let ownV=Array.from({length:bags.length},()=>[]),ownE=ownV.map(()=>[]);for(let v=0;v<n;v++)ownV[owner([v])].push(v);E.forEach(([u,v],i)=>ownE[owner([u,v])].push(i));
 // Isolates use both actual status factors, and never use S/T marks.
 function val(mark,v){return mark[0]===v?1:mark[1]===v?2:0}
 function local(i){return q[i].map(mark=>{let x=1n;if(mark.some(v=>v>=0&&!deg[v]))return 0n;for(let v of ownV[i]){let a=val(mark,v);x*=!deg[v]?s*t:a===1?s-1n:a===2?t-1n:1n}for(let k of ownE[i]){let[u,v]=E[k],a=val(mark,u),b=val(mark,v);let f=0n;if(a!==2&&b!==1)f+=W[k][0];if(a!==1&&b!==2)f+=W[k][1];x*=f}return x})}
 let unary=bags.map((_,i)=>local(i)),edge=links.map(([i,j])=>({i,j,M:q[i].map(a=>q[j].map(b=>bags[i].every(v=>!bags[j].includes(v)||val(a,v)===val(b,v))?1n:0n))}));
 return{unary,edge,local,ownE,q};
}
function direct(T){let A=T.unary.map(()=>[]);for(let e of T.edge){A[e.i].push([e.j,e.M]);A[e.j].push([e.i,e.M[0].map((_,k)=>e.M.map(r=>r[k]))])}function f(i,p){let v=T.unary[i].slice();for(let[j,M]of A[i])if(j!==p){let u=f(j,i);v=v.map((a,k)=>a*M[k].reduce((z,x,l)=>z+x*u[l],0n))}return v}return f(0,-1).reduce(add,0n)}
function contract(T){ // degree-three path copies and a fixed contraction circuit.
 let A=T.unary.map(()=>[]), U=T.unary.map(a=>a.slice()),links=[];
 for(let e of T.edge){A[e.i].push([e.j,e.M,0]);A[e.j].push([e.i,e.M,1])}
 let map=U.map((_,i)=>[i]);for(let i=0;i<A.length;i++)if(A[i].length>3){let d=A[i].length;for(let j=1;j<d;j++){map[i].push(U.length);U.push(U[i].map(()=>1n))}for(let j=0;j<d-1;j++){let p=map[i][j],q=map[i][j+1];links.push([p,q,U[p].map((_,a)=>U[q].map((_,b)=>a===b?1n:0n))])}}
 for(let e of T.edge){let i=e.i,j=e.j;links.push([map[i][map[i].length===1?0:A[i].findIndex(a=>a[0]===j)],map[j][map[j].length===1?0:A[j].findIndex(a=>a[0]===i)],e.M])}
 let vals=[],ops=[],uses=[];function input(v){let id=vals.length;vals.push(v);uses.push(0);return id}function op(f,ids){for(let id of ids)if(++uses[id]>1)throw Error("factor fanout");let id=input(f(...ids.map(i=>vals[i])));ops.push([id,f,ids]);return id}
 let ui=U.map(input),ei=new Map();let adj=U.map(()=>new Set);function key(x,y){return x<y?x+','+y:y+','+x}function insert(x,y,id,flip=false){adj[x].add(y);adj[y].add(x);ei.set(key(x,y),{id,x:flip?y:x,y:flip?x:y})}function edge(x,y){let e=ei.get(key(x,y));return [e.id,e.x===x]}function at(M,i,j,f){return f?M[i][j]:M[j][i]}for(let[x,y,M]of links)insert(x,y,input(M));let alive=new Set(U.map((_,i)=>i));
 while(alive.size>1){let sel=new Set;for(let z of alive)if(adj[z].size<=2&&[...adj[z]].every(x=>!sel.has(x)))sel.add(z);let leaves=new Map;
 for(let z of sel){let N=[...adj[z]],x=N[0],[a,fa]=edge(x,z);if(N.length===1){let id=op((M,u)=>U[x].map((_,i)=>u.reduce((v,w,j)=>v+at(M,i,j,fa)*w,0n)),[a,ui[z]]);if(!leaves.has(x))leaves.set(x,[]);leaves.get(x).push(id)}else{let y=N[1],[b,fb]=edge(z,y),id=op((M,u,K)=>U[x].map((_,i)=>U[y].map((_,k)=>u.reduce((v,w,j)=>v+at(M,i,j,fa)*w*at(K,j,k,fb),0n))),[a,ui[z],b]);insert(x,y,id)}
 for(let v of N){adj[v].delete(z);ei.delete(key(v,z))}alive.delete(z)}
 for(let[x,L]of leaves)ui[x]=op((...P)=>P[0].map((_,i)=>P.reduce((v,u)=>v*u[i],1n)),[ui[x],...L])}
 let id=op(u=>u.reduce(add,0n),[ui[[...alive][0]]]);let from=new Map;for(let o of ops)for(let a of o[2])from.set(a,o);return{get:()=>vals[id],update(i,v){vals[i]=v;while(from.has(i)){let[o,f,A]=from.get(i);vals[o]=f(...A.map(a=>vals[a]));i=o}}}
}
let cases=0,updates=0,weighted=0;
for(let n=1;n<=5;n++){let all=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)all.push([i,j]);for(let h=0;h<2**all.length;h++){let E=all.filter((_,i)=>(h>>i)&1),dec=peo(n,E);if(!dec)continue;let W=E.map((_,k)=>[BigInt(1+(h+k)%3),BigInt(1+(h*3+k)%4)]);
 for(let[s,t]of [[0n,0n],[2n,3n]]){let T=treeModel(n,E,W,s,t,dec),C=contract(T),v=brute(n,E,W,s,t);if(v!==direct(T)||v!==C.get())throw Error("initial "+n+","+h);cases++;if(s!==0n)weighted++;
 for(let k=0;k<E.length;k++){let old=W[k].slice(),i=T.ownE.findIndex(a=>a.includes(k));for(let d=0;d<2;d++){W[k]=old.slice();W[k][d]=0n;C.update(i,T.local(i));if(C.get()!==brute(n,E,W,s,t))throw Error("pin "+n+","+h+","+k);updates++}W[k]=old;C.update(i,T.local(i));if(C.get()!==v)throw Error("restore")}}}}
let n=17,E=[];for(let i=1;i<17;i+=2)E.push([0,i],[0,i+1],[i,i+1]);let W=E.map(()=>[1n,1n]),dec=peo(n,E),T=treeModel(n,E,W,0n,0n,dec),C=contract(T),v=direct(T);if(C.get()!==v)throw Error("high-degree initial");for(let k=0;k<E.length;k++){W[k][0]=0n;let i=T.ownE.findIndex(a=>a.includes(k));T.unary[i]=T.local(i);C.update(i,T.unary[i]);if(C.get()!==direct(T))throw Error("high-degree update");updates++}
console.log({cases,weighted,updates,degreeThreeCopy:true,allExact:true});
