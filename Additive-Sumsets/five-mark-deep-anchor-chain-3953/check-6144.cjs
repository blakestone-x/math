"use strict";
const p=1,q=3072,SCALE=4*q,RHS=16*q*q,DT=6n*BigInt(SCALE)**3n;
if(96*SCALE**3>=2**53)throw Error("geometry not guaranteed exact");
const signs=[-1,1],G=[],V=[];
for(const a of signs)for(const b of signs)for(const c of signs)G.push(()=>[4*q*a,2*q*b,4*q*c]);
for(const a of signs)for(const b of signs)G.push(()=>[4*q*a,(2*q+p)*b,0]);
for(const b of signs)for(const c of signs)G.push(()=>[0,(4*q-p)*b,4*q*c]);
for(const b of signs)G.push(()=>[0,4*q*b,0]);
for(const a of signs){V.push(()=>[4*q*a,0,0],()=>[0,0,4*q*a]);}
for(const a of signs)for(const b of signs)for(const c of signs)V.push(()=>[a*(2*q-p),4*q*b,c*p]);
const mF=G.length;
const dot=(a,b)=>a[0]*b[0]+a[1]*b[1]+a[2]*b[2];

const mask=G.map(g=>V.map((v,i)=>[dot(g(0),v(0)),dot(g(1),v(1)),i]).filter(([a,b])=>a===RHS).map(x=>x[2]));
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
 
 const refl=[];
 for(const a of signs)for(const b of signs)for(const c of signs)for(const swap of [false]){
   const ev=([x,y,z])=>swap?[a*z,b*y,c*x]:[a*x,b*y,c*z];
   refl.push(F.map(g=>F.findIndex(h=>key(ev(h))===key(g))));
 }
 if(refl.some(a=>a.some(i=>i<0)))throw Error("bad symmetry");
 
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

const absB=x=>x<0n?-x:x;
function gcdB(a,b){a=absB(a);b=absB(b);while(b){const c=a%b;a=b;b=c}return a}
const adjF=F.map(g=>F.map((h,j)=>j).filter(j=>{const A=new Set(V.map(v=>v(0)).filter(p=>dot(g,p)===RHS&&dot(F[j],p)===RHS).map(key));return A.size>=2 && key(g)!==key(F[j])}));
if(adjF.slice(0,16).some(v=>v.length!==3)||adjF.slice(16).some(v=>v.length!==4))throw Error("facet adjacency");

