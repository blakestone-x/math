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
let allowed=0;
function badTriple(v,w){return v>0&&w>0&&v!==w&&N[v]!==1&&N[v]!==allowed&&isF4collinear(v,w);}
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
    if(badTriple(v,w)||B4[v][w]&&P.has(S[i]^v^w))return false;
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
    if(badTriple(v,w)||B4[v][w]&&S.has(x^v^w))return false;
  }
  // Only step classes containing a new doubled-hue edge need a fresh test.
  for(const y of P)if(N[x^y]===1){
    const w=x^y;
    const old=P.filter(p=>p<(p^w)&&S.has(p^w));
    if(old.length>=2&&!tokenColorable([x,...old],w))return false;
  }
  return true;
}


const omega=[...k4].find(x=>x!==0&&x!==1);
const hues=[...new Set([...k8].filter(x=>x!==0&&x!==1).map(x=>Math.min(x,pow(x,2),pow(x,4))))];
assert(hues.join()==='14,15');
const label=A=>A.reduce((m,x)=>m|(1n<<BigInt(x)),0n);
const expected=new Map([
  [14,{A:'0,8,25',raw:119,seeds:25,six:20,seven:5,nodes:101414}],
  [15,{A:'0,4,45',raw:116,seeds:22,six:19,seven:3,nodes:86213}],
]);
let total=0;
for(const r of hues){
  allowed=r;
  const a=nz.find(x=>N[x]===r),A=[0,a,mul(a,omega)];
  const line=[...k4].map(x=>mul(x,a)), anchor=label(A);
  assert(A.join()===expected.get(r).A);
  const sym=[];
  // j=0,3 fixes the hue in F8. Translating by the image of a marked
  // triangle vertex preserves the distinguished triangle only when tested.
  for(const j of [0,3])for(const t of norm1)for(const b of A){
    const g=F.map(x=>mul(t,pow(x^b,1<<j)));
    if(label(A.map(x=>g[x]))===anchor)sym.push(g);
  }
  assert(sym.length===6);
  function canonical(S){
    let best=null;
    for(const g of sym){
      const z=label(S.map(x=>g[x]));
      if(best===null||z<best)best=z;
    }
    return best;
  }
  const planes=new Map();
  for(const b of nz){
    const P=[...new Set([...k4].flatMap(x=>[...k4].map(y=>mul(x,a)^mul(y,b))))].sort((a,b)=>a-b);
    if(P.length===16)planes.set(P.join(),P);
  }
  assert(planes.size===5);
  const seeds=new Map();let raw=0;
  for(const P of planes.values()){
    const outside=P.filter(x=>!line.includes(x));
    // The triangle line's fourth point is never available.
    for(let s=3;s<=5;s++)for(const U of choose(outside,s)){
      const S=[...A,...U];
      if(!valid(S))continue;
      assert(s<5,'an anchored plane has eight sites');
      raw++;
      const key=canonical(S);
      if(!seeds.has(key)){
        const V=F.filter(x=>key>>BigInt(x)&1n);
        const Q=[...planes.values()].filter(P=>V.every(x=>P.includes(x)));
        assert(Q.length===1);
        seeds.set(key,{V,P:Q[0]});
      }
    }
  }
  let nodes=0;
  for(const {V,P} of seeds.values()){
    const Q=new Set(P),L=F.filter(x=>!Q.has(x)&&extend(V,x));
    const edges=F.map(()=>F.map(()=>false));
    for(const x of L)for(const y of L)if(x<y&&extend([...V,x],y))edges[x][y]=edges[y][x]=true;
    const degree=F.map(x=>L.filter(y=>edges[x][y]).length);
    L.sort((a,b)=>degree[b]-degree[a]||a-b);
    function search(S,C){
      nodes++;
      assert(++total<=250000,'hard node cap reached, no conclusion');
      assert(S.length<17,'17-site support unexpectedly passed');
      for(let j=0;j<C.length;j++){
        if(S.length+C.length-j<17)return;
        const x=C[j];
        if(extend(S,x))search([...S,x],C.slice(j+1).filter(y=>edges[x][y]));
      }
    }
    search(V,L);
  }
  const six=[...seeds.values()].filter(z=>z.V.length===6).length;
  const got={A:A.join(),raw,seeds:seeds.size,six,seven:seeds.size-six,nodes};
  assert(JSON.stringify(got)===JSON.stringify(expected.get(r)));
  console.log('allowed monochromatic hue',r,JSON.stringify(got),'no completion');
}
assert(total===187627);
console.log('187627 exact nodes; no 17-site support with monochromatic affine triples in just one hue');
