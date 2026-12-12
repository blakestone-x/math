'use strict';
// Exact all-one-valuation nonsplit F8 test, with no restriction on base ramification.
// Residue search and R=O_U/(4) arithmetic adapted from review169 (62fe7469).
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
    if(B4[v][w]&&P.has(S[i]^v^w))return false;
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
    if(B4[v][w]&&S.has(x^v^w))return false;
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



const x8=F.map(x=>pow(x,8));
const lift=F.map(x=>Array.from({length:6},(_,i)=>(x>>i)&1));
const hi=a=>a.reduce((m,z,i)=>m|((z>>1&1)<<i),0);
const lo=a=>a.reduce((m,z,i)=>m|((z&1)<<i),0);
function prod4(a,b){
 const T=Array(11).fill(0);
 for(let i=0;i<6;i++)for(let j=0;j<6;j++)T[i+j]+=a[i]*b[j];
 for(let i=10;i>=6;i--){T[i-6]-=T[i];T[i-5]-=T[i];}
 return T.slice(0,6).map(x=>x&3);
}
function sub4(a,b){return a.map((v,i)=>(v-b[i])&3);}
function add4(a,b){return a.map((v,i)=>(v+b[i])&3);}
const H4=F.map(x=>F.map(y=>{
 const v=prod4(sub4(lift[x],lift[y]),sub4(lift[x8[x]],lift[x8[y]]));
 assert(lo(v)===N[x^y]);
 return hi(v);
}));

function power4(x,n){
 let r=lift[1];while(n){if(n&1)r=prod4(r,x);x=prod4(x,x);n>>=1;}return r;
}
const twice4=a=>a.map(x=>(2*x)&3);
const teich=lift.map(a=>power4(a,64));
for(const x of F){
 assert(lo(teich[x])===x && sub4(power4(teich[x],64),teich[x]).every(v=>v===0));
 for(const y of F){
  assert(sub4(prod4(teich[x],teich[y]),teich[mul(x,y)]).every(v=>v===0));
  // In characteristic two sqrt(xy)=(xy)^32.  There is a carry in
  // Teichmuller addition, and the coefficient-wise section used by the
  // solver is not the Teichmuller section.
  const lhs=add4(teich[x],teich[y]);
  const rhs=add4(teich[x^y],twice4(teich[pow(mul(x,y),32)]));
  assert(sub4(lhs,rhs).every(v=>v===0),'Teichmuller carry identity');
  for(let j=0;j<6;j++){
    const u=1<<j, a=add4(lift[x],twice4(lift[u])), b=add4(lift[x8[x]],twice4(lift[u]));
    const v=sub4(lift[x],lift[y]),w=sub4(lift[x8[x]],lift[x8[y]]);
    assert(hi(prod4(sub4(a,lift[y]),w))===(H4[x][y]^mul(u,x8[x^y])));
    assert(hi(prod4(v,sub4(b,lift[x8[y]])))===(H4[x][y]^mul(u,x^y)));
  }
 }
}

function addEq(B,row,value){
  for(let j=0;j<row.length;j++)if(row[j]){
      if(B[j]===undefined){
        const inv=iv[row[j]];
        for(let k=j;k<row.length;k++)row[k]=mul(row[k],inv);
        B[j]=[row,mul(value,inv)];
        return true;
      }
      const [e,b]=B[j],c=row[j];
      for(let k=j;k<e.length;k++)row[k]^=mul(c,e[k]);
      value^=mul(c,b);
  }
  return value===0;
}
// B tracks homogeneous coefficient rank even after affine inconsistency.
// R[0] is an irreversible inconsistent-mod-4 flag; hue 0 is not used.
function addMono(B,R,S,x){
 const i=S.length;
 for(let j=0;j<i;j++){
    const y=S[j],r=N[x^y];
    if(r===1)continue; // no assumptions on the two actual values in the doubled hue
    if(!R[r]){R[r]=[j,i];continue;}
    const [k,l]=R[r];
    const a=S[k],b=(l===i)?x:S[l];
    const row=new Uint8Array(2*(i+1));
    const u=x^y,v=a^b;
    row[2*j]^=x8[u];row[2*i]^=x8[u];row[2*j+1]^=u;row[2*i+1]^=u;
    row[2*k]^=x8[v];row[2*l]^=x8[v];row[2*k+1]^=v;row[2*l+1]^=v;
    if(!addEq(B,row,H4[x][y]^H4[a][b]))R[0]=true;
 }
 const n=i+1,rank=B.filter(e=>e!==undefined).length;
 if(n>=2)assert(rank<=2*n-4,'four independent affine gauge vectors');
 if(!R[0])return true;
 if(rank<2*n-4){ nonrigid[n]++;return true; }
 rejected[n]++;
 return false;
}

const nonunit=[...k8].filter(x=>x>1),allowedPairs=new Map([[0,[14]],[1,[15]]]);
assert([...new Set(nonunit.map(x=>Math.min(x,pow(x,2),pow(x,4))))].join()==='14,15');
const expected=new Map([[14,[1479,286,286,346]],[15,[850,164,164,171]]]);
const rejected=Array(18).fill(0),nonrigid=Array(18).fill(0);
let total=0;
for(const D of allowedPairs.values()){
  const r=D[0];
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
  let nodes=0;
  assert(sym.length===6);
  let liftSeeds=0;
  for(const {V,P} of seeds.values()){

    const B=[],R=[];let ok=true;
    for(let i=0;i<V.length;i++)if(!addMono(B,R,V.slice(0,i),V[i])){ok=false;break;}
    if(!ok)continue;
    liftSeeds++;
    const Q=new Set(P),L=F.filter(x=>!Q.has(x)&&extend(V,x)&&addMono(B.slice(),R.slice(),V,x));
    const edges=F.map(()=>F.map(()=>false));

    for(const x of L){
      const BB=B.slice(),RR=R.slice();assert(addMono(BB,RR,V,x));
      for(const y of L)if(x<y&&extend([...V,x],y)&&addMono(BB.slice(),RR.slice(),[...V,x],y))edges[x][y]=edges[y][x]=true;
    }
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
    function search(S,C,basis,roots){
      nodes++;
      assert(++total<=10000,'hard node cap reached, no conclusion');
      assert(S.length<17,'17-site support unexpectedly passes the gauge obstruction');
      const [X,B]=colorSort(C);
      for(let j=X.length-1;j>=0;j--){
        if(S.length+B[j]<17)return;
        const x=X[j];
        // C has already been checked for singular extension to the prefix.
        const U=[...S,x],R=X.slice(0,j).filter(y=>edges[x][y]&&extend(U,y));
        const bb=basis.slice(),rr=roots.slice();
        if(addMono(bb,rr,S,x))search(U,R,bb,rr);
      }
    }
    search(V,L,B,R);
  }
  const got=[raw,seeds.size,liftSeeds,nodes];
  assert(got.join()===expected.get(r).join(),'per-orbit counts');
  console.log(r,got.join());
}


assert(total===517,'total search nodes');
assert(rejected.join()==='0,0,0,0,0,0,0,2181,87244,60487,19037,1484,0,0,0,0,0,0','rigid inconsistent prefix checks by size');
assert(nonrigid.join()==='0,0,0,0,0,3,123,3112,5703,2491,475,9,0,0,0,0,0,0','nonrigid inconsistent prefix checks by size');
console.log(JSON.stringify({total,completions:0,rejected,nonrigid}));
