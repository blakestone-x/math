"use strict";
const signs=[-1,1], G=[], V=[];
for(const a of signs)for(const b of signs)for(const c of signs)G.push(t=>[4*a,2*b,4*c]);
for(const a of signs)for(const b of signs)G.push(t=>[4*a,(2+t)*b,0]);
for(const b of signs)for(const c of signs)G.push(t=>[0,(4-t)*b,4*c]);
for(const b of signs)G.push(t=>[0,4*b,0]);
for(const a of signs){V.push(t=>[4*a,0,0],t=>[0,0,4*a]);}
for(const a of signs)for(const b of signs)for(const c of signs)V.push(t=>[a*(2-t),4*b,c*t]);
const dot=(a,b)=>a[0]*b[0]+a[1]*b[1]+a[2]*b[2];
const endpoint=[0,1,2,3,4,5,6,7,12,13,14,15];
const Q=endpoint.map(i=>G[i]);G.length=0;G.push(...Q); const mF=G.length;
const mask=G.map(g=>V.map((v,i)=>[dot(g(0),v(0)),dot(g(1),v(1)),i]).filter(([a,b])=>a===16).map(x=>x[2]));
const fRange=(g,a,p,q)=>{let lo=Infinity,hi=-Infinity;for(const i of mask[a]) for(const t of [p,q]) {const x=dot(G[g](t),V[i](t));lo=Math.min(lo,x);hi=Math.max(hi,x)}return [lo,hi]};
function list(p,q,type){const range=G.map((g,i)=>G.map((h,j)=>fRange(i,j,p,q)));
let S=G.map((g,i)=>G.map((h,j)=>G.map((k,l)=>l).filter(l=>range.every(row=>{let [a,b]=row[i],[c,d]=row[j],[e,f]=row[l];
 return type===1?e<=b+d&&a+c<=f:e<=b-c&&a-d<=f}))));
let n=0,tri=0;for(let i=0;i<mF;i++)for(let j=0;j<mF;j++)for(let k=0;k<mF;k++){const w=S[i][j].length*S[j][k].length*(type===1?S[i][k].length:S[k][i].length);n+=w;if(w)tri++;}
return [n,tri,S.flat().reduce((a,b)=>a+b.length,0)];}

function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b){const c=a%b;a=b;b=c;}return a;}
const cross=(u,v)=>[u[1]*v[2]-u[2]*v[1],u[2]*v[0]-u[0]*v[2],u[0]*v[1]-u[1]*v[0]];
function normalized(x){let d=gcd(gcd(x[0],x[1]),x[2]);if(!d)return;if(x.find(a=>a)!==Math.abs(x.find(a=>a)))d=-d;return x.map(v=>v/d);}
function deep(p,q,den,sgn){
 const X=V.map(v=>v((p+q)/(2*den)).map(x=>x*2*den));
 const edges=new Map();for(let i=0;i<X.length;i++)for(let j=0;j<i;j++){let e=normalized(X[i].map((v,k)=>v-X[j][k]));if(e)edges.set(e.join(","),e);}
 const E=[...edges.values()], N=new Map();for(let i=0;i<E.length;i++)for(let j=0;j<i;j++){let n=normalized(cross(E[i],E[j]));if(n)N.set(n.join(","),n);}
 for(const g of G){let n=normalized(g((p+q)/(2*den)).map(x=>x*2*den));N.set(n.join(","),n);}
 const nodes=[p,q].map(t=>V.map(v=>v(t/den).map(x=>x*den)));
 const range=[...N.values()].map(n=>mask.map(M=>{let lo=Infinity,hi=-Infinity;for(const X of nodes)for(const i of M){const v=dot(n,X[i]);lo=Math.min(lo,v);hi=Math.max(hi,v);}return [lo,hi]}));
 const S=G.map((g,i)=>G.map((h,j)=>G.map((k,l)=>l).filter(l=>range.every(row=>{let [a,b]=row[i],[c,d]=row[j],[e,f]=row[l];return sgn===1?e<=b+d&&a+c<=f:e<=b-c&&a-d<=f}))));
 let n=0,tri=0;for(let i=0;i<mF;i++)for(let j=0;j<mF;j++)for(let k=0;k<mF;k++){const w=S[i][j].length*S[j][k].length*(sgn===1?S[i][k].length:S[k][i].length);n+=w;if(w)tri++;}
 return [n,tri,S.flat().reduce((a,b)=>a+b.length,0),N.size,S];
}

