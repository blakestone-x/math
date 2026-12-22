
const gGcd=(a,b)=>{if(a<0n)a=-a;if(b<0n)b=-b;while(b){let c=a%b;a=b;b=c}return a};
const norm=v=>{let d=v.reduce((a,b)=>gGcd(a,b),0n);if(d==0n)throw Error("zero ray");let z=v.map(x=>x/d);if(z.find(x=>x!==0n)<0n)z=z.map(x=>-x);return z};
const dp=(a,b)=>a.reduce((s,x,i)=>s+x*b[i],0n);
function add(a,b){return a.map((x,i)=>x+b[i])}
function sub(a,b){return a.map((x,i)=>x-b[i])}
const cheapCache=new Map(); let cheapHits=0, cheapMiss=0;
function grammar(k,p,maxN=80,maxStates=500000){
 const zero=Array(k).fill(0),pv=p.reduce((s,x)=>s+x,0n),den=15*k*k;
 let types=[],byKey=new Map(),irr=[],states=0,maxGroup=0,clauses=new Map(),opsByLine=new Map(),iter=0;
 function profile(v){return {v,val:v.reduce((s,x,i)=>s+BigInt(x)*p[i],0n)}}
 const min=(a,b)=>a===null?b:b===null?a:a.val<=b.val?a:b;
 function type(ch){let key=ch.join(',');if(byKey.has(key))return types[byKey.get(key)];let T={ch,m:1+ch.reduce((s,i)=>s+types[i].m,0),id:types.length,key,canonical:'('+ch.map(i=>types[i].canonical).sort().join('')+')',cache:new Map()};types.push(T);byKey.set(key,T.id);return T}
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

 function recordLine(line,T,d,m,withOp=true){
   if(line.every(x=>x===0n))return;
   let key=line.join(",");clauses.set(key,line);
   if(withOp&&opsByLine.get(key)!==null){let a=opsByLine.get(key)||new Map();let opkey=[d,m,T.canonical].join("|");a.set(opkey,{key:opkey,d,m,canonical:T.canonical});opsByLine.set(key,a)}
   else if(!withOp)opsByLine.set(key,null)
 }
 function targetGeom(T,d){
  d=Math.max(0,d);let key="g:"+d;if(T.cache.has(key))return T.cache.get(key);
  let count=d===0?1:0,hs=d===0?[0]:[],diam=0;
  for(let i of T.ch){let g=targetGeom(types[i],d-1);count+=g.count;diam=Math.max(diam,g.diam);if(g.count)hs.push(g.height+1)}
  hs.sort((a,b)=>b-a);if(hs.length>1)diam=Math.max(diam,hs[0]+hs[1]);let z={count,height:hs[0]??-1,diam};T.cache.set(key,z);return z
 }
 function test(T,d,m,record=true){
  // Analytic full-tree metric shortcut, valid when metric length |T|-1≥2k−1 and charged mass m≥|T|-1.
  if(k>=8&&d===k-1&&T.m<=2*k-1)return true;
  if(T.m>=2*k&&m>=T.m-1){
    let line=Array(k).fill(BigInt(16*m*(2*k-1)*(2*k-1)-60*k*k*(T.m-1)));line[0]+=BigInt(30*k*k*(T.m-1));
    if(dp(line,p)>=0n){if(record){let z=line.reduce((a,b)=>gGcd(a,b),0n);line=line.map(x=>x/z);recordLine(line,T,d,m,false)}return true}
  }
  let ck=[k,d,m,T.canonical].join("|"),known=cheapCache.get(ck)||[];
  for(let line of known)if(dp(line,p)>=0n){cheapHits++;if(record)recordLine(line,T,d,m);return true;}
  cheapMiss++;
  let gg=targetGeom(T,d),a=Array(k).fill(0);a[0]=gg.count;
  let h=Math.ceil(gg.diam/2),b=Array(k).fill(0);
  let z=profile(a);if(gg.count&&h<k){b[h]=1;z=min(z,profile(b))}
  let x=BigInt(den)*z.val<=16n*BigInt(m)*pv?z:solve(T,d,-1,k-1);if(x===null)throw Error("no cover");
  if(BigInt(den)*x.val>16n*BigInt(m)*pv)return false;
  let line=x.v.map(a=>BigInt(16*m-den*a));let g=line.reduce((a,b)=>gGcd(a,b),0n);if(g!==0n)line=line.map(x=>x/g);
  known.push(line);cheapCache.set(ck,known);
  if(record&&g!==0n)recordLine(line,T,d,m);
  return true;
 }
 let leaf=type([]);
 if(test(leaf,0,1))return {pass:true,clauses:[...clauses.values()],opsByLine,states:1,maxGroup,irr:0,types:1,iter:0};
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
  if(irr.length===prev)return {pass:true,clauses:[...clauses.values()],opsByLine,states,maxGroup,irr:irr.length,types:types.length,iter};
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


 const ballCache=new Map();let opLPCalls=0,opLPPass=0;
 function getOpBalls(k,op){
   let key=[k,op.d,op.canonical].join("|");if(ballCache.has(key))return ballCache.get(key);
   let adj=[],dep=[],stack=[];
   for(let ch of op.canonical){if(ch==="("){let v=adj.length,par=stack.at(-1);adj.push([]);dep.push(stack.length);if(par!==undefined){adj[v].push(par);adj[par].push(v)}stack.push(v)}else if(ch===")")stack.pop();else throw Error("bad canon")}
   if(stack.length)throw Error("canon unclosed");
   let targets=dep.flatMap((d,i)=>d>=op.d?[i]:[]),maskmap=new Map();
   for(let c=0;c<adj.length;c++){
     let dist=Array(adj.length).fill(-1);dist[c]=0;let que=[c];for(let i=0;i<que.length;i++)for(let v of adj[que[i]])if(dist[v]<0){dist[v]=dist[que[i]]+1;que.push(v)}
     let masks=Array(k).fill(0n);for(let j=0;j<targets.length;j++){let r=dist[targets[j]];for(let s=r;s<k;s++)masks[s]|=1n<<BigInt(j)}
     for(let r=0;r<k;r++)if(masks[r]!==0n&&(!maskmap.has(masks[r])||maskmap.get(masks[r])>r))maskmap.set(masks[r],r);
   }
   let balls=[...maskmap].map(([mask,r])=>({mask,r}));balls=balls.filter(a=>!balls.some(b=>b!==a&&b.r<=a.r&&(a.mask&b.mask)===a.mask));
   let result={count:targets.length,balls};ballCache.set(key,result);return result;
 }
 function opUniversal(k,op,lines){
   opLPCalls++;const L=LN(k),Q=BigInt(15*k*k),g=getOpBalls(k,op);if(!g.count){opLPPass++;return true}
   const n=k+g.count;
   let A=lines.map(l=>[...trans(l,k).map(x=>-x),...Array(g.count).fill(0n)]);
   for(let b of g.balls){
     let row=Array(n).fill(0n);for(let j=0;j<=b.r;j++)row[j]=-L/BigInt(k-j);
     for(let j=0;j<g.count;j++)if((b.mask>>BigInt(j))&1n)row[k+j]=1n;A.push(row)
   }
   A.push([...Array(k).fill(1n),...Array(g.count).fill(0n)]);
   let b=Array(A.length).fill(0n);b[b.length-1]=1n;
   let c=[...Array(k).fill(-16n*BigInt(op.m)*L),...Array(g.count).fill(Q)];
   let z=Simplex(A,b,n)(c);if(z.obj<=0n){opLPPass++;return true;}return false;
 }
function proveQ(k,q,maxCells=100000,maxN=120,maxStates=3000000){
 let Q=15*k*k,D=4*(2*k-1)*(2*k-1),lines=[];
 for(let j=1;j<k;j++)lines.push(Array.from({length:k},(_,i)=>BigInt((i<j?k*k:0)-j*j)));
 for(let r=0;r<k;r++)lines.push(Array.from({length:k},(_,i)=>BigInt((i===r?Q:0)-16*(r+1))));
 lines.push(Array.from({length:k},(_,i)=>BigInt(2*(Q-D)-(i===0?Q:0))));
 lines.push(Array.from({length:k},(_,i)=>BigInt((i===k-1?Q:0)-16*(q-1))));
 lines.push(Array.from({length:k},(_,i)=>BigInt(16*q-(i===k-1?Q:0))));
 let pending=[{A:lines,K:new Set(lines.map(l=>l.join(","))),V:new Set()}],total=0,totalStates=0,maxGroup=0,maxIrr=0,maxTypes=0,maxClauses=0,cuts=0,lpCalls=0,cache=[],hits=0,implied=0;
 while(pending.length){
  if(++total>maxCells)return {pass:false,k,q,failure:"cell limit",total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts,lpCalls,hits,implied};
  let {A,K:keys,V:validOps}=pending.pop(),p=interior(A,k);lpCalls++;if(p===null)continue;
  let G=null;
  for(let i=cache.length-1;i>=0;i--)if(cache[i].clauses.every(l=>dp(l,p)>=0n)){G=cache[i];hits++;break}
  if(G===null){G=grammar(k,p,maxN,maxStates);totalStates+=G.states;maxGroup=Math.max(maxGroup,G.maxGroup);maxIrr=Math.max(maxIrr,G.irr);maxTypes=Math.max(maxTypes,G.types);if(G.pass){cache.push(G);if(cache.length>32)cache.shift()}}
  if(!G.pass)return {...G,k,q,total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts,lpCalls,hits,implied};
  maxClauses=Math.max(maxClauses,G.clauses.length);
  let lp=makeLP(A,k);
  for(let l of G.clauses){
   const key=l.join(",");
   if(keys.has(key)||trans(l,k).every(x=>x>=0n))continue;
   lpCalls++;if(lp(l.map(x=>-x)).obj<=0n){keys.add(key);implied++;continue}
   let ops=G.opsByLine.get(key);
   if(ops!==null&&ops!==undefined){
     let all=true;
     for(let op of ops.values()){
       if(validOps.has(op.key))continue;
       if(opUniversal(k,op,A)){validOps.add(op.key);continue}
       all=false;break;
     }
     if(all)continue;
   }
   let neg=l.map(x=>-x),Kneg=new Set(keys);Kneg.add(neg.join(","));
   pending.push({A:[...A,neg],K:Kneg,V:new Set(validOps)});cuts++;
   if(dp(l,p)===0n){lpCalls++;if(lp(l).obj<=0n){A=null;break}}
   A=[...A,l];keys.add(key);lp=makeLP(A,k);
  }
  if(total%100===0)console.log({tag:"qLPcache",k,q,total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts,lpCalls,hits,implied,cheapHits,cheapMiss,cheapCache:cheapCache.size,opLPCalls,opLPPass});
 }
 return {pass:true,k,q,total,totalStates,maxGroup,maxIrr,maxTypes,maxClauses,cuts,lpCalls,hits,implied,cheapHits,cheapMiss,cheapCache:cheapCache.size,opLPCalls,opLPPass}
}

const k=Number(process.argv[2]||8),lo=Number(process.argv[3]||11),hi=Number(process.argv[4]||lo);for(let q=lo;q<=hi;q++){let z=proveQ(k,q);console.log(JSON.stringify(z));if(!z.pass){process.exitCode=1;break}}
