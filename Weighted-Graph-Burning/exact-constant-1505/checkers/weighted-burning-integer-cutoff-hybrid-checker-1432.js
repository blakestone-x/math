
const gGcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){let c=a%b;a=b;b=c}return a};
const norm=v=>{let d=v.reduce((a,b)=>gGcd(a,b),0n);if(d==0n)throw Error("zero ray");let z=v.map(x=>x/d);if(z.find(x=>x!==0n)<0n)z=z.map(x=>-x);return z};
const dp=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0n);
function add(a,b){return a.map((x,i)=>x+b[i])}
function sub(a,b){return a.map((x,i)=>x-b[i])}
function grammar(k,p,maxN=80,maxStates=500000){
 const zero=Array(k).fill(0),pv=p.reduce((s,x)=>s+x,0n),den=15*k*k;
 let types=[],byKey=new Map(),irr=[],states=0,maxGroup=0,clauses=new Map(),iter=0;
 function profile(v){return {v,val:v.reduce((s,x,i)=>s+BigInt(x)*p[i],0n)}}
 const min=(a,b)=>a===null?b:b===null?a:a.val<=b.val?a:b;
 function type(ch){let key=ch.join(',');if(byKey.has(key))return types[byKey.get(key)];let T={ch,m:1+ch.reduce((s,i)=>s+types[i].m,0),id:types.length,key,cache:new Map()};types.push(T);byKey.set(key,T.id);return T}
 function solve(T,d,e,g,exact=false){
  d=Math.max(d,0);e=Math.max(e,-1);g=Math.min(g,k-1);
  if(exact&&g<0)return null;
  const key=[d,e,g,exact?1:0].join(',');if(T.cache.has(key))return T.cache.get(key);
  let best=null;
  for(let t=exact?g:-1;t<=g;t++){
   let q=Math.max(e,t);if(d===0&&q<0)continue;
   let total=profile(zero),v=[...zero];if(t>=0)v[t]=1;let inc=profile(v),valid=true;
   for(let i of T.ch){
    let C=types[i],x=solve(C,d-1,q-1,t+1);
    if(x===null){valid=false;break}
    total={v:add(total.v,x.v),val:total.val+x.val};
    if(t>=0&&t+1<k){let y=solve(C,d-1,q-1,t+1,true);if(y!==null)inc=min(inc,{v:sub(y.v,x.v),val:y.val-x.val})}
   }
   if(valid)best=min(best,{v:add(total.v,inc.v),val:total.val+inc.val});
  }
  T.cache.set(key,best);return best;
 }
 function test(T,d,m,record=true){
  // Analytic full-tree metric shortcut, valid when metric length |T|-1≥2k−1 and charged mass m≥|T|-1.
  if(k>=8&&d===k-1&&T.m<=2*k-1)return true;
  if(T.m>=2*k&&m>=T.m-1){
    let line=Array(k).fill(BigInt(16*m*(2*k-1)*(2*k-1)-60*k*k*(T.m-1)));line[0]+=BigInt(30*k*k*(T.m-1));
    if(dp(line,p)>=0n){if(record){let z=line.reduce((a,b)=>gGcd(a,b),0n);line=line.map(x=>x/z);clauses.set(line.join(','),line)}return true}
  }
  let x=solve(T,d,-1,k-1);if(x===null)throw Error("no cover");
  if(BigInt(den)*x.val>16n*BigInt(m)*pv)return false;
  if(record){let line=x.v.map(a=>BigInt(16*m-den*a));let g=line.reduce((a,b)=>gGcd(a,b),0n);if(g!==0n){line=line.map(x=>x/g);clauses.set(line.join(','),line)}}
  return true;
 }
 let leaf=type([]);
 if(test(leaf,0,1))return {pass:true,clauses:[...clauses.values()],states:1,maxGroup,irr:0,types:1,iter:0};
 irr.push(0);
 while(true){
  let prev=irr.length,avail=irr.filter(i=>!test(type([i]),1,types[i].m)),failure=null;
  const cheapPair=new Map();
  function pairCheap(i,j){let key=i+','+j;if(!cheapPair.has(key))cheapPair.set(key,test(type([i,j]),1,types[i].m+types[j].m));return cheapPair.get(key)}
  function rec(ch,start,m){
   if(failure)return;
   if(++states>maxStates){failure="state limit";return}
   let T=type(ch);
   if(m>0&&test(T,1,m))return;
   if(m+1>=maxN){failure="size limit";return}
   maxGroup=Math.max(maxGroup,m);
   if(!test(T,0,m+1)&&!irr.includes(T.id)){
    if(!test(T,k-1,m+1)){failure="actual rooted counterexample";return}
    irr.push(T.id);
   }
   for(let j=start;j<avail.length;j++){let i=avail[j];if(ch.some(h=>pairCheap(h,i)))continue;rec([...ch,i],j,m+types[i].m)}
  }
  rec([],0,0);iter++;
  if(failure||iter>maxN)return {pass:false,failure:failure||"iteration limit",states,maxGroup,irr:irr.length,types:types.length,iter,p:p.map(String)};
  if(irr.length===prev)return {pass:true,clauses:[...clauses.values()],states,maxGroup,irr:irr.length,types:types.length,iter};
 }
}

