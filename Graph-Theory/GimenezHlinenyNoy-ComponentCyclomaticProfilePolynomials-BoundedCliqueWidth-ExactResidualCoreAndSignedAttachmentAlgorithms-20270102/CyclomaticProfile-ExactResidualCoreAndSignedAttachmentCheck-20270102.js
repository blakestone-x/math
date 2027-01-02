// Exact residual-core type/ordered-join regression. JavaScript BigInt.
// Test compressed histogram counting of minimum-degree-two components.
const leaf=i=>({t:"l",i}),un=(a,b)=>({t:"u",a,b}),join=(a,i,k)=>({t:"j",a,i,k}),rel=(a,i,k)=>({t:"r",a,i,k});
const permutations=n=>{let a=[];function rec(s,t){if(s.length===n)a.push(s);else for(let i=0;i<n;i++)if(!(t>>i&1))rec([...s,i],t|1<<i)}rec([],0);return a};
const perms=Array.from({length:7},(_,i)=>permutations(i));const memo=new Map();
function canon(B,c,V,E){
 const raw=JSON.stringify([B,c,V,E]);if(memo.has(raw))return memo.get(raw);
 let best=null;
 for(const p of perms[V.length]){const W=p.map(i=>V[i]),f=Array(V.length);p.forEach((x,i)=>f[x]=i);
 let F=E.map(([x,y])=>[f[x],f[y]].sort((a,b)=>a-b)).sort((a,b)=>a[0]-b[0]||a[1]-b[1]);
 let key=JSON.stringify([B,c,W,F]);if(best===null||key<best)best=key}
 memo.set(raw,best);return best
}
function put(M,H,z){if(!z)return;H.sort();const k=JSON.stringify(H);if(!M.has(k))M.set(k,[H,0n]);M.get(k)[1]+=z}
function factorial(b){let z=1n;for(let i=2;i<=b;i++)z*=BigInt(i);return z}
function one(H,target,i,k){
 let ans=[];const P=H.map(JSON.parse);
 for(let a=0;a<P.length;a++)for(let b=0;b<P.length;b++){
 const [B1,c1,V1,E1]=P[a], [B2,c2,V2,E2]=P[b];
 for(let x=0;x<V1.length;x++)if(V1[x][0]===i)for(let y=0;y<V2.length;y++)if(V2[y][0]===k){
 let B,c,V,E,xi=x,yi;
 if(a===b){if(E1.some(([u,v])=>(u===x&&v===y)||(u===y&&v===x)))continue;B=B1;c=c1+1;V=V1.map(z=>z.slice());E=E1.map(z=>z.slice());yi=y}
 else{B=B1+B2;c=c1+c2;V=V1.concat(V2).map(z=>z.slice());E=E1.concat(E2.map(([u,v])=>[u+V1.length,v+V1.length])).map(z=>z.slice());yi=y+V1.length}
 if(B>2*target-2||c>target)continue;
 E.push([xi,yi]);V[xi][1]--;V[yi][1]--;let map=[],W=[];
 V.forEach((z,l)=>{map[l]=z[1]?W.length:-1;if(z[1])W.push(z)});
 E=E.filter(([u,v])=>map[u]>=0&&map[v]>=0).map(([u,v])=>[map[u],map[v]]);
 if(W.reduce((s,z)=>s+z[1],0)!==B+2-2*c)throw Error("residual identity");
 const H2=H.filter((_,l)=>l!==a&&l!==b);
 if(!W.length){if(c!==target)continue;ans.push([H2,1])}else{H2.push(canon(B,c,W,E));ans.push([H2,0])}
 }}return ans
}
function dp(e,target,a,v){
 let M=new Map();
 if(e.t==="l"){for(let d=2;d<=2*target;d++)put(M,[canon(d-2,0,[[e.i,d]],[])],1n);return M}
 let A=dp(e.a,target,a,v);
 if(e.t==="u"){let B=dp(e.b,target,a,v);for(let[H,x]of A.values())for(let[I,y]of B.values())put(M,H.concat(I),x*y);return M}
 if(e.t==="r"){for(let[H,x] of A.values())put(M,H.map(t=>{let[B,c,V,E]=JSON.parse(t);return canon(B,c,V.map(([i,r])=>[i===e.i?e.k:i,r]),E)}),x);return M}
 for(let[H,x]of A.values())put(M,H.slice(),x);
 for(let b=1;A.size;b++){
 let D=new Map();for(let[H,x]of A.values())for(const[I,closed]of one(H,target,e.i,e.k))put(D,I,x*v*(closed?a:1n));
 let f=factorial(b);
 for(let[H,x]of D.values()){if(x%f)throw Error("factorial divisibility");put(M,H.slice(),x/f)}
 A=D;if(b>100)throw Error("nontermination")
 }return M
}
function graph(e){if(e.t==="l")return [[e.i],[]];let[A,E]=graph(e.a);if(e.t==="u"){let[B,F]=graph(e.b);return[A.concat(B),E.concat(F.map(([x,y])=>[x+A.length,y+A.length]))]}if(e.t==="r")return[A.map(x=>x===e.i?e.k:x),E];let F=E.slice();for(let i=0;i<A.length;i++)for(let j=i+1;j<A.length;j++)if((A[i]===e.i&&A[j]===e.k)||(A[i]===e.k&&A[j]===e.i)){if(E.some(([x,y])=>x===i&&y===j))throw Error("redundant");F.push([i,j])}return[A,F]}
function brute(e,target,a,v){const[A,E]=graph(e);let Z=0n;for(let m=0;m<2**E.length;m++){
 let p=A.map((_,i)=>i),N=A.map(()=>1),C=A.map(()=>0),d=A.map(()=>0),b=0;
 const find=i=>p[i]===i?i:(p[i]=find(p[i]));
 for(let k=0;k<E.length;k++)if(m>>k&1){let [u,w]=E[k];d[u]++;d[w]++;b++;let x=find(u),y=find(w);if(x!==y){p[y]=x;N[x]+=N[y];C[x]+=C[y]}C[x]++}
 if(d.some(x=>x<2))continue;let h=0,ok=true;for(let i=0;i<A.length;i++)if(p[i]===i){h++;if(C[i]-N[i]+1!==target)ok=false};if(ok)Z+=a**BigInt(h)*v**BigInt(b)
 }return Z}