const det=([a,d,g],[b,e,h],[c,f,i])=>a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g);
const F=G.map(g=>g(0)), key=v=>v.join(","), neg=F.map(v=>F.findIndex(w=>key(w)===key(v.map(x=>-x))));
function rot(sgn){
 const U=sgn===1?[[1,0,0],[0,1,0],[0,0,1],[1,1,0],[0,1,1],[1,0,1]]:[[1,0,0],[0,1,0],[0,0,1],[1,-1,0],[0,1,-1],[-1,0,1]];
 const Y=U.concat(U.map(m=>m.map(x=>-x))), index=new Map(Y.map((x,i)=>[key(x),i])), autom=[];
 for(const a of Y)for(const b of Y)for(const c of Y)if(Math.abs(det(a,b,c))===1){
 const im=U.map(([i,j,k])=>index.get(key(a.map((x,l)=>x*i+b[l]*j+c[l]*k))));
 if(im.every(i=>i!==undefined))autom.push(im);
 }
 
 const hex=[[4,0,0],[-4,0,0],[2,4,0],[-2,4,0],[2,-4,0],[-2,-4,0]], hset=new Set(hex.map(key));
 const refl=[];
 for(const u of hex)for(const v of hex)for(const c of signs){
 const R=[u.map(x=>2*x),v.map((x,i)=>2*x-u[i]),[0,0,8*c]];
 if(Math.abs(det(...R))!==512)continue;
 if(!hex.every(P=>hset.has(key(R[0].map((_,i)=>(P[0]*R[0][i]+P[1]*R[1][i])/8)))))continue;
 refl.push(F.map(g=>F.findIndex(h=>key(R.map(r=>dot(r,h)))===key(g.map(x=>8*x)))));
 }
 if(refl.length!==24)throw Error("not 24");
 
 const maps=[];for(const A of autom)for(const R of refl)maps.push([A.map(i=>i%6),A.map(i=>i>=6?R.map(x=>neg[x]):R)]);
 return [autom.length,maps];
}
function orbits(S,sp,sgn){
 let R=[],count=0, covered=0, raw=0, size=mF**6, mark=new Uint8Array(Math.ceil(size/8)), [aut,maps]=rot(sgn);
 const enc=m=>m.reduce((v,x)=>mF*v+x,0);
 for(let i=0;i<mF;i++)for(let j=0;j<mF;j++)for(let k=0;k<mF;k++)for(const u of S[i][j])for(const v of S[j][k])for(const w of (sgn===1?S[i][k]:S[k][i])){
 if(sgn===-1&&!sp[u][v].includes(neg[w]))continue;
 raw++;
 let m=[i,j,k,u,v,w], q=enc(m);if(mark[q>>3]&(1<<(q&7)))continue;
 count++; R.push(m);
 for(const [idx,f]of maps){let q=0;for(let d=0;d<6;d++)q=q*mF+f[d][m[idx[d]]];if(!(mark[q>>3]&(1<<(q&7)))){mark[q>>3]|=1<<(q&7);covered++;}}
 }
 if(covered!==raw)throw Error("not invariant "+covered+" vs "+raw);
 return [count,raw,aut,R];
}

function rankChart(f,sgn){
 const U=sgn===1?[[1,0,0],[0,1,0],[0,0,1],[1,1,0],[0,1,1],[1,0,1]]:[[1,0,0],[0,1,0],[0,0,1],[1,-1,0],[0,1,-1],[-1,0,1]];
 const M=f.map((a,i)=>F[a].flatMap(x=>U[i].map(y=>BigInt(x*y))).concat(16n));
 const abs=x=>x<0n?-x:x;
 function gcd(a,b){a=abs(a);b=abs(b);while(b){const d=a%b;a=b;b=d}return a;}
 let r=0;
 for(let c=0;c<9;c++){
 let i=r;while(i<6&&M[i][c]===0n)i++;if(i===6)continue;
 [M[i],M[r]]=[M[r],M[i]];
 for(let j=r+1;j<6;j++)if(M[j][c]){const T=M[j].map((x,k)=>M[r][c]*x-M[j][c]*M[r][k]), g=T.reduce((r,x)=>gcd(r,x),0n);M[j]=g?T.map(x=>x/g):T;}
 r++; if(r===6)break;
 }
 return [r,M.slice(r).every(row=>row[9]===0n)];
}