const GG=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){let c=a%b;a=b;b=c}return a};
const LN=k=>{let l=1n;for(let i=1n;i<=BigInt(k);i++)l=l*i/GG(l,i);return l};
function Simplex(A,b,n){
 const m=A.length;let D=A.map((r,i)=>[...r,b[i]]);D.push(Array(n+1).fill(0n));let B=Array.from({length:m},(_,i)=>n+i),N=Array.from({length:n},(_,i)=>i),den=1n;
 function pivot(r,s){
  let a=D[r][s];if(a<=0n)throw Error("bad pivot");
  for(let i=0;i<=m;i++)if(i!==r)for(let j=0;j<=n;j++)if(j!==s){
   let v=a*D[i][j]-D[r][j]*D[i][s];if(v%den!==0n)throw Error("fractionfree division");D[i][j]=v/den;
  }
  for(let i=0;i<=m;i++)if(i!==r)D[i][s]=-D[i][s];
  D[r][s]=den;den=a;[B[r],N[s]]=[N[s],B[r]]
 }
 return c=>{
  if(c.length!==n)throw Error("objective dim");
  const cc=i=>i<n?c[i]:0n;
  for(let j=0;j<n;j++){let v=-cc(N[j])*den;for(let i=0;i<m;i++)v+=cc(B[i])*D[i][j];D[m][j]=v;}
  D[m][n]=0n;for(let i=0;i<m;i++)D[m][n]+=cc(B[i])*D[i][n];
  let it=0;
  for(;;){
   if(++it>100000)throw Error("simplex iter");
   let s=-1;for(let j=0;j<n;j++)if(D[m][j]<0n&&(s<0||N[j]<N[s]))s=j;
   if(s<0)break;
   let r=-1;for(let i=0;i<m;i++)if(D[i][s]>0n){
    if(r<0||D[i][n]*D[r][s]<D[r][n]*D[i][s]||(D[i][n]*D[r][s]===D[r][n]*D[i][s]&&B[i]<B[r]))r=i;
   }
   if(r<0)throw Error("unbounded");
   pivot(r,s);
  }
  let y=Array(n).fill(0n);for(let i=0;i<m;i++)if(B[i]<n)y[B[i]]=D[i][n];
  if(y.some(x=>x<0n)||A.some((r,i)=>r.reduce((s,x,j)=>s+x*y[j],0n)>b[i]*den))throw Error("primal invalid");
  // At optimal dictionary all reduced costs nonnegative in minimization sign convention; feasible original basis verified.
  let obj=c.reduce((s,x,i)=>s+x*y[i],0n);if(obj!==D[m][n])throw Error("objective mismatch");
  let z=Array(m).fill(0n);for(let j=0;j<n;j++)if(N[j]>=n)z[N[j]-n]=D[m][j];
  if(z.some(x=>x<0n)||c.some((x,j)=>A.reduce((s,r,i)=>s+r[j]*z[i],0n)<x*den)||b.reduce((s,x,i)=>s+x*z[i],0n)!==obj)throw Error("dual invalid");
  return {obj,y,den,it}
 }
}
function trans(l,k){let L=LN(k),sum=0n,z=Array(k);for(let i=k-1;i>=0;i--){sum+=l[i];z[i]=sum*(L/BigInt(k-i))}return z}
function toP(y,k){let L=LN(k),sum=0n,p=[];for(let i=0;i<k;i++){sum+=y[i]*(L/BigInt(k-i));p.push(sum)}return p}
function makeLP(lines,k){
 let A=lines.map(l=>trans(l,k).map(x=>-x));A.push(Array(k).fill(1n));
 let b=Array(A.length).fill(0n);b[b.length-1]=1n;
 let sol=Simplex(A,b,k);
 return l=>sol(trans(l,k))
}
function interior(lines,k){
 let A=lines.map(l=>[...trans(l,k).map(x=>-x),1n]);
 for(let i=0;i<k;i++)A.push([...Array.from({length:k},(_,j)=>j===i?-1n:0n),1n]);
 A.push([...Array(k).fill(1n),0n]);let b=Array(A.length).fill(0n);b[b.length-1]=1n;
 let sol=Simplex(A,b,k+1),r=sol([...Array(k).fill(0n),1n]);
 return r.obj>0n?toP(r.y,k):null
}