const ai=(_n,k)=>Array(k).fill(0).map((_,i)=> i);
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
const hEval=(r,v)=>dotB(r.slice(0,-1),v.slice(0,-1))-r.at(-1)*v.at(-1);
function rankAtLeast(M,d,target){
 if(M.length<target)return false;
 let A=M.map(r=>r.slice(0,d)), r=0;
 for(let c=0;c<d&&r<target;c++){
  let j=r;while(j<A.length&&!A[j][c])j++;if(j===A.length)continue;
  [A[r],A[j]]=[A[j],A[r]];
  for(let k=r+1;k<A.length;k++)if(A[k][c])A[k]=ratnorm(A[k].map((x,i)=>A[r][c]*x-A[k][c]*A[r][i]));
  r++;
 }
 return r>=target;
}
function clip(S,V,H,d){
 const W=new Map(),inside=[],outside=[];
 for(const v of V){const h=hEval(H,v);if(h<=0n)W.set(key(v),v);if(h<0n)inside.push({v,h});else if(h>0n)outside.push({v,h});}
 if(!W.size||!inside.length||!outside.length)return [...W.values()];
 for(const o of [...inside,...outside])o.a=S.map(r=>hEval(r,o.v)===0n);
 for(const P of inside)for(const Q of outside){
  const M=S.filter((_,i)=>P.a[i]&&Q.a[i]);
  if(!rankAtLeast(M,d,d-1))continue;
  const x=ratnorm(P.v.map((v,i)=>Q.h*v-P.h*Q.v[i]));W.set(key(x),x);
 }
 return [...W.values()];
}
function chart(f,sgn){
 const U=sgn===1?[[1,0,0],[0,1,0],[0,0,1],[1,1,0],[0,1,1],[1,0,1]]:[[1,0,0],[0,1,0],[0,0,1],[1,-1,0],[0,1,-1],[-1,0,1]];
 const lin=(a,m)=>F[a].flatMap(x=>m.map(y=>BigInt(x*y))).concat(BigInt(RHS));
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
function verticesByCube(S,d){
 const bound=BigInt(SCALE), constraints=[];
 for(let i=0;i<d;i++)for(const s of [-1n,1n]){
  const a=Array(d).fill(0n);a[i]=s;constraints.push([...a,bound]);
 }
 let V=Array.from({length:2**d},(_,k)=>[...Array.from({length:d},(_,i)=>(k&(1<<i))?bound:-bound),1n]);
 for(const h of S){V=clip(constraints,V,h,d);if(!V.length)return V;constraints.push(h);}
 return V;
}

const P=[0,0,1],sp=deep(...P,1)[4],sm=deep(...P,-1)[4];
const plus=orbits(sp,sp,1),minus=orbits(sm,sp,-1);
if(plus.slice(0,3).join()!=="17422,829536,12"||minus.slice(0,3).join()!=="2316,416832,48")throw Error("orbit count");
let cells=[],stats={},contact={};
for(const [orb,sgn]of [[plus,1],[minus,-1]])for(const f of orb[3]){
 const T=chart(f,sgn);if(!T)continue;
 const {S:S0,X,d,lift}=T,V=verticesByCube(S0,d);const tag=[sgn,9-d,V.length?'feasible':'empty'].join(':');contact[tag]=(contact[tag]||0)+1;if(!V.length)continue;
 function go(S,V,i){
  if(i===X.length){const W=V.map(lift),name=[sgn,9-d].join(":");stats[name]=(stats[name]||0)+1;cells.push({sgn,f,W,V,S,T});return;}
  const seen=new Set();for(const H of X[i]){const Y=clip(S,V,H,d);if(!Y.length)continue;const k=Y.map(key).sort().join(";");if(seen.has(k))continue;seen.add(k);go([...S,H],Y,i+1);}
 }
 go(S0,V,0);
}

function matrixCols(v){return ai(0,3).map(j=>[v[j],v[j+3],v[j+6]]);}
const mixed=(A,B,C)=>{const a=matrixCols(A), b=matrixCols(B), c=matrixCols(C);return dotB(a[0],crossB(b[1],c[2]))+dotB(a[0],crossB(c[1],b[2]))+dotB(b[0],crossB(a[1],c[2]))+dotB(b[0],crossB(c[1],a[2]))+dotB(c[0],crossB(a[1],b[2]))+dotB(c[0],crossB(b[1],a[2]));};



let minN=100n,minD=1n,minDiagN=100n,minDiagD=1n,minimumCount=0,diagonalEqual=0,polar=0;
for(const {W} of cells){
 const sign=mixed(W[0],W[0],W[0])>0n?1n:-1n;
 if(W.some(w=>sign*mixed(w,w,w)<=0n))throw Error("mixed signs");
 for(let i=0;i<W.length;i++)for(let j=0;j<=i;j++)for(let k=0;k<=j;k++){
  const n=sign*mixed(W[i],W[j],W[k]),d=DT*W[i][9]*W[j][9]*W[k][9];
  if(n<=0n)throw Error("nonpositive raw coefficient");
  if(n*minD<d*minN){minN=n;minD=d;minimumCount=0;diagonalEqual=0;}
  if(n*minD===d*minN){minimumCount++;diagonalEqual+=Number(i===k);}
  if(i===k&&n*minDiagD<d*minDiagN){minDiagN=n;minDiagD=d;}
  polar++;
 }
}
const g=gcdB(minN,minD),g2=gcdB(minDiagN,minDiagD);
if(stats["1:6"]!==491||stats["-1:6"]!==2175||Object.keys(stats).length!==2||polar!==161757||minN*6452381185811029407227905n!==1702794604360717232498688n*minD)throw Error("anchor census");
console.log({stats,contact,polar,minimum:[String(minN/g),String(minD/g)],minimumDiagonal:[String(minDiagN/g2),String(minDiagD/g2)],minimumCount,diagonalEqual});
const direct=(W,sign,bnd)=> {
 for(let i=0;i<W.length;i++)for(let j=0;j<=i;j++)for(let k=0;k<=j;k++)if(10000000n*sign*mixed(W[i],W[j],W[k])<bnd*DT*W[i][9]*W[j][9]*W[k][9])return false;
 return true;
};
const asDiag=(W,sign,bnd)=>W.every(w=>10000000n*sign*mixed(w,w,w)>=bnd*DT*w[9]**3n);
function split(S,V,T,sign,bnd,depth,summary){
  const W=V.map(T.lift);
  summary.visits++;
  if(!asDiag(W,sign,bnd)||T.d!==3)return false;
  if(direct(W,sign,bnd)){summary.leaves++;summary.depth=Math.max(summary.depth,depth);return true;}
  if(depth>=36)return false;
  const ranges=ai(0,3).map(j=>{let a=V[0],b=a;for(const v of V){if(v[j]*a[3]<a[j]*v[3])a=v;if(v[j]*b[3]>b[j]*v[3])b=v;}
    return {j,a,b,width:b[j]*a[3]-a[j]*b[3],wden:a[3]*b[3]};});
  const {a,b,j,width}=ranges.sort((x,y)=>{const v=y.width*x.wden-x.width*y.wden;return v>0n?1:v<0n?-1:0})[0];if(!width)throw Error("inconsistent point");
  const half=ratnorm([...ai(0,3).map(k=>k===j?2n*a[3]*b[3]:0n),b[j]*a[3]+a[j]*b[3]]);
  return [half,half.map(x=>-x)].every(K=>{const Y=clip(S,V,K,3);return !Y.length||split([...S,K],Y,T,sign,bnd,depth+1,summary);});
}



const bnd=2800143n,summary={visits:0,leaves:0,depth:0};
const ok=cells.every(({S,V,T,W})=>{const sign=mixed(W[0],W[0],W[0])>0n?1n:-1n;return split(S,V,T,sign,bnd,0,summary);});
if(!ok||summary.visits!==15790||summary.leaves!==9228||summary.depth!==31)throw Error("anchor cover");
const sD=2n*BigInt(q),rN=2800143n,rD=2800000n;
if((2n*5734400000n-347653n)*sD*rD!==5734400000n*(2n*sD-1n)*rN)throw Error("left transfer");
if((1146880000n+245249n)*sD*rD!==1146880000n*(sD+1n)*rN)throw Error("right transfer");
console.log({s:"1/6144",bnd:"2800143/10000000",summary,shapeInterval:["347653/5734400000","245249/1146880000"]});
