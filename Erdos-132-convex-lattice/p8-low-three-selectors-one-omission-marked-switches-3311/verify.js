"use strict";
function splitCert(profiles,maxDepth=30,maxVisits=1000000) {
 const Q=1n<<44n;
 const loDiv=(a,b)=>{if(b<=0n)throw Error("bad divisor");return a>=0n?a/b:-((-a+b-1n)/b);};
 const hiDiv=(a,b)=>-loDiv(-a,b);
 const min=A=>A.reduce((a,b)=>a<b?a:b),max=A=>A.reduce((a,b)=>a>b?a:b);
 const J=(n,d=1)=>[loDiv(BigInt(n)*Q,BigInt(d)),hiDiv(BigInt(n)*Q,BigInt(d))];
 const one=J(1),zero=J(0);
 const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
 const mul=(a,b)=>{const v=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [loDiv(min(v),Q),hiDiv(max(v),Q)];};
 const square=a=>{const U=max([a[0]*a[0],a[1]*a[1]]),L=a[0]<=0n&&a[1]>=0n?0n:min([a[0]*a[0],a[1]*a[1]]);return[loDiv(L,Q),hiDiv(U,Q)];};
 const div=(a,b)=>{if(b[0]<=0n)return null;let terms=[];for(const A of a)for(const B of b)terms.push([loDiv(A*Q,B),hiDiv(A*Q,B)]);return [min(terms.map(x=>x[0])),max(terms.map(x=>x[1]))];};
 const isqrt=x=>{if(x<0n)throw Error("negative sqrt");if(x<2n)return x;let a=1n<<BigInt(Math.ceil(x.toString(2).length/2));while(true){const b=(a+x/a)>>1n;if(b>=a)return a;a=b;}};
 const root=a=>{if(a[1]<0n)return null;const low=max([a[0],0n]),l=isqrt(low*Q),h=isqrt(a[1]*Q);return [l,h*h===a[1]*Q?h:h+1n];};
 const complex=(re,im)=>[re,im], cv=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],cvsub=(a,b)=>[sub(a[0],b[0]),sub(a[1],b[1])],
 cm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))], scale=(a,b)=>[mul(a[0],b),mul(a[1],b)];
 const greatest=(x,y)=>x[0]>y[1], lesser=(x,y)=>x[1]<y[0];
 const clip=(a,b)=>{const L=max([a[0],b[0]]),H=min([a[1],b[1]]);return L>H?null:[L,H];};
 const tw=J(2),four=J(4),mmin=J(1,9);

 const capS=[J(6,125)[0],J(1,2)[1]],capC=[J(1,2)[0],Q],capY=[0n,Q];
 const conj=A=>[A[0],neg(A[1])], eq=(A,B)=>!greaterPair(A[0],B[0])&&!greaterPair(A[1],B[1]);
 function greaterPair(a,b){return greatest(a,b)||lesser(a,b);}
 const H0=J(1,2);
 function half(a){
  const s=clip(a,capS);if(!s)return null;
  const C=root(sub(one,square(s)));if(!C)return null;
  const H=complex(C,s),Z=cm(H,H);
  return {s,C,H,Z};
 }
 function full(Z){
  const C0=clip(Z[0],capC),S0=clip(Z[1],capY);
  if(!C0||!S0)return null;
  const Hc=root(mul(add(one,C0),H0));if(!Hc||Hc[0]<=0n)return null;
  const R=half(div(S0,mul(tw,Hc)));
  if(!R)return null;
  const Cr=clip(C0,R.Z[0]),Sr=clip(S0,R.Z[1]);
  if(!Cr||!Sr)return null;
  R.Z=[Cr,Sr];return R;
 }
 function makePlan(profile){
  const runs=[0,1,2,3,4,5].map(i=>profile.a.includes(i+1)?2:1);
  let i=0;const coords=runs.map(r=>{const ix=Array.from({length:r},(_,j)=>i+j);i+=r;return ix;});
  const starts=[0,...coords.flatMap(A=>A.slice(1)),...profile.marks.filter(j=>j<=5).map(j=>coords[j][0])].sort((a,b)=>a-b), labels=Array.from({length:i},(_,i)=>{
   const chain=starts.findLastIndex(x=>x<=i);return [chain,(i-starts[chain])%2];
  });
  const anchors=new Map(),instructions=[],rels=[];let diag=false;
  for(const r of profile.S){
   const A=coords[r-1];
   if(A.length===1){
    const [j,p]=labels[A[0]];
    if(anchors.has(j)&&anchors.get(j)!==p)diag=true;
    anchors.set(j,p);
   }else rels.push(A.map(i=>labels[i]));
  }
  const known=new Set(anchors.keys());let free=[];
  while(known.size<starts.length){
   let prog=false;
   for(const E of rels){
    if(known.has(E[0][0])!==known.has(E[1][0])){
     const a=known.has(E[0][0])?E[0]:E[1],b=a===E[0]?E[1]:E[0];
     instructions.push([a,b]);known.add(b[0]);prog=true;
    }
   }
   if(!prog&&known.size<starts.length){const j=starts.map((_,i)=>i).find(j=>!known.has(j));free.push(j);known.add(j);}
  }
  return {coords,labels,anchors,instructions,free,diag};
 }
 function evalBox(k,s,V,profile,plan){
  if(plan.diag){s=root(mul(sub(one,k),J(1,4)));if(!s)return 'impossible';}
  const t=half(s);if(!t)return "impossible";
  const K2=sub(one,square(k));const D=div(one,k);
  const cos_c=mul(add(one,k),H0);
  if(plan.diag&&greaterPair(t.Z[0],cos_c))return "impossible";
  const C0=root(sub(one,square(mul(D,t.s))));if(!C0)return "impossible";
  const m=sub(mul(D,t.C),C0);
  if(lesser(m,J(1,9)))return "impossible";
  function partner(a){
   if(a.P)return a.P;
   let U=clip(add(a.s,div(K2,mul(four,a.s))),capY);
   if(!U)return null;
   const V=root(sub(one,square(U)));if(!V)return null;
   const b=full(cm([V,U],conj(a.H)));
   if(b){a.P=b;b.P=a;}return b;
  }
  const seeds=[];
  for(const [j,p] of plan.anchors){seeds[j]=p?partner(t):t;if(!seeds[j])return "impossible";}
  for(const [i,j] of plan.free.entries()){seeds[j]=half(V[i]);if(!seeds[j])return 'impossible';}
  const get=([j,p])=>p?partner(seeds[j]):seeds[j];
  for(const [A,B] of plan.instructions){
   const a=get(A);if(!a)return "impossible";
   const b=full(cm(t.Z,conj(a.Z)));if(!b)return "impossible";
   seeds[B[0]]=B[1]?partner(b):b;
   if(!seeds[B[0]])return "impossible";
  }
  const atoms=plan.labels.map(get);
  if(atoms.some(a=>!a))return "impossible";
  for(const a of atoms)if(lesser(mul(mul(tw,D),a.s),m))return "impossible";
  function asinLow(A){
   const x=A[0];const s3=loDiv(x*x*x,Q*Q);
   const s5=loDiv(s3*x*x,Q*Q),s7=loDiv(s5*x*x,Q*Q);
   return x+loDiv(s3,6n)+loDiv(3n*s5,40n)+loDiv(5n*s7,112n);
  }
  const sumLo=2n*atoms.reduce((acc,A)=>acc+asinLow(A.s),0n);
  const rad=root(mul(sub(one,k),H0));if(!rad)return "impossible";
  if(sumLo+4n*asinLow(rad)>J(355,113)[1])return "impossible";
  const turns=plan.coords.map(L=>L.length===1?atoms[L[0]].Z:cm(atoms[L[0]].Z,atoms[L[1]].Z));
  for(const R of turns)if(lesser(R[0],H0)||lesser(R[1],zero))return "impossible";
  for(const i of profile.S){if(!eq(turns[i-1],t.Z))return "impossible";turns[i-1]=t.Z;}
  let H=complex(one,zero);
  for(const R of turns){H=cm(H,R);if(lesser(H[1],zero))return "impossible";}
  if(lesser(H[0],sub(one,mul(tw,square(k)))))return "impossible";
  const g=profile.a[0]??profile.S[0],heading=[],P=[];
  heading[g]=complex(one,zero);P[g]=complex(zero,zero);
  for(let j=g+1;j<7;j++)heading[j]=cm(heading[j-1],turns[j-1]);
  for(let j=g-1;j>=0;j--)heading[j]=cm(heading[j+1],conj(turns[j]));
  for(let j=g;j<7;j++)P[j+1]=cv(P[j],scale(heading[j],j%2?neg(D):D));
  for(let j=g-1;j>=0;j--)P[j]=cvsub(P[j+1],scale(heading[j],j%2?neg(D):D));
  function d2(a,b){const E=cvsub(a,b);return add(square(E[0]),square(E[1]));}
  if(!profile.marks.includes(6)&&greaterPair(d2(P[0],P[6]),one)||!profile.marks.includes(7)&&greaterPair(d2(P[1],P[7]),one))return 'impossible';
  const mates=[-1,0,1,2,3,4,5,6];
  for(const i of profile.a){
   const v=cm(heading[i-1],atoms[plan.coords[i-1][0]].Z);
   P.push(cv(P[i],scale(v,i%2?neg(D):D)));mates.push(i);
  }
  const weight=div(mul(m,k),t.C);
  for(const j of profile.S){const mid=scale(cv(P[j-1],P[j+1]),H0);P.push(cv(P[j],scale(cvsub(mid,P[j]),weight)));mates.push(-1);}
  for(const [i,j,b] of [[6,1,8],[7,0,9]]){
   if(profile.marks.includes(b))continue;
   const w=cvsub(P[j],P[i]), L2=add(square(w[0]),square(w[1]));
   if(lesser(L2,square(m))||greatest(L2,one))return "impossible";
   const hs=root(sub(one,mul(J(1,4),L2))),L=root(L2);
   if(!hs||!L)return "impossible";
   const z=div(hs,L);if(!z)return "split";
   P.push(cv(scale(cv(P[i],P[j]),H0),scale([neg(w[1]),w[0]],z)));mates.push(-1);
  }
  const distances=[];
  for(let i=0;i<P.length;i++)for(let j=i+1;j<P.length;j++){
   const D2=d2(P[i],P[j]);
   if(greatest(D2,one)&&mates[j]!==i)return "impossible";
   if(lesser(D2,square(m)))return "impossible";
   distances.push(D2);
  }
  distances.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);
  let count=0,last=-1n;
  for(const a of distances)if(a[0]>last){last=a[1];count++;}
  return count>=13?"rank":"split";
 }
 const initK=[J(1000,1143)[0],J(100,109)[1]],initS=[J(6,125)[0],J(2,5)[1]],
  W=[initK[1]-initK[0],initS[1]-initS[0],capS[1]-capS[0],capS[1]-capS[0]];
 const out=[];
 for(const profile of profiles){
  const plan=makePlan(profile),box=[initK,...(plan.diag?[]:[initS]),...plan.free.map(_=>capS)];
  const Wp=plan.diag?[W[0],...plan.free.map(_=>W[2])]:W;
  const work=[[box,0]],counts={impossible:0,rank:0,split:0,maxDepth:0,visits:0};
  let live=0;const extra=[];
  while(work.length){
    const [B,d]=work.pop();counts.maxDepth=Math.max(counts.maxDepth,d);
    if(++counts.visits>maxVisits){live+=work.length+1;break;}
    const z=evalBox(B[0],plan.diag?null:B[1],B.slice(plan.diag?1:2),profile,plan);
    if(z!=="split"){counts[z]++;continue;}
    if(d>=maxDepth){live++;if(extra.length<3)extra.push(B.map(A=>A.map(String)));continue;}
    counts.split++;let i=0;
    for(let j=1;j<B.length;j++)if((B[j][1]-B[j][0])*Wp[i]>(B[i][1]-B[i][0])*Wp[j])i=j;
    const mid=(B[i][0]+B[i][1])>>1n;
    const L=[...B],R=[...B];L[i]=[B[i][0],mid];R[i]=[mid,B[i][1]];
    work.push([L,d+1],[R,d+1]);
  }
  out.push({profile,counts,live,extra,free:plan.free.length});
 }
 return out;
}

function replay(){
 const ar=k=>Array.from({length:k},(_,i)=>i+1);
 const triples=ar(6).flatMap(i=>ar(6).filter(j=>j>i).flatMap(j=>ar(6).filter(k=>k>j).map(k=>[i,j,k])));
 const charts=ar(3).flatMap(a=>[6,7,8,9].flatMap(h=>triples.map(S=>({a:[a],S,marks:[h]}))));
 const results=splitCert(charts,33,170000);
 const table=[6,7,8,9].map(g=>{
   const A=results.filter(x=>x.profile.marks[0]===g), sum=k=>A.reduce((r,z)=>r+(k==="live"?z.live:z.counts[k]),0);
   return [g,A.length,sum("impossible"),sum("rank"),sum("split"),Math.max(...A.map(v=>v.counts.maxDepth)),sum("live")].join(" ");
 });
 const out=table.join("\n");
 if(out!=="6 60 31244 9140 40324 24 0\n7 60 29105 8883 37928 24 0\n8 60 29349 8168 37457 24 0\n9 60 29101 8176 37217 24 0")throw Error(out);
 return "hole charts impossible rank splits maxDepth live\n"+out+"\n";
}
if(typeof console!=="undefined")console.log(replay().trimEnd());
