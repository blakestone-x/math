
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
  let x=solve(T,d,-1,k-1);if(x===null)throw Error("no cover");
  if(BigInt(den)*x.val>16n*BigInt(m)*pv)return false;
  if(record){let line=x.v.map(a=>BigInt(16*m-den*a));let g=line.reduce((a,b)=>gGcd(a,b),0n);if(g!==0n){line=line.map(x=>x/g);clauses.set(line.join(','),line)}}
  return true;
 }
 let leaf=type([]);
 if(test(leaf,0,1))return {pass:true,clauses:[...clauses.values()],states:1,maxGroup,irr:0,types:1,iter:0};
 irr.push(0);
 while(true){
  let prev=irr.length,avail=[...irr],failure=null;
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
   for(let j=start;j<avail.length;j++)rec([...ch,avail[j]],j,m+types[avail[j]].m);
  }
  rec([],0,0);iter++;
  if(failure||iter>maxN)return {pass:false,failure:failure||"iteration limit",states,maxGroup,irr:irr.length,types:types.length,iter,p:p.map(String)};
  if(irr.length===prev)return {pass:true,clauses:[...clauses.values()],states,maxGroup,irr:irr.length,types:types.length,iter};
 }
}
function rank(M,k){
 let a=M.map(r=>[...r]),r=0;
 for(let j=0;j<k&&r<a.length;j++){let z=a.findIndex((row,i)=>i>=r&&row[j]!==0n);if(z<0)continue;[a[r],a[z]]=[a[z],a[r]];
  for(let i=r+1;i<a.length;i++)if(a[i][j]!==0n){let b=a[r][j],c=a[i][j],row=a[i].map((x,h)=>b*x-c*a[r][h]),g=row.reduce((s,x)=>gGcd(s,x),0n);a[i]=g===0n?row:row.map(x=>x/g)}r++;
 }return r;
}
function split(cell,line,k){
 let V=cell.V,sign=V.map(x=>dp(x,line)),pos=[],neg=[];
 for(let i=0;i<V.length;i++){if(sign[i]>=0n)pos.push(V[i]);if(sign[i]<=0n)neg.push(V[i]);}
 for(let i=0;i<V.length;i++)for(let j=i+1;j<V.length;j++)if(sign[i]*sign[j]<0n){
  let common=cell.A.filter(a=>dp(a,V[i])===0n&&dp(a,V[j])===0n);
  if(common.length<k-2||rank(common,k)<k-2)continue;
  let x=norm(V[i].map((z,h)=>sign[i]*V[j][h]-sign[j]*z));pos.push(x);neg.push(x);
 }
 let unique=a=>[...new Map(a.map(v=>[v.join(','),v])).values()];
 return [{V:unique(pos),A:[...cell.A,line]},{V:unique(neg),A:[...cell.A,line.map(x=>-x)]}]
}
function prove(k,maxCells=10000,maxN=80,maxStates=500000){
 let V=Array.from({length:k},(_,i)=>Array.from({length:k},(_,j)=>j>=i?1n:0n));
 let A=Array.from({length:k},(_,i)=>Array.from({length:k},(_,j)=>j===i?1n:j===i-1?-1n:0n));
 let pending=[{V,A}],total=0,totalStates=0,maxGroup=0,maxIrr=0,maxTypes=0,maxClauses=0,maxVertices=k,cuts=0;
 while(pending.length){
  if(++total>maxCells)return {pass:false,failure:"cell limit",total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts};
  let cell=pending.pop(),p=norm(cell.V.reduce((s,v)=>add(s,v),Array(k).fill(0n))),G=grammar(k,p,maxN,maxStates);
  totalStates+=G.states;maxGroup=Math.max(maxGroup,G.maxGroup);maxIrr=Math.max(maxIrr,G.irr);maxTypes=Math.max(maxTypes,G.types);
  if(!G.pass)return {...G,total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts};
  maxClauses=Math.max(maxClauses,G.clauses.length);
  for(let l of G.clauses){
   let s=cell.V.map(v=>dp(l,v));
   if(s.every(x=>x>=0n))continue;
   if(s.every(x=>x<=0n)){ // centroid was good, equality all or some negative? all <= and some negative contradict positive weighted centroid.
    throw Error("bad center");
   }
   let [yes,no]=split(cell,l,k);
   if(!yes.V.length||!no.V.length)throw Error("empty split");
   pending.push(no);cell=yes;cuts++;maxVertices=Math.max(maxVertices,yes.V.length,no.V.length);
  }
  if(total%100===0 && process.env.PROGRESS)console.log({k,total,pending:pending.length,totalStates,maxGroup,maxIrr,maxTypes,cuts});
 }
 return {pass:true,k,total,totalStates,maxGroup,maxIrr,maxTypes,maxClauses,maxVertices,cuts};
}

const ks=process.argv.slice(2).map(Number);for(const k of ks.length?ks:[4,5,6]){const z=prove(k,100000,100,2000000);console.log(JSON.stringify(z));if(!z.pass)process.exitCode=1;}