const absB=x=>x<0n?-x:x;
function gcdB(a,b){a=absB(a);b=absB(b);while(b){const c=a%b;a=b;b=c}return a}
const adjF=F.map(g=>F.map((h,j)=>j).filter(j=>{const A=new Set(V.map(v=>v(0)).filter(p=>dot(g,p)===16&&dot(F[j],p)===16).map(key));return A.size===2}));
if(adjF.some(v=>v.length!==3))throw Error("not triangles");

const ai=(n,k)=>Array(k).fill(0).map((_,i)=> i);
const posAll=(arr)=>arr.every(x=>x===0n);
function ratnorm(v){const g=v.reduce((s,x)=>gcdB(s,x),0n);if(!g)return v;return v.map(x=>x/g);}
function rref(rows){const M=rows.map(v=>v.slice()),piv=[];let r=0;
  for(let c=0;c<9;c++){let i=r;while(i<M.length&&M[i][c]===0n)i++;if(i===M.length)continue;
    [M[i],M[r]]=[M[r],M[i]];if(M[r][c]<0n)M[r]=M[r].map(x=>-x);
    for(let j=0;j<M.length;j++)if(j!==r&&M[j][c])M[j]=ratnorm(M[j].map((x,k)=>M[r][c]*x-M[j][c]*M[r][k]));
    piv.push(c);r++;if(r===M.length)break;
  }
  return {M,piv,free:ai(0,9).filter(k=>!piv.includes(k)),ok:M.slice(r).every(v=>!v[9])};
}
const crossB=([a,b,c],[d,e,f])=>[b*f-c*e,c*d-a*f,a*e-b*d],dotB=(u,v)=>u.reduce((a,x,i)=>a+x*v[i],0n);
function detB(A){
 const n=A.length;if(n===1)return A[0][0];if(n===2)return A[0][0]*A[1][1]-A[0][1]*A[1][0];
 if(n===3)return dotB(A[0],crossB(A[1],A[2]));let d=0n;
 for(let i=0;i<n;i++)if(A[0][i])d+=(i%2?-1n:1n)*A[0][i]*detB(A.slice(1).map(row=>row.filter((_,j)=>j!==i)));return d;
}
function subsets(n,d,fn){let a=[];function go(i,r){if(!r){fn(a);return;}for(let j=i;j<=n-r;j++){a.push(j);go(j+1,r-1);a.pop();}}go(0,d);}
function meet(G,H){
 const d=G.length;
 if(d===3){const [v,w,u]=G,C=crossB(w,u),D=dotB(v,C);if(!D)return;
   const H0=crossB(u,v),J=crossB(v,w),x=C.map((c,i)=>H[0]*c+H[1]*H0[i]+H[2]*J[i]);return ratnorm([...x,D].map(z=>D<0n?-z:z));}
 const D=detB(G);if(!D)return;const x=ai(0,d).map(j=>detB(G.map((v,i)=>v.map((x,k)=>k===j?H[i]:x))));
 return ratnorm([...x,D].map(z=>D<0n?-z:z));
}
function vertices(S,d){
 const V=new Map();subsets(S.length,d,indices=>{
  const cols=indices.map(i=>S[i]), x=meet(cols.map(v=>v.slice(0,d)),cols.map(v=>v[d]));if(x&&S.every(v=>sat(v,x)))V.set(key(x),x);});return [...V.values()];
}
const sat=(v,x)=>dotB(v.slice(0,-1),x.slice(0,-1))<=v.at(-1)*x.at(-1);
function clip(S,V,H,d){
 const keep=V.filter(x=>sat(H,x));if(keep.length===0||keep.length===V.length)return keep;
 const W=new Map(keep.map(x=>[key(x),x]));subsets(S.length,d-1,idx=>{
  const cols=[...idx.map(i=>S[i]),H],x=meet(cols.map(v=>v.slice(0,d)),cols.map(v=>v[d]));if(x&&S.every(v=>sat(v,x)))W.set(key(x),x);});return [...W.values()];
}
function chart(f,sgn){
 const U=sgn===1?[[1,0,0],[0,1,0],[0,0,1],[1,1,0],[0,1,1],[1,0,1]]:[[1,0,0],[0,1,0],[0,0,1],[1,-1,0],[0,1,-1],[-1,0,1]];
 const lin=(a,m)=>F[a].flatMap(x=>m.map(y=>BigInt(x*y))).concat(16n);
 const {M,piv,free,ok}=rref(f.map((a,i)=>lin(a,U[i])));if(!ok)return;
 const d=free.length;
 const Q=new Map();const red=(v)=>{for(let j=0;j<piv.length;j++){const k=piv[j],c=v[k],p=M[j][k];if(c)v=ratnorm(v.map((x,l)=>p*x-c*M[j][l]));}return free.map(i=>v[i]).concat(v[9]);};
 for(let i=0;i<6;i++)for(const a of adjF[f[i]]){const v=red(lin(a,U[i]));if(posAll(v.slice(0,d))){if(v[d]<0n)return;continue;}Q.set(key(v),v);}
 const X=(sgn===1?[[1,1,1]]:[[-1,1,1],[1,-1,1],[1,1,-1]]).map(m=>F.map((_,a)=>red(lin(a,m)).map(x=>-x)));
 const lift=(x)=>{const den=x[d]*M.slice(0,piv.length).reduce((p,row,j)=>p*row[piv[j]],1n), B=Array(9);
  free.forEach((v,i)=>B[v]=x[i]*(den/x[d]));
  piv.forEach((v,i)=>{const row=M[i];let y=x[d]*row[9];for(let j=0;j<d;j++)y-=row[free[j]]*x[j];B[v]=y*(den/(x[d]*row[v]));});
  return ratnorm([...B,den]);};
 return {S:[...Q.values()],X,lift,d,free,M,piv};
}
const P=[0,0,1],sp=deep(...P,1)[4],sm=deep(...P,-1)[4];
let cells=[],stats={},contact={};
for(const [S,sgn]of [[sp,1],[sm,-1]])for(const f of orbits(S,sp,sgn)[3]){
 const T=chart(f,sgn);if(!T)continue;
 const {S:S0,X,d,lift}=T,V=vertices(S0,d);const tag=[sgn,9-d,V.length?'feasible':'empty'].join(':');contact[tag]=(contact[tag]||0)+1;if(!V.length)continue;
 function go(S,V,i){
  if(i===X.length){const W=V.map(lift),name=[sgn,9-d].join(":");stats[name]=(stats[name]||0)+1;cells.push({sgn,f,W,V,S,T});return;}
  const seen=new Set();for(const H of X[i]){const Y=clip(S,V,H,d);if(!Y.length)continue;const k=Y.map(key).sort().join(";");if(seen.has(k))continue;seen.add(k);go([...S,H],Y,i+1);}
 }
 go(S0,V,0);
}