let seed=7613;const rnd=n=>{seed=(Math.imul(1664525,seed)+1013904223)>>>0;return (seed>>>8)%n};
function mk(n){if(n===1)return leaf(rnd(3));let s=1+rnd(n-1),e=un(mk(s),mk(n-s));for(let z=0;z<3;z++){let i=rnd(3),k=rnd(3);if(i===k)continue;if(rnd(2))e=rel(e,i,k);else{let[A,E]=graph(e);if(!E.some(([x,y])=>(A[x]===i&&A[y]===k)||(A[y]===i&&A[x]===k)))e=join(e,i,k)}}return e}
let cases=0,nonzero=0,subsets=0;
function run(e,j){let[A,E]=graph(e);let x=dp(e,j,3n,2n).get("[]")?.[1]??0n,y=brute(e,j,3n,2n);if(x!==y)throw Error(JSON.stringify(e)+" "+j+" "+x+" "+y);cases++;if(x)nonzero++;subsets+=2**E.length}
for(let n=1;n<=6;n++)for(let t=0;t<12;t++){let e=mk(n);run(e,1);if(n<=5)run(e,2)}
let e=leaf(0);
for(let n=2;n<=6;n++){e=rel(join(un(e,leaf(1)),0,1),1,0);run(e,1);if(n<=5){run(e,2);if(n<=4)run(e,3)}}
function literal(n,E){let e=leaf(0);for(let i=1;i<n;i++)e=un(e,leaf(i));for(const[x,y]of E)e=join(e,x,y);return e}
for(const [n,E] of [
 [6,[[0,1],[1,2],[0,2],[3,4],[4,5],[3,5]]],
 [6,[[0,1],[1,2],[0,2],[3,4],[4,5],[3,5],[2,3]]],
 [5,[[0,1],[1,2],[0,2],[0,3],[3,4],[0,4]]],
 [5,[[0,2],[0,3],[0,4],[1,2],[1,3],[1,4]]],
 [4,[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]],
 [5,[[0,1],[0,2],[0,3],[0,4],[1,2],[1,3],[1,4],[2,3],[3,4]]],
])for(let j=1;j<=3;j++)run(literal(n,E),j)
console.log("PASS",cases,"core-DP cases",nonzero,"nonzero",subsets,"brute edge subsets",memo.size,"canonical input types");

