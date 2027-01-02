{
// Truncated-degree joined incidence-choice exact regressions.
function fac(n){let r=1n;for(let i=1;i<=n;i++)r*=BigInt(i);return r}
function bin(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return r}
const capOK=(c,b=1)=>c[0]===1||c[1]>=b,consume=(c,b=1)=>[c[0],Math.max(0,c[1]-b)];
const key=x=>JSON.stringify(x),sort=A=>A.map(z=>z.slice()).sort((a,b)=>key(a).localeCompare(key(b)));
function put(M,s,v){const k=key(s);if(!M.has(k))M.set(k,[s,0n]);M.get(k)[1]+=v}
function cats(A){let M=new Map();for(let a of A){let k=key(a);if(!M.has(k))M.set(k,[a,0]);M.get(k)[1]++}return [...M.values()]}
function removeOne(A,x){let j=A.findIndex(z=>key(x)===key(z));if(j<0)throw Error("remove");return A.filter((_,i)=>i!==j)}
function rowHist(L,R,v=2n){let A=new Map();put(A,[sort(L),[],sort(R)],1n);
 for(let step=0;step<L.length;step++){let B=new Map();for(const [[X,Y,Z],weight]of A.values())for(const[x,cx]of cats(X)){
 let C=cats(Z);function rec(t,z,b,w){if(t===C.length){if(!capOK(x,b))return;put(B,[sort(removeOne(X,x)),sort(Y.concat([consume(x,b)])),sort(z)],weight*BigInt(cx)*w*v**BigInt(b));return}
 let[y,cy]=C[t];for(let p=0;p<=(capOK(y)?cy:0);p++)rec(t+1,z.concat(Array(cy-p).fill(y),Array(p).fill(consume(y))),b+p,w*bin(cy,p))}
 rec(0,[],0,1n)
 }A=B}
 let out=new Map(),f=fac(L.length);for(const[[X,Y,Z],w]of A.values()){if(w%f)throw Error("row factorial");put(out,[Y,Z],w/f)}return out}
function rowBrute(L,R,v=2n){let A=new Map(),E=[];for(let i=0;i<L.length;i++)for(let j=0;j<R.length;j++)E.push([i,j]);for(let m=0;m<2**E.length;m++){
 let X=L.map(x=>x.slice()),Y=R.map(y=>y.slice()),b=0,ok=true;for(let t=0;t<E.length;t++)if(m>>t&1){let[i,j]=E[t];if(!capOK(X[i])||!capOK(Y[j])){ok=false;break}X[i]=consume(X[i]);Y[j]=consume(Y[j]);b++}if(ok)put(A,[sort(X),sort(Y)],v**BigInt(b))
 }return A}
function arrowHist(L,R,v=2n){let A=new Map(),Z=new Map();put(A,[sort(L),sort(R)],1n);
 for(let b=0;A.size;b++){let f=fac(b),B=new Map();for(const[[X,Y],w]of A.values()){
 if(w%f)throw Error("arrow factorial");put(Z,[X,Y],w/f);
 for(let dir=0;dir<2;dir++){let U=dir?Y:X,V=dir?X:Y;
 for(const[u,cu]of cats(U))if(u[2])for(const[t,ct]of cats(V))if(capOK(t)){
 let U1=sort(removeOne(U,u).concat([[u[0],u[1],0]])),V1=sort(removeOne(V,t).concat([[...consume(t),t[2]]]));
 put(B,dir?[V1,U1]:[U1,V1],w*v*BigInt(cu*ct))
 }}
 }A=B}return Z}
function arrowBrute(L,R,v=2n){let S=[];L.forEach((x,i)=>{if(x[2])S.push([0,i])});R.forEach((x,i)=>{if(x[2])S.push([1,i])});let A=new Map();
 function rec(t,X,Y,b){if(t===S.length){put(A,[sort(X),sort(Y)],v**BigInt(b));return}let[dir,i]=S[t],U=dir?Y:X,V=dir?X:Y;
 rec(t+1,X,Y,b);
 for(let j=0;j<V.length;j++)if(capOK(V[j])){let U1=U.map(x=>x.slice()),V1=V.map(x=>x.slice());U1[i][2]=0;V1[j]=[...consume(V1[j]),V1[j][2]];rec(t+1,dir?V1:U1,dir?U1:V1,b+1)}}
 rec(0,L,R,0);return A}
function cmp(A,B){if(A.size!==B.size)throw Error("state count "+A.size+" "+B.size);for(const[k,[s,w]]of A)if(B.get(k)?.[1]!==w)throw Error("coefficient mismatch")}
let seed=9137;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return(seed>>>8)%n};let tests=0;
for(let p=0;p<=4;p++)for(let q=0;q<=4;q++)if(p*q<=12)for(let t=0;t<13;t++){let L=Array.from({length:p},()=>[rnd(2),rnd(3)]),R=Array.from({length:q},()=>[rnd(2),rnd(3)]);cmp(rowHist(L,R,-2n),rowBrute(L,R,-2n));let X=L.map(x=>[...x,rnd(2)]),Y=R.map(x=>[...x,rnd(2)]);cmp(arrowHist(X,Y,-2n),arrowBrute(X,Y,-2n));tests++}
console.log("PASS",tests,"full outside row and arrow successor histogram pairs");
}
{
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


// Independent full degree-weighted signed profile comparison.
function degreeBrute(G,q,v,W,D){let S=(1<<G.length)-1,E=allEdges(G,S),Z=0n;for(let F=0;F<2**E.length;F++){let[c,d,m]=counts(G,S,E,F),w=v**BigInt(m);for(let j of c)if(j<q.length)w*=q[j];for(let i=0;i<G.length;i++)w*=W[i][Math.min(d[i],D)];Z+=w}return Z}
function degreeMarked(G,q,v,W,D){const n=G.length,All=(1<<n)-1,a=q.map(x=>x-1n),L=q.length,memoK=new Map(),memoW=new Map();
 function weight(U,d){let z=1n;for(let i=0;i<n;i++)if(U>>i&1)z*=W[i][Math.min(d[i],D)];return z}
 function outside(U){if(memoW.has(U))return memoW.get(U);let E=allEdges(G,U),z=0n;for(let F=0;F<2**E.length;F++){let[c,d,m]=counts(G,U,E,F);z+=v**BigInt(m)*weight(U,d)}memoW.set(U,z);return z}
 function K(U,j){let id=U*L+j;if(memoK.has(id))return memoK.get(id);let Z=0n;
 function arrows(T,d,roots){if(!T)return weight(U,d);let i=0;while(!(T>>i&1))i++;let R=T^(1<<i),z=roots?a[0]*arrows(R,d,roots):0n;
 for(let y=0;y<n;y++)if((U>>y&1)&&G[i][y]){let e=d.slice();e[i]++;e[y]++;z+=v*arrows(R,e,roots)}return z}
 function matching(T,d,O){if(!T)return arrows(O,d,true);let i=0;while(!(T>>i&1))i++;let R=T^(1<<i),z=matching(R,d,O|(1<<i));
 for(let y=i+1;y<n;y++)if((R>>y&1)&&G[i][y]){let e=d.slice();e[i]++;e[y]++;z-=a[0]*v*matching(R^(1<<y),e,O)}return z}
 if(j===0){for(let S of subs(U)){let d=Array(n).fill(0);for(let i=0;i<n;i++)if(S>>i&1)d[i]=2;Z+=BigInt(pop(S)%2?-1:1)*determinant(G,S,v)*matching(U^S,d,0)}}
 else for(let C of subs(U)){let E=allEdges(G,C);for(let F=0;F<2**E.length;F++){let[c,d,m]=counts(G,C,E,F);if(c.some(x=>x!==j)||d.some((x,i)=>(C>>i&1)&&x<2))continue;let A=0n;for(let S of subs(U^C)){let d1=d.slice();for(let i=0;i<n;i++)if(S>>i&1)d1[i]+=2;A+=BigInt(pop(S)%2?-1:1)*determinant(G,S,v)*arrows(U^C^S,d1,false)}Z+=a[j]**BigInt(c.length)*v**BigInt(m)*A}}
 memoK.set(id,Z);return Z}
 function distribute(j,remaining){if(j===L)return outside(remaining);let z=0n;for(let U of subs(remaining))z+=K(U,j)*distribute(j+1,remaining^U);return z}
 return distribute(0,All)}
let degChecks=0;
for(let n=0;n<=5;n++){let edges=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);let M=2**edges.length;for(let t=0;t<(n<5?M:24);t++){let m=n<5?t:rnd(M),G=Array.from({length:n},()=>Array(n).fill(0));for(let i=0;i<edges.length;i++)if(m>>i&1){let[x,y]=edges[i];G[x][y]=G[y][x]=1}
 for(let D=1;D<=3;D++){let W=Array.from({length:n},()=>Array.from({length:D+1},()=>BigInt(rnd(5)-2)));let q=[3n,2n,-1n],v=2n,x=degreeMarked(G,q,v,W,D),y=degreeBrute(G,q,v,W,D);if(x!==y)throw Error("degree-weighted profile "+n+" "+m+" "+D+" "+x+" "+y);degChecks++}
}}
console.log("PASS",degChecks,"full degree-weighted signed joint profile evaluations");
}