function matrixCols(v){return ai(0,3).map(j=>[v[j],v[j+3],v[j+6]]);}
const mixed=(A,B,C)=>{const a=matrixCols(A), b=matrixCols(B), c=matrixCols(C);return dotB(a[0],crossB(b[1],c[2]))+dotB(a[0],crossB(c[1],b[2]))+dotB(b[0],crossB(a[1],c[2]))+dotB(b[0],crossB(c[1],a[2]))+dotB(c[0],crossB(a[1],b[2]))+dotB(c[0],crossB(b[1],a[2]));};


const target=42n*64n;
function bc(W,sign){
 for(let i=0;i<W.length;i++)for(let j=0;j<=i;j++)for(let k=0;k<=j;k++){polarTests++;if(25n*sign*mixed(W[i],W[j],W[k])<target*W[i][9]*W[j][9]*W[k][9])return false;}
 return true;
}
const psd=(H)=>[H[0][0],H[1][1],H[2][2],H[0][0]*H[1][1]-H[0][1]**2n,H[0][0]*H[2][2]-H[0][2]**2n,H[1][1]*H[2][2]-H[1][2]**2n,detB(H)].every(x=>x>=0n);
const audit={};let fail=[], maxDepth=0, bernLeaves=0, convexLeaves=0, polarTests=0;
for(const {sgn,f,W,V,S,T} of cells){
 const sign=mixed(W[0],W[0],W[0])>0n?1n:-1n;
 if(W.some(w=>sign*mixed(w,w,w)<=0n))throw Error("mixed signs");
 const tag=[sgn,f].join(":");
 if(bc(W,sign)){audit.direct=(audit.direct||0)+1;continue;}
 const Z=T.lift([0n,0n,0n,1n]), E=ai(0,3).map(i=>T.lift([...ai(0,3).map(j=>i===j?1n:0n),1n]));
 const den=E.reduce((d,e)=>d*e[9],Z[9]), D=E.map(e=>e.slice(0,9).map((x,j)=>x*(den/e[9])-Z[j]*(den/Z[9])));
 const H=(b)=>D.map(a=>D.map(c=>sign*mixed(b,a,c)));
 const same=cells.filter(c=>c.sgn===sgn&&key(c.f)===key(f));
 const anchors=new Map();
 for(const c of same)for(let i=0;i<c.W.length;i++){const a=c.W[i],x=c.V[i];if(25n*sign*mixed(a,a,a)!==target*a[9]**3n||!psd(H(a)))continue;
  anchors.set(key(x),{a:x,g:D.map(d=>sign*mixed(a,a,d))});
 }
 let deepest=0, bern=0,local=0,seen=0;
 function go(S,V,depth){
  seen++;deepest=Math.max(deepest,depth);const W=V.map(T.lift);
  if(bc(W,sign)){bern++;return true;}
  if(anchors.size&&W.every(w=>psd(H(w)))){
    for(const {a,g} of anchors.values())if(V.every(v=>dotB(g,g.map((_,j)=>v[j]*a[3]-a[j]*v[3]))>=0n)){local++;return true;}
  }
  if(depth>=17){fail.push({tag,depth,d:T.d,V:V.map(x=>x.map(String))});return false;}
  const ranges=ai(0,3).map(j=>{let a=V[0],b=a;for(const v of V){if(v[j]*a[3]<a[j]*v[3])a=v;if(v[j]*b[3]>b[j]*v[3])b=v;}
    return {j,a,b,width:b[j]*a[3]-a[j]*b[3],wden:a[3]*b[3]};});
  const {a,b,j,width}=ranges.sort((x,y)=>{const v=y.width*x.wden-x.width*y.wden;return v>0n?1:v<0n?-1:0})[0];if(!width)throw Error("failed point");
  const half=ratnorm([...ai(0,3).map(k=>k===j?2n*a[3]*b[3]:0n),b[j]*a[3]+a[j]*b[3]]),neg=half.map(x=>-x);
  return [half,neg].every(K=>{const Y=clip(S,V,K,3);return !Y.length||go([...S,K],Y,depth+1);});
 }
 const pass=go(S,V,0);maxDepth=Math.max(maxDepth,deepest);bernLeaves+=bern;convexLeaves+=local;
 audit[pass?"extraPass":"extraFail"]=(audit[pass?"extraPass":"extraFail"]||0)+1;
}

