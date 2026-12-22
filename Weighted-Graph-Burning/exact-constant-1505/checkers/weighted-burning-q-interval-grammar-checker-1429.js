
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

function proveQ(k,q,maxCells=100000,maxN=120,maxStates=3000000){
 let Q=15*k*k,D=4*(2*k-1)*(2*k-1),lines=[];
 for(let j=1;j<k;j++)lines.push(Array.from({length:k},(_,i)=>BigInt((i<j?k*k:0)-j*j)));
 for(let r=0;r<k;r++)lines.push(Array.from({length:k},(_,i)=>BigInt((i===r?Q:0)-16*(r+1))));
 lines.push(Array.from({length:k},(_,i)=>BigInt(2*(Q-D)-(i===0?Q:0))));
 lines.push(Array.from({length:k},(_,i)=>BigInt((i===k-1?Q:0)-16*(q-1))));
 lines.push(Array.from({length:k},(_,i)=>BigInt(16*q-(i===k-1?Q:0))));
 let pending=[lines],total=0,totalStates=0,maxGroup=0,maxIrr=0,maxTypes=0,maxClauses=0,cuts=0,lpCalls=0;
 while(pending.length){
  if(++total>maxCells)return {pass:false,k,q,failure:"cell limit",total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts,lpCalls};
  let A=pending.pop(),p=interior(A,k);lpCalls++;if(p===null)continue;
  let G=grammar(k,p,maxN,maxStates);totalStates+=G.states;maxGroup=Math.max(maxGroup,G.maxGroup);maxIrr=Math.max(maxIrr,G.irr);maxTypes=Math.max(maxTypes,G.types);
  if(!G.pass)return {...G,k,q,total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts,lpCalls};
  maxClauses=Math.max(maxClauses,G.clauses.length);
  let lp=makeLP(A,k),keys=new Set(A.map(l=>l.join(",")));
  for(let l of G.clauses){
   if(keys.has(l.join(","))||trans(l,k).every(x=>x>=0n))continue;
   lpCalls++;if(lp(l.map(x=>-x)).obj<=0n)continue;
   let neg=l.map(x=>-x);pending.push([...A,neg]);cuts++;
   if(dp(l,p)===0n){lpCalls++;if(lp(l).obj<=0n){A=null;break}}
   A=[...A,l];keys.add(l.join(","));lp=makeLP(A,k);
  }
  if(total%100===0)console.log({tag:"qLP",k,q,total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts,lpCalls});
 }
 return {pass:true,k,q,total,totalStates,maxGroup,maxIrr,maxTypes,maxClauses,cuts,lpCalls}
}

const k=Number(process.argv[2]||8),lo=Number(process.argv[3]||10),hi=Number(process.argv[4]||lo);for(let q=lo;q<=hi;q++){let z=proveQ(k,q);console.log(JSON.stringify(z));if(!z.pass){process.exitCode=1;break}}
