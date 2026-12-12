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
let allowed=new Set;
function badTriple(v,w){return v>0&&w>0&&v!==w&&N[v]!==1&&!allowed.has(N[v])&&isF4collinear(v,w);}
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
const label=A=>A.reduce((m,x)=>m|(1n<<BigInt(x)),0n);


const expectedTable=[
  ['14,15',[158,35,4746,0,0]],['14,22',[224,46,5219,0,0]],['14,23',[296,59,4772,0,0]],
  ['14,24',[128,28,3366,0,0]],['15,22',[221,43,3701,0,0]],
  ['14,15,22',[390,81,15425,24,0]],['14,15,23',[347,71,11164,0,0]],
  ['14,15,24',[179,40,9653,0,0]],['14,15,25',[335,69,16261,5,0]],
  ['14,22,24',[236,50,11631,0,0]],['14,22,25',[410,82,13562,0,0]],
  ['14,23,25',[1130,214,58789,349,0]],['15,22,24',[344,65,11761,0,0]],
];
const expected=new Map(expectedTable), nonunit=[...k8].filter(x=>x>1);
for(const m of [2,3]){
 const allowedPairs=new Map;
 for(const D of choose(nonunit,m)){
  const key=Array.from({length:3},(_,j)=>D.map(x=>pow(x,1<<j)).sort((a,b)=>a-b).join()).sort()[0];
  allowedPairs.set(key,key.split(',').map(Number));
 }
 assert(allowedPairs.size===(m===2?5:8));
 let total=0;
for(const D of allowedPairs.values()){
  allowed=new Set(D);const r=D[0];
  const a=nz.find(x=>N[x]===r),A=[0,a,mul(a,omega)];
  const line=[...k4].map(x=>mul(x,a)), anchor=label(A);

  const sym=[];
  // j=0,3 fixes the hue in F8. Translating by the image of a marked
  // triangle vertex preserves the distinguished triangle only when tested.
  for(const j of [0,3])for(const t of norm1)for(const b of A){
    const g=F.map(x=>mul(t,pow(x^b,1<<j)));
    if(label(A.map(x=>g[x]))===anchor)sym.push(g);
  }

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
    for(let s=3;s<=7;s++)for(const U of choose(outside,s)){
      const S=[...A,...U];
      if(!valid(S))continue;
      assert(s<7,'an anchored plane has ten sites');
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
  let nodes=0,full=0,freq=0;
  assert(sym.length===6);
  for(const {V,P} of seeds.values()){
    const Q=new Set(P),L=F.filter(x=>!Q.has(x)&&extend(V,x));
    const edges=F.map(()=>F.map(()=>false));
    for(const x of L)for(const y of L)if(x<y&&extend([...V,x],y))edges[x][y]=edges[y][x]=true;
    const degree=F.map(x=>L.filter(y=>edges[x][y]).length);
    L.sort((a,b)=>degree[b]-degree[a]||a-b);

    function colorSort(C) {
      // Greedy partition into independent sets of the static pair graph.
      const xs=[], colors=[]; let left=C.slice(),q=0;
      while(left.length){
        q++;const rest=[],thisClass=[];
        for(const x of left){
          if(thisClass.some(y=>edges[x][y]))rest.push(x);
          else {thisClass.push(x);xs.push(x);colors.push(q);}
        }
        left=rest;
      }
      return [xs,colors];
    }
    function search(S,C){
      nodes++;
      assert(++total<=500000,'hard node cap reached, no conclusion');
      if(S.length===17){
       full++;
       const E=Array(64).fill(0);
       for(let i=0;i<17;i++)for(let j=0;j<i;j++)E[N[S[i]^S[j]]]++;
       const v=[...k8].filter(x=>x!==0&&x!==1).map(x=>E[x]);
       const ok=E[1]>=22&&E[1]<=28&&v.every(e=>e>=18)||E[1]>=36&&E[1]<=42&&v.filter(e=>e>=18).length===5&&v.some(e=>e>=4&&e<=10);
       if(ok)freq++;
       return;
      }
      const [X,B]=colorSort(C);
      for(let j=X.length-1;j>=0;j--){
        if(S.length+B[j]<17)return;
        const x=X[j];
        // C has already been checked for singular extension to the prefix.
        const U=[...S,x],R=X.slice(0,j).filter(y=>edges[x][y]&&extend(U,y));
        search(U,R);
      }
    }
    search(V,L);
  }
  const got=[raw,seeds.size,nodes,full,freq];
  assert(got.join()===expected.get(D.join()).join(),'per-case counts '+D);
  console.log(D.join(),got.join());
}

assert(total===(m===2?21804:148246));
console.log('allowed hues',m,'exact total nodes',total);
}
console.log('At least three geometric mono-triangle hues; at least four after the #132 frequency window');
