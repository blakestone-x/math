// Exact finite diagnostics for cactus graphical symplectic matroids.
"use strict";
let rng=0x9e3779b9; function rnd(n){rng^=rng<<13;rng^=rng>>>17;rng^=rng<<5;return (rng>>>0)%n}
const mul=(a,b)=>{let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&4)a^=7}return z};
function rank(cols,n,q){let A=cols.map(x=>x.slice()),r=0;for(let i=0;i<n && r<A.length;i++){let k=r;while(k<A.length&&!A[k][i])k++;if(k===A.length)continue;[A[r],A[k]]=[A[k],A[r]];let inv=q===2?1:(A[r][i]===1?1:A[r][i]===2?3:2);for(let j=i;j<n;j++)A[r][j]=mul(A[r][j],inv);for(let h=r+1;h<A.length;h++){let c=A[h][i];if(c)for(let j=i;j<n;j++)A[h][j]^=mul(c,A[r][j])}r++}return r}
function build(blocks){let n=1,E=[],C=[];for(const [a,len]of blocks){if(a>=n)throw Error("bad a");if(len===0){E.push([a,n++,-1]);continue}let V=[a];for(let j=1;j<len;j++)V.push(n++);let id=C.length,es=[];for(let j=0;j<len;j++){es.push(E.length);E.push([V[j],V[(j+1)%len],id])}C.push({V,es})}return {n,E,C}}
function ports(G){const {n,E,C}=G;return C.map((B,i)=>B.V.filter(a=>{let seen=new Set([a]),Q=[a];while(Q.length){let u=Q.pop();for(const [v,w,k]of E)if(k!==i&&(v===u||w===u)){if(k>=0)return true;let x=v===u?w:v;if(!seen.has(x)){seen.add(x);Q.push(x)}}}return false}))}
// Ground truth uses connected selected components and count of selected edges/vertices,
// with star parity of full original cycle (unique in unicyclic selection).
function chow(G,sel){const {n,E,C}=G;let pa=Array.from({length:n},(_,i)=>i),root=x=>pa[x]===x?x:pa[x]=root(pa[x]);for(let i=0;i<E.length;i++)if(sel[i]){let [u,v]=E[i];pa[root(u)]=root(v)}let V=Array(n).fill(0),M=V.slice(),odd=V.slice();for(let i=0;i<n;i++)V[root(i)]++;for(let i=0;i<E.length;i++)if(sel[i])M[root(E[i][0])]++;for(let B of C)if(B.es.every(i=>sel[i]))odd[root(B.V[0])]^=B.es.reduce((s,i)=>s^(sel[i]===2),0);return V.every((v,i)=>!v||M[i]===v-1||M[i]===v&&odd[i]===1)}
function construct(G,q,P){let {n,E,C}=G;let k=q===2?1:2;if(P.some(p=>p.length>k))return null;let root=C.length?(P[0][0]??C[0].V[0]):0;let dist=Array(n).fill(Infinity),Q=[root];dist[root]=0;for(let i=0;i<Q.length;i++){let u=Q[i];for(let [v,w]of E)if(v===u||w===u){let x=v===u?w:v;if(dist[x]===Infinity){dist[x]=dist[u]+1;Q.push(x)}}}let shifts=C.map((B,i)=>{let a=B.V.reduce((a,b)=>dist[a]<dist[b]?a:b),b=P[i].find(v=>v!==a),x=Array(n).fill(0);if(b===undefined)x[a]=1;else{x[a]=2;x[b]=3}return x});return E.map(([u,v,k])=>{let x=Array(n).fill(0);x[u]^=1;x[v]^=1;return [x,k<0?x.slice():x.map((v,i)=>v^shifts[k][i])]})}
let counts={fixtures:0,positive:0,negative:0,admissible:0,independent:0,isotropy:0,rank:0,GF2:0,GF4:0};let cases=[
 [[0,3],[0,3],[1,3]],[[0,3],[0,3],[1,3],[2,3]],[[0,3],[0,3]],[[0,2],[0,1],[1,1]],[[0,3],[0,1],[1,1],[2,1]],[[0,0],[1,3],[3,0],[4,2]],[[0,1],[0,1],[0,0],[1,2]],[[0,4],[0,1],[2,1]],[[0,4],[1,2],[3,2]],[[0,0],[1,0],[0,0]],[[0,4]],[[0,1]]];
for(let f=0;f<110;f++){let B=[],n=1,m=0,target=3+rnd(7);while(m<target){let a=rnd(n),k=rnd(5);if(k===0){B.push([a,0]);n++;m++}else{let len=Math.min(k,target-m);B.push([a,len]);n+=len-1;m+=len}}cases.push(B)}
for(let B of cases){let G=build(B),P=ports(G);counts.fixtures++;for(let q of [2,4]){let H=construct(G,q,P);if(!H){counts.negative++;continue}counts.positive++;counts[q===2?"GF2":"GF4"]++;let n=G.n,m=G.E.length;
 for(let i=0;i<n;i++)for(let j=0;j<n;j++){let z=0;for(let [x,y]of H)z^=mul(x[i],y[j])^mul(y[i],x[j]);if(z)throw Error("isotropy");counts.isotropy++}
 if(rank(H.flat(),n,q)!==(G.C.length?n:n-1))throw Error("rank");counts.rank++;
 let sel=Array(m).fill(0);for(let j=0;j<3**m;j++){let x=j,cols=[];for(let i=0;i<m;i++){sel[i]=x%3;x=Math.floor(x/3);if(sel[i])cols.push(H[i][sel[i]-1])}
 let expected=chow(G,sel),actual=rank(cols,n,q)===cols.length;if(expected!==actual)throw Error(JSON.stringify({B,q,P,sel,expected,actual}));counts.admissible++;if(expected)counts.independent++}
}}
console.log(JSON.stringify(counts));