// Independent signed attachment and marked-union identity regression.
// All graphs n<=4, 32 fixed random n=5 graphs; two evaluations each.
const pop=x=>{let z=0;for(;x;x&=x-1)z++;return z}
function subs(S){let a=[];for(let T=S;;T=(T-1)&S){a.push(T);if(!T)break}return a}
function determinant(G,S,v){let ids=[];for(let i=0;i<G.length;i++)if(S>>i&1)ids.push(i);
 let z=0n;for(const P of perms[ids.length]){let ok=true,sg=1;for(let i=0;i<P.length;i++){if(!G[ids[i]][ids[P[i]]])ok=false;for(let j=i+1;j<P.length;j++)if(P[i]>P[j])sg=-sg}if(ok)z+=BigInt(sg)*v**BigInt(ids.length)}return z
}
function allEdges(G,S){let E=[];for(let i=0;i<G.length;i++)if(S>>i&1)for(let j=i+1;j<G.length;j++)if((S>>j&1)&&G[i][j])E.push([i,j]);return E}
function counts(G,S,E,F){let p=G.map((_,i)=>i),N=G.map((_,i)=>S>>i&1),C=G.map(()=>0),d=G.map(()=>0),m=0;const find=i=>p[i]===i?i:(p[i]=find(p[i]));for(let k=0;k<E.length;k++)if(F>>k&1){let [u,w]=E[k];d[u]++;d[w]++;m++;let x=find(u),y=find(w);if(x!==y){p[y]=x;N[x]+=N[y];C[x]+=C[y]}C[x]++}
 let beta=[];for(let i=0;i<G.length;i++)if((S>>i&1)&&p[i]===i)beta.push(C[i]-N[i]+1);return [beta,d,m]}
function profile(G,q,v){let S=(1<<G.length)-1,E=allEdges(G,S),Z=0n;for(let F=0;F<2**E.length;F++){let[c,d,m]=counts(G,S,E,F),w=v**BigInt(m);for(let j of c)if(j<q.length)w*=q[j];Z+=w}return Z}
function marked(G,q,v){const n=G.length,All=(1<<n)-1,a=q.map(x=>x-1n),L=q.length;const memoK=new Map();
 function K(U,j){let id=U*L+j;if(memoK.has(id))return memoK.get(id);const deg=G.map(row=>row.reduce((s,x,k)=>s+((U>>k&1)?x:0),0));let Z=0n;
 if(j===0){function match(T){if(!T)return 1n;let i=0;while(!(T>>i&1))i++;let R=T^(1<<i),z=(a[0]+v*BigInt(deg[i]))*match(R);for(let y=i+1;y<n;y++)if((R>>y&1)&&G[i][y])z-=a[0]*v*match(R^(1<<y));return z}
 for(let S of subs(U))Z+=BigInt(pop(S)%2?-1:1)*determinant(G,S,v)*match(U^S)
 }else{for(let D of subs(U)){let E=allEdges(G,D),z=0n;for(let F=0;F<2**E.length;F++){let[c,d,m]=counts(G,D,E,F);if(c.some(x=>x!==j)||d.some((x,i)=>(D>>i&1)&&x<2))continue;z+=a[j]**BigInt(c.length)*v**BigInt(m)}
 if(!z)continue;let A=0n;for(let S of subs(U^D)){let w=BigInt(pop(S)%2?-1:1)*determinant(G,S,v);for(let i=0;i<n;i++)if((U^D^S)>>i&1)w*=v*BigInt(deg[i]);A+=w}Z+=z*A
 }}memoK.set(id,Z);return Z}
 function distribute(j,remaining){if(j===L)return(1n+v)**BigInt(allEdges(G,remaining).length);let z=0n;for(let U of subs(remaining))z+=K(U,j)*distribute(j+1,remaining^U);return z}
 return distribute(0,All)}
let profChecks=0;
for(let n=0;n<=5;n++){let edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);let M=2**edges.length;for(let t=0;t<(n<5?M:32);t++){let m=n<5?t:rnd(M),G=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<edges.length;i++)if(m>>i&1){let[x,y]=edges[i];G[x][y]=G[y][x]=1}
 for(const[q,v]of [[[3n,2n,4n],2n],[[0n,-1n,1n],-1n]]){let x=marked(G,q,v),y=profile(G,q,v);if(x!==y)throw Error("joint profile "+n+" "+m+" "+x+" "+y);profChecks++}
}}
console.log("PASS",profChecks,"exact signed attachment/marked-union joint profile evaluations");