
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
 let checked=0,lpCalls=0,maxCuts=0,quick=0,fail=null;
 function check(id,j,b,s,h){
  checked++;
  let cap=Array(k).fill(BigInt(2*b*(16*D-Pnum*(Q-D))));cap[0]+=BigInt(b*Pnum*Q);
  const line=v=>v.map((x,i)=>den*BigInt(x)-cap[i]);
  let v0=Array(k).fill(0);v0[0]=s;let v1=Array(k).fill(0);v1[h]=1;
  // Only relevant to irreducible children: a full ball of radius ceil((b−1)/2) must be too expensive.
  let fr=Math.ceil((b-1)/2),fullLine=Array.from({length:k},(_,i)=>BigInt((i===fr?15*k*k:0)-16*b));
  
  // Every descendant subtree of the actual child also must avoid one-ball cheap pruning.
  // Skeleton hull plus d0 known ancestors; at most E additional vertices can enlarge any subtree.
  let d0=k-1-j,E=b-(types[id].m+d0),local=[];
  function oneBall(c,diam,extra){let r=Math.ceil((diam+extra)/2);if(r>=k)throw Error("radius overflow");local.push(Array.from({length:k},(_,i)=>BigInt((i===r?15*k*k:0)-16*c)))}
  function shape(i,depth){
   let children=types[i].ch.map(c=>shape(c,depth+1)),hs=children.map(z=>z.height+1).sort((a,b)=>b-a),height=hs[0]||0;
   let diam=Math.max(0,...children.map(z=>z.diam),height+(hs[1]||0));
   oneBall(types[i].m,diam,depth>=j?0:E);return {height,diam};
  }
  let z=shape(id,0);for(let r=1;r<=d0;r++)oneBall(types[id].m+r,Math.max(z.diam,z.height+r),E);
  let A=[...base,fullLine,...local,line(v0),line(v1)];
  if(A.slice(-2).some(l=>l.every(x=>x===0n))){quick++;return true}
  for(let iter=0;iter<100;iter++){
   let p=interior(A,k);lpCalls++;
   if(p===null){if(iter===0)quick++;maxCuts=Math.max(maxCuts,iter);return true}
   let x=solve(id,j,p),l=line(x.v);
   if(dot(l,p)>0n){fail={id,j,b,s,h,p:p.map(String),v:x.v,type:types[id]};return false}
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
   for(let B=b;B<=M;B++)if(!check(id,j,B,s,h))return {pass:false,k,q,fail,checked,lpCalls,maxCuts,quick,types:types.length};
  }
 }
 return {pass:true,k,q,checked,lpCalls,maxCuts,quick,types:types.length}
}

const k=Number(process.argv[2]||11);for(let q=k+1;q<=Math.ceil(15*(2*k-1)/16);q++){let z=hullProve(k,q);console.log(JSON.stringify(z));if(!z.pass){process.exitCode=1;break}}
