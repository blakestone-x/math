'use strict';
function assert(x,m='assertion failed'){if(!x)throw new Error(m);}
function mul(x,y){
  let t=0;
  while(y){if(y&1)t^=x;y>>=1;x<<=1;if(x&64)x^=67;}
  return t;
}
function pow(x,n){let t=1;while(n){if(n&1)t=mul(t,x);n>>=1;x=mul(x,x);}return t;}
const F=Array.from({length:64},(_,i)=>i), nz=F.slice(1);
const iv=F.map(x=>x?pow(x,62):0), N=F.map(x=>pow(x,9));
for(const x of nz)assert(mul(x,iv[x])===1,'F64 inverse failure');
const k4=new Set(F.filter(x=>pow(x,4)===x)), k8=new Set(F.filter(x=>pow(x,8)===x));
const norm1=nz.filter(x=>N[x]===1);
assert(k4.size===4&&k8.size===8&&norm1.length===9);

function* choose(U,k,j=0,A=[]){
  if(k===0){yield A;return;}
  for(let i=j;i<=U.length-k;i++)yield* choose(U,k-1,i+1,[...A,U[i]]);
}
const isF4collinear=(v,w)=>k4.has(mul(w,iv[v]));
const independentOverF8=(v,w)=>!k8.has(mul(w,iv[v]));
const B3=F.map(v=>F.map(w=>v>0&&w>0&&v!==w&&N[v]!==1&&isF4collinear(v,w)));
const B4=F.map(v=>F.map(w=>v>0&&w>0&&v!==w&&(
  isF4collinear(v,w)||(N[v]!==1&&N[w]!==1&&N[v^w]!==1&&independentOverF8(v,w))
)));
const inc=F.map(w=>F.map(v=>w>0&&v>0&&N[v]!==1&&N[v^w]!==1&&independentOverF8(w,v)));

function tokenColorable(U,w){
  const c=Array(U.length).fill(-1);
  for(let j=0;j<U.length;j++)if(c[j]===-1){
    c[j]=0;const Q=[j];
    for(let i=0;i<Q.length;i++)for(let k=0;k<U.length;k++)if(inc[w][U[k]^U[Q[i]]]){
      if(c[k]===c[Q[i]])return false;
      if(c[k]===-1){c[k]=1-c[Q[i]];Q.push(k);}
    }
  }
  return true;
}
function valid(S){
  const P=new Set(S);
  for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++)for(let k=j+1;k<S.length;k++){
    const v=S[i]^S[j],w=S[i]^S[k];
    if(B3[v][w]||B4[v][w]&&P.has(S[i]^v^w))return false;
  }
  for(const w of norm1){
    const U=S.filter(x=>x<(x^w)&&P.has(x^w));
    if(U.length>2&&!tokenColorable(U,w))return false;
  }
  return true;
}
function extend(P,x){
  const S=new Set(P);
  for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){
    const v=x^P[i],w=x^P[j];
    if(B3[v][w]||B4[v][w]&&S.has(x^v^w))return false;
  }
  // Only step classes containing a new doubled-hue edge need a fresh test.
  for(const y of P)if(N[x^y]===1){
    const w=x^y;
    const old=P.filter(p=>p<(p^w)&&S.has(p^w));
    if(old.length>=2&&!tokenColorable([x,...old],w))return false;
  }
  return true;
}

const planes=new Map();
for(const x of nz)for(const y of nz){
  const P=[...new Set([...k4].flatMap(a=>[...k4].map(b=>mul(a,x)^mul(b,y))))].sort((a,b)=>a-b);
  if(P.length===16)planes.set(P.join(),P);
}
assert(planes.size===21);
const sym=norm1.flatMap(t=>Array.from({length:6},(_,j)=>F.map(x=>mul(t,pow(x,1<<j)))));
function canonical(A){
  let best=null;
  for(const g of sym)for(const a of A){
    let stamp=0n;
    for(const x of A)stamp|=1n<<BigInt(g[x^a]);
    if(best===null||stamp<best)best=stamp;
  }
  return best;
}

const reps=new Map(), seedCounts=[0,0,0];
let checked7=0;
for(const P of planes.values()){
  const d=P.filter(x=>N[x]===1).length/3;
  assert(d===0||d===1||d===2);
  for(const U of choose(P.slice(1),6)){
    checked7++;
    assert(!valid([0,...U]),'7-point plane unexpectedly passed');
  }
  for(const U of choose(P.slice(1),5)){
    const A=[0,...U];
    if(!valid(A))continue;
    seedCounts[d]++;
    const key=canonical(A);
    if(!reps.has(key))reps.set(key,F.filter(x=>key>>BigInt(x)&1n));
  }
}
assert(checked7===105105 && seedCounts.join()=== '162,486,612' && reps.size===10);

let total=0;
const counts=[];
for(const A of reps.values()){
  const containing=[...planes.values()].filter(P=>A.every(x=>P.includes(x)));
  assert(containing.length===1);
  const M=new Set(containing[0]);
  let L=F.filter(x=>!M.has(x));
  const compatible=F.map(()=>Array(64).fill(false));
  for(const x of L)for(const y of L)if(x<y&&valid([...A,x,y]))compatible[x][y]=compatible[y][x]=true;
  const degree=F.map(x=>L.filter(y=>compatible[x][y]).length);
  L.sort((x,y)=>degree[y]-degree[x]||x-y);
  let nodes=0;
  function search(P,C){
    assert(++total<=250000,'hard node bound reached, no conclusion');
    nodes++;
    assert(P.length<17,'17-site support unexpectedly passed');
    for(let j=0;j<C.length;j++){
      if(P.length+C.length-j<17)return;
      const x=C[j];
      if(extend(P,x))search([...P,x],C.slice(j+1).filter(y=>compatible[x][y]));
    }
  }
  search(A,L);
  counts.push(nodes);
  console.log(A.join(','),nodes);
}
assert(total===86209);
assert(counts.join()==='6958,8654,10626,10644,12793,6985,3562,7456,1277,17254');
console.log('105105 plane tests, 1260 six-point seeds, 10 normalized searches, 86209 nodes, zero 17-site supports without a monochromatic triple');
