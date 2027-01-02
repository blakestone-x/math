// Exact finite directed weighted-price saturation diagnostic.
let seed=42422771;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function caps(n,A,D){let K=Array(n).fill(0),P=K.slice(),reach=Array.from({length:n},(_,v)=>Array.from({length:n},(_,w)=>v===w)),mn=Array(n).fill(Infinity);
for(let [u,v,r,c] of A){reach[u][v]=true;mn[u]=Math.min(mn[u],c);mn[v]=Math.min(mn[v],c);}for(let z=0;z<n;z++)for(let u=0;u<n;u++)for(let v=0;v<n;v++)reach[u][v]||=reach[u][z]&&reach[z][v];
for(let x=0;x<n;x++)if(D[x]){let R=Array(n).fill(Infinity);R[x]=1;for(let h=0;h<n-1;h++)for(let [u,v,r] of A)R[u]=Math.min(R[u],r*R[v]);let S=Array(n).fill(Infinity);S[x]=0;for(let u of Array.from({length:n},(_,i)=>i).filter(v=>Number.isFinite(R[v])).sort((i,j)=>R[i]-R[j]))if(u!==x){for(let [a,v,r,c] of A)if(a===u&&r*R[v]===R[u])S[u]=Math.min(S[u],c*R[v]+S[v]);if(!Number.isFinite(S[u]))throw Error("fallback");}
for(let v=0;v<n;v++)if(Number.isFinite(R[v])){K[v]+=D[x]*R[v];P[v]+=D[x]*S[v];}}
let B=K.map((k,x)=>k? k+Math.max(0,...P.map((p,v)=>reach[v][x]?Math.floor(p/mn[x]):0)):0);
return {K,P,B,reach};}
function best(C,D,A,B=null){let memo=new Map,n=C.length;
function rec(S,I,O){if(S.every((x,v)=>x>=D[v]))return 0;let key=S.join(",")+(B?"|"+I.join(",")+"|"+O.join(","):"");if(memo.has(key))return memo.get(key);let opt=Infinity;for(let [u,v,r,c] of A)if(S[u]>=r&&(!B||(I[v]<B[v]&&O[u]<B[u]))){let T=S.slice();T[u]-=r;T[v]++;I[v]++;O[u]++;opt=Math.min(opt,c+rec(T,I,O));I[v]--;O[u]--;}memo.set(key,opt);return opt;}
return rec(C,Array(n).fill(0),Array(n).fill(0));}
let checked=0,yes=0,noall=0,active=0,costbound=0;for(let z=0;z<1200;z++){let n=2+rnd(2),A=[];for(let u=0;u<n;u++)for(let v=0;v<n;v++)if(u!==v&&rnd(3)>0)A.push([u,v,2+rnd(3),1+rnd(5)]);
let C=Array(n).fill(0),D=C.slice();for(let t=0,k=rnd(14);t<k;t++)C[rnd(n)]++;for(let t=0,k=1+rnd(3);t<k;t++)D[rnd(n)]++;
let {K,P,B,reach}=caps(n,A,D);for(let u=0;u<n;u++){let tv=D.reduce((s,d,x)=>s+(reach[u][x]?d:0),0),cm=Math.max(0,...A.map(x=>x[3]));if(P[u]>cm*(K[u]-tv))throw Error("price bound");costbound++;}
let x=best(C,D,A),y=best(C,D,A,B);if(x!==y)throw Error(JSON.stringify({C,D,A,K,P,B,x,y}));checked++;yes+=Number.isFinite(x);noall+=D.some((d,v)=>d&&reach.some(L=>!L[v]));active+=B.some((b,v)=>b<C.reduce((s,x)=>s+x,0)&&K[v]>0);}
console.log("PASS",{checked,yes,noall,active,costbound});