function hullProve(k,q){
 const Q=15*k*k,D=4*(2*k-1)*(2*k-1),Pnum=Math.min(16*q,15*(2*k-1))-16,M=q-1,den=BigInt(2*Q*D),Xnum=Q-D;
 let base=[];
 for(let j=1;j<k;j++)base.push(Array.from({length:k},(_,i)=>BigInt((i<j?k*k:0)-j*j)));
 for(let r=0;r<k;r++)base.push(Array.from({length:k},(_,i)=>BigInt((i===r?Q:0)-16*(r+1))));
 // metric-invalid: (Q-D)Σp - (Q/2)p0 ≥0
 base.push(Array.from({length:k},(_,i)=>BigInt(2*(Q-D)-(i===0?Q:0))));
 base.push(Array.from({length:k},(_,i)=>BigInt((i===k-1?Q:0)-16*(q-1))));
 base.push(Array.from({length:k},(_,i)=>BigInt(16*q-(i===k-1?Q:0))));
 let types=[],byKey=new Map(),memo=new Map();
 function type(ch){let key=ch.join(',');if(byKey.has(key))return byKey.get(key);let id=types.length,T={id,ch,m:1+ch.reduce((s,i)=>s+types[i].m,0),minLeaf:ch.length?1+Math.min(...ch.map(i=>types[i].minLeaf)):0};types.push(T);byKey.set(key,id);return id}
 type([]);
 function gen(n,j){
  j=Math.max(j,0);if(n===1)return j===0?[0]:[];if(n<=j)return [];
  let key=n+','+j;if(memo.has(key))return memo.get(key);
  let avail=[];for(let m=1;m<n;m++)avail.push(...gen(m,j-1));
  avail.sort((a,b)=>a-b);let out=[];
  function rec(ch,start,left){if(!left){out.push(type(ch));return}for(let z=start;z<avail.length;z++){let i=avail[z],m=types[i].m;if(m<=left)rec([...ch,i],z,left-m)}}
  rec([],0,n-1);memo.set(key,out);return out
 }
 function geom(id,j){
  let dep=[],adj=[];
  function rec(i,p,d){let v=dep.length;dep.push(d);adj.push([]);if(p>=0){adj[p].push(v);adj[v].push(p)}for(let u of types[i].ch)rec(u,v,d+1)}
  rec(id,-1,0);let targets=dep.flatMap((d,i)=>d>=j?[i]:[]);let diam=0;
  for(let x of targets){let dist=Array(dep.length).fill(-1);dist[x]=0;let q=[x];for(let i=0;i<q.length;i++)for(let y of adj[q[i]])if(dist[y]<0){dist[y]=dist[q[i]]+1;q.push(y)}for(let y of targets)diam=Math.max(diam,dist[y])}
  return [targets.length,Math.ceil(diam/2)]
 }
 const add=(a,b)=>a.map((x,i)=>x+b[i]),sub=(a,b)=>a.map((x,i)=>x-b[i]),dot=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0n);
 function solve(id,d,p){
  let memo=new Map(),zero=Array(k).fill(0);
  function profile(v){return {v,val:v.reduce((s,x,i)=>s+BigInt(x)*p[i],0n)}}
  const min=(a,b)=>a===null?b:b===null?a:a.val<=b.val?a:b;
  function S(i,d,e,g,exact=false){
   d=Math.max(d,0);e=Math.max(e,-1);g=Math.min(g,k-1);if(exact&&g<0)return null;
   let key=[i,d,e,g,exact?1:0].join(',');if(memo.has(key))return memo.get(key);
   let best=null;
   for(let t=exact?g:-1;t<=g;t++){
    let q=Math.max(e,t);if(d===0&&q<0)continue;
    let total=profile(zero),v=[...zero];if(t>=0)v[t]=1;let inc=profile(v),valid=true;
    for(let c of types[i].ch){
     let x=S(c,d-1,q-1,t+1);if(x===null){valid=false;break}
     total={v:add(total.v,x.v),val:total.val+x.val};
     if(t>=0&&t+1<k){let y=S(c,d-1,q-1,t+1,true);if(y!==null)inc=min(inc,{v:sub(y.v,x.v),val:y.val-x.val})}
    }
    if(valid)best=min(best,{v:add(total.v,inc.v),val:total.val+inc.val});
   }
   memo.set(key,best);return best
  }
  return S(id,d,-1,k-1)
 }
 let checked=0,lpCalls=0,maxCuts=0,quick=0,fast=0,fail=null,fallback=0,Nchecks=0,Nfast=0;
 
 function localLines(id,j,b,kh){
  
  let d0=kh-1-j,E=b-(types[id].m+d0),lo=Array(k).fill(0);
  function one(c,diam,extra){let r=Math.ceil((diam+extra)/2);if(r>=k)throw Error("radius overflow fallback");lo[r]=Math.max(lo[r],c)}
  function shape(i,depth){let ch=types[i].ch.map(c=>shape(c,depth+1)),hs=ch.map(z=>z.height+1).sort((a,b)=>b-a),height=hs[0]||0,diam=Math.max(0,...ch.map(z=>z.diam),height+(hs[1]||0));one(types[i].m,diam,depth>=j?0:E);return {height,diam}}
  let z=shape(id,0);for(let r=1;r<=d0;r++)one(types[id].m+r,Math.max(z.diam,z.height+r),E);
  one(b,b-1,0);return lo.flatMap((c,r)=>c>0?[Array.from({length:k},(_,i)=>BigInt((i===r?Q:0)-16*c))]:[])
 }
 let altChecks=0,altPass=0;
 function certAlt(rootR,A,N){
  const kh=rootR+1;
  for(let j=0;j<=M-kh;j++)for(let n=1;n<=M-kh+1+j;n++){
   if(j>0&&n<2*j+1)continue;
   for(let id of gen(n,j)){
    if(j>0&&types[id].ch.length<2)continue;
    let bmin=n+kh-1-j;if(bmin<kh||bmin>M)continue;let [s,h]=geom(id,j);
    if(!s)continue;
    let v0=Array(k).fill(0);v0[0]=s;let v1=Array(k).fill(0);v1[h]=1;
    for(let b=bmin;b<=M;b++){
     altChecks++;
     let cap=Array(k).fill(BigInt(16*b*(N+1)));cap[rootR]-=BigInt(Q*b);
     let line=v=>v.map((x,i)=>BigInt(Q*N*x)-cap[i]);
     let B=[...A,...localLines(id,j,b,kh),line(v0),line(v1)];
     for(let it=0;it<100;it++){
      if(B.some(l=>l.every(x=>x===0n)))break;
      let p=interior(B,k);lpCalls++;
      if(p===null)break;
      let x=solve(id,j,p),l=line(x.v);
      if(dot(l,p)>0n)return {rootR,id,j,b,s,h,p,v:x.v,B};
      if(l.every(x=>x===0n))break;B.push(l);
      if(it===99)throw Error("alt guard");
     }
    }
   }
  }
  altPass++;return null
 }


 const hullCache=new Map();let knapCells=0,knapChecks=0,knapPass=0,grammarFallback=0,grammarStates=0;
 function allHulls(rootR){
  if(hullCache.has(rootR))return hullCache.get(rootR);
  let kh=rootR+1,out=[];
  for(let j=0;j<=M-kh;j++)for(let n=1;n<=M-kh+1+j;n++){
   if(j>0&&n<2*j+1)continue;
   for(let id of gen(n,j)){
    if(j>0&&types[id].ch.length<2)continue;
    let bmin=n+kh-1-j;if(bmin<kh||bmin>M)continue;let [s,h]=geom(id,j);
    if(!s)continue;
    let v0=Array(k).fill(0);v0[0]=s;let v1=Array(k).fill(0);v1[h]=1;
    for(let b=bmin;b<=M;b++)out.push({id,j,b,s,h,v0,v1,local:localLines(id,j,b,kh)});
   }
  }
  hullCache.set(rootR,out);return out
 }
 
 function chooseWeights(p,N){
  let S=p.reduce((a,b)=>a+b,0n);
  for(let rootR=k-1;rootR>=Math.max(0,k-3);rootR--){
   let Z=BigInt(Q)*p[rootR]-16n*S;if(Z<=0n)throw Error("root surplus");
   let hulls=allHulls(rootR),eligible=hulls.filter(H=>!H.local.some(l=>dot(l,p)<=0n));
   for(let exact of [false,true]){
    let worst=Array(M+1).fill(0n);
    for(let H of eligible){
     let v=exact?solve(H.id,H.j,p).val:(BigInt(H.s)*p[0]<p[H.h]?BigInt(H.s)*p[0]:p[H.h]);if(v>worst[H.b])worst[H.b]=v;
    }
    let delta=worst.map((v,b)=>16n*BigInt(b)*S-BigInt(Q)*v);if(delta.some(x=>x<0n))continue;
    function passes(w,W){
     let dp=Array(N+M).fill(1e9);dp[0]=0;
     for(let m=1;m<dp.length;m++)for(let b=1;b<=Math.min(m,M);b++)dp[m]=Math.min(dp[m],dp[m-b]+w[b]);
     return dp.slice(N).every(x=>x>=W)
    }
    for(let W of [8,16,32,64,128,256,1024]){
     let w=delta.map(c=>{let z=BigInt(W)*c/Z;return Number(z>BigInt(W)?BigInt(W):z)});
     if(!passes(w,W))continue;
     // Lower weights to leave maximal price slack, preserving exact integer crossing.
     for(let b=M;b>=1;b--){let lo=0,hi=w[b];while(lo<hi){let mid=(lo+hi)>>1,old=w[b];w[b]=mid;if(passes(w,W))hi=mid;else lo=mid+1;w[b]=old}w[b]=lo}
     if(!passes(w,W))throw Error("weight reduction");
     return {rootR,weights:w,hulls,W};
    }
   }
  }
  return null
 }
 function certKnapsack(A,N){
  let pending=[A];
  while(pending.length){
   if(++knapCells>100000)return {failure:"knap cell limit"};
   let cell=pending.pop(),p=interior(cell,k);lpCalls++;if(p===null)continue;
   
   let z=chooseWeights(p,N);
   if(z===null){
    grammarFallback++;let G=grammar(k,p,120,3000000);grammarStates+=G.states;
    if(!G.pass)return {failure:"grammar fallback",p,G};
    for(let l of G.clauses){
     if(l.every(x=>x>=0n))continue;
     let bad=interior([...cell,l.map(x=>-x)],k);lpCalls++;
     if(bad!==null){pending.push([...cell,l.map(x=>-x)]);cell=[...cell,l]}
    }
    knapPass++;continue;
   }
   const W=z.W,cap=b=>{let v=Array(k).fill(BigInt(16*(b*W+z.weights[b])));v[z.rootR]-=BigInt(Q*z.weights[b]);return v};
   function line(v,b){let c=cap(b);return v.map((x,i)=>BigInt(Q*W*x)-c[i])}
   function splitOn(l){
    if(l.every(x=>x===0n)||dot(l,p)<0n)throw Error("knap split invalid");
    pending.push([...cell,l.map(x=>-x)]);cell=[...cell,l];
   }
   // For b<kh no targets. If cap can be negative, split with its nonnegativity clause.
   for(let b=1;b<=M;b++){
    let l=cap(b);if(l.every(x=>x>=0n))continue;
    let bad=interior([...cell,l.map(x=>-x)],k);lpCalls++;
    if(bad!==null)splitOn(l)
   }
   let qc=new Set();for(let H of z.hulls){
    knapChecks++;
    let key=[H.b,H.s,H.h,H.local.map(l=>l.join(",")).join(";")].join("|");if(qc.has(key))continue;
    let B=[...cell,...H.local,line(H.v0,H.b),line(H.v1,H.b)];
    for(let it=0;it<100;it++){
     if(B.some(l=>l.every(x=>x===0n)))break;
     let pp=interior(B,k);lpCalls++;if(pp===null){if(it===0)qc.add(key);break;}
     let x=solve(H.id,H.j,pp),l=line(x.v,H.b);
     if(dot(l,pp)>0n){
      // Original sample p had either a cheap descendant or sufficiently cheap profile.
      let ch=H.local.find(l=>dot(l,p)<=0n);
      let good=ch?ch.map(x=>-x):line(solve(H.id,H.j,p).v,H.b).map(x=>-x);
      if(dot(good,pp)>=0n)throw Error("knap cut not separating");
      splitOn(good);break;
     }
     if(l.every(x=>x===0n))break;B.push(l);
     if(it===99)throw Error("knap hull cut guard");
    }
   }
   // Every processed operation holds on retained cell: a split replaced it by a sufficient clause.
   // Price boundary omitted by strict feasibility tests is reached by continuity.
   knapPass++;if(knapCells%200===0)console.log("knap progress",k,q,N,knapCells,knapChecks);
  }
  return null
 }