if(fail.length||stats["1:6"]!==136||stats["-1:6"]!==355||Object.keys(stats).length!==2||audit.direct!==427||audit.extraPass!==64||maxDepth!==11)throw Error("incomplete endpoint certificate "+JSON.stringify({stats,audit,maxDepth,fail}));
const W=[[6n,4n,2n],[4n,-4n,4n],[1n,-6n,-4n]];
// W is stored by columns and scaled by 10. Adj rows provide coefficient bound.
const determinant=dotB(W[0],crossB(W[1],W[2]));if(determinant!==280n)throw Error("wrong witness determinant");
for(let i=0;i<3;i++)if(crossB(W[(i+1)%3],W[(i+2)%3]).reduce((s,x)=>s+absB(x),0n)*10n>=3n*determinant)throw Error("witness inverse bound");
let witnessChecks=0;
for(let i=-2n;i<=2n;i++)for(let j=-2n;j<=2n;j++)for(let k=-2n;k<=2n;k++)if(i||j||k){
 const [x,y,z]=W[0].map((v,l)=>v*i+W[1][l]*j+W[2][l]*k);
 const g=absB(y)+(2n*absB(x)>absB(y)?2n*absB(x):absB(y))+2n*absB(z);
 if(g<20n)throw Error("witness intrusion");witnessChecks++;
}
console.log({contact,stats,audit,maxDepth,bernLeaves,convexLeaves,polarTests,witnessChecks});