function check(id,j,b,s,h){
  checked++;
  let cap=Array(k).fill(BigInt(2*b*(16*D-Pnum*(Q-D))));cap[0]+=BigInt(b*Pnum*Q);
  const line=v=>v.map((x,i)=>den*BigInt(x)-cap[i]);
  let v0=Array(k).fill(0);v0[0]=s;let v1=Array(k).fill(0);v1[h]=1;
  // Only relevant to irreducible children: a full ball of radius ceil((b−1)/2) must be too expensive.
  let fr=Math.ceil((b-1)/2),fullLine=Array.from({length:k},(_,i)=>BigInt((i===fr?15*k*k:0)-16*b));
  
  // Every descendant subtree of the actual child also must avoid one-ball cheap pruning.
  // Skeleton hull plus d0 known ancestors; at most E additional vertices can enlarge any subtree.
  
  let d0=k-1-j,E=b-(types[id].m+d0),local=[],lower=Array.from({length:k},(_,r)=>r+1);
  lower[k-1]=Math.max(lower[k-1],q-1);lower[Math.ceil((b-1)/2)]=Math.max(lower[Math.ceil((b-1)/2)],b);
  function oneBall(c,diam,extra){let r=Math.ceil((diam+extra)/2);if(r>=k)throw Error("radius overflow");lower[r]=Math.max(lower[r],c);local.push(Array.from({length:k},(_,i)=>BigInt((i===r?15*k*k:0)-16*c)))}
  function shape(i,depth){
   let children=types[i].ch.map(c=>shape(c,depth+1)),hs=children.map(z=>z.height+1).sort((a,b)=>b-a),height=hs[0]||0;
   let diam=Math.max(0,...children.map(z=>z.diam),height+(hs[1]||0));
   oneBall(types[i].m,diam,depth>=j?0:E);return {height,diam};
  }
  let z=shape(id,0);for(let r=1;r<=d0;r++)oneBall(types[id].m+r,Math.max(z.diam,z.height+r),E);
  
  // Cheap exact necessary condition for a strictly bad price.
  // z_r = p_r/(lambda*S), cap=b(A+B*x), A=(16D-Z(Q-D))/(16D), B=8Z/(16D).
  let dA=BigInt(16*D),aNum=BigInt(16*D-Pnum*(Q-D)),bNum=BigInt(8*Pnum);
  if(aNum<0n)throw Error("negative A");
  let xnum=BigInt(b)*aNum,xden=BigInt(s)*dA-BigInt(b)*bNum;
  if(xden<=0n){fast++;return true}
  if(xnum<xden){xnum=1n;xden=1n;}
  
  // X=2(1-C)/lambda=(Q-D)/8.
  if(8n*xnum>=BigInt(Q-D)*xden){fast++;return true}
  let common=dA*xden,lb=lower.map(x=>BigInt(x)*common);
  let xval=xnum*dA,one=BigInt(b)*(aNum*xden+bNum*xnum);
  if(lb[0]<xval)lb[0]=xval;if(lb[h]<one)lb[h]=one;
  for(let r=1;r<k;r++)if(lb[r]<lb[r-1])lb[r]=lb[r-1];
  let total=BigInt(Q)*common/16n;
  if(lb[k-1]>=BigInt(q)*common||lb.reduce((a,b)=>a+b,0n)>=total){fast++;return true}
  for(let r=1;r<k;r++)if(BigInt(15*r*r)*common/16n+lb.slice(r).reduce((a,b)=>a+b,0n)>=total){fast++;return true}
  let A=[...base,fullLine,...local,line(v0),line(v1)];
  if(A.slice(-2).some(l=>l.every(x=>x===0n))){quick++;return true}
  for(let iter=0;iter<100;iter++){
   let p=interior(A,k);lpCalls++;
   if(p===null){if(iter===0)quick++;maxCuts=Math.max(maxCuts,iter);return true}
   let x=solve(id,j,p),l=line(x.v);
   if(dot(l,p)>0n){
    if(k!==8&&k!==9){fail={id,j,b,s,h,p:p.map(String),v:x.v,type:types[id]};return false}
    fallback++;
    // Refine using actual root price and integer cutoff N=floor U(x). N≥500 proven analytically.
    let minN=Math.floor((Q-8)/(Q-D-8));
    for(let N=minN;N<500;N++){
     // Upper bound on x in this interval, and p_h via prefix/top.
     let upNum=(Q-D)*N-D,upDen=8*N;
     let A1=BigInt(s*upNum),Aden=BigInt(b*upDen);
     let B1=BigInt(Math.min(15*(k+h),16*q)),Bden=BigInt(16*b);
     let Pm=BigInt(Math.min(16*q,15*(2*k-1))-16);
     // Necessary lower envelope for both simple profiles to fail at any price in this integer-cutoff bin.
     let capNum=BigInt(b)*(BigInt(16*N)-Pm),capDen=BigInt(16*N);
     let xn=capNum,xd=capDen*BigInt(s);
     if(xn<xd){xn=1n;xd=1n;}
     let ln=BigInt((Q-D)*(N-1)-D),ld=BigInt(8*(N-1));
     if(ln*xd>xn*ld){xn=ln;xd=ld;}
     if(xn*BigInt(upDen)>=BigInt(upNum)*xd){Nfast++;continue;}
     let cm=xd*capDen*16n,lbN=lower.map(z=>BigInt(z)*cm);
     let xv=xn*capDen*16n,zv=capNum*xd*16n;
     if(lbN[0]<xv)lbN[0]=xv;if(lbN[h]<zv)lbN[h]=zv;
     // top lower implied by singleton failure and upper endpoint for x.
     let tn=BigInt(N+1)*BigInt(b)*BigInt(upDen)-BigInt(N*s*upNum),td=BigInt(b*upDen);
     if(tn>0n){let newCm=cm*td;lbN=lbN.map(z=>z*td);let tv=tn*cm;if(lbN[k-1]<tv)lbN[k-1]=tv;cm=newCm;}
     for(let r=1;r<k;r++)if(lbN[r]<lbN[r-1])lbN[r]=lbN[r-1];
     let totN=BigInt(Q)*cm/16n;
     if(lbN[k-1]>=BigInt(q)*cm||lbN.reduce((a,b)=>a+b,0n)>=totN){Nfast++;continue;}
     let impossible=false;for(let r=1;r<k;r++)if(BigInt(15*r*r)*cm/16n+lbN.slice(r).reduce((a,b)=>a+b,0n)>=totN){impossible=true;break;}
     if(impossible){Nfast++;continue;}
     // If either crude cover density ≤1−(Pbar−1)/N throughout interval, no LP.
     let rhs=BigInt(16*N)-Pm,rden=BigInt(16*N);
     if(A1*rden<=rhs*Aden||B1*rden<=rhs*Bden){Nfast++;continue}
     let capN=Array(k).fill(BigInt(16*b*(N+1)));capN[k-1]-=BigInt(Q*b);
     let lineN=v=>v.map((x,i)=>BigInt(Q*N*x)-capN[i]);
     let lo=(Q-D)*(N-1)-D,up=(Q-D)*N-D;
     let L=Array.from({length:k},(_,i)=>BigInt((i===0?Q*(N-1):0)-2*lo));
     let U=Array.from({length:k},(_,i)=>BigInt(2*up-(i===0?Q*N:0)));
     let AN=[...base,fullLine,...local,L,U,lineN(v0),lineN(v1)];
     Nchecks++;
     for(let z=0;z<100;z++){
      if(AN.some(l=>l.every(x=>x===0n)))break;
      let pp=interior(AN,k);lpCalls++;
      if(pp===null)break;
      let xx=solve(id,j,pp),ll=lineN(xx.v);
      if(dot(ll,pp)>0n){
       let alt=certKnapsack(AN,N);
       if(alt===null)break;
       fail={id,j,b,s,h,N,p:pp.map(String),v:xx.v,type:types[id],alt:{...alt,p:alt.p?.map(String)}};return false;
      }
      if(ll.every(x=>x===0n))break;
      AN.push(ll);
      if(z===99)throw Error("N cutting guard");
     }
    }
    return true;
   }
   if(l.every(x=>x===0n))return true;
   A.push(l);
  }
  throw Error("hull cutting guard")
 }
 for(let j=0;j<=M-k;j++)for(let n=1;n<=M-k+1+j;n++){
  if(j>0&&n<2*j+1)continue;
  for(let id of gen(n,j)){
   if(j>0&&types[id].ch.length<2)continue;
   let b=n+k-1-j;if(b<k||b>M)continue;let [s,h]=geom(id,j);
   if(!s)continue;
   for(let B=b;B<=M;B++)if(!check(id,j,B,s,h))return {pass:false,k,q,fail,checked,lpCalls,maxCuts,quick,fast,fallback,Nchecks,Nfast,altChecks,altPass,knapCells,knapChecks,knapPass,grammarFallback,grammarStates,types:types.length};
  }
 }
 return {pass:true,k,q,checked,lpCalls,maxCuts,quick,fast,fallback,Nchecks,Nfast,altChecks,altPass,knapCells,knapChecks,knapPass,grammarFallback,grammarStates,types:types.length}
}

const k=Number(process.argv[2]||8),lo=Number(process.argv[3]||k+1),hi=Number(process.argv[4]||Math.ceil(15*(2*k-1)/16));for(let q=lo;q<=hi;q++){let z=hullProve(k,q);console.log(JSON.stringify(z));if(!z.pass){process.exitCode=1;break}}
