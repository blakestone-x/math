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
 if([...N.values()].some(n=>n.reduce((s,x)=>s+Math.abs(x),0)>10000))throw Error("projection normal too large");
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

const D0=300000n; if(D0<=60000n||D0<12n)throw Error("projection/local parameter condition"); // test 0<= t <= 1/D0
function erref(rows){const M=rows.map(v=>v.slice()),piv=[];let r=0;
 for(let c=0;c<9;c++){let i=r;while(i<M.length&&M[i][c]===0n)i++;if(i===M.length)continue;
 [M[i],M[r]]=[M[r],M[i]];
 if(M[r][c]<0n){for(let j=0;j<10;j++)M[r][j]=-M[r][j];}
 for(let j=0;j<M.length;j++)if(j!==r&&M[j][c]){const p=M[r][c], v=M[j][c], er=p*M[j][10]+absB(v)*M[r][10];
 M[j]=ratnorm([...M[j].slice(0,10).map((x,k)=>p*x-v*M[r][k]),er]);}
 piv.push(c);r++;if(r===M.length)break;
 }
 const ok=M.slice(r).every(v=>absB(v[9])*D0<=v[10]);
 return {M,piv,free:ai(0,9).filter(k=>!piv.includes(k)),ok};
}
function chart(f,sgn){
 const U=sgn===1?[[1,0,0],[0,1,0],[0,0,1],[1,1,0],[0,1,1],[1,0,1]]:[[1,0,0],[0,1,0],[0,0,1],[1,-1,0],[0,1,-1],[-1,0,1]];
 const lin=(a,m)=>F[a].flatMap(x=>m.map(y=>BigInt(x*y))).concat(16n);
 // In the original 4-scaled contact matrices |Y|<=4, and from 4N_s linear forms the difference is at most 4t.
 const {M,piv,free,ok}=erref(f.map((a,i)=>lin(a,U[i]).concat(4n)));if(!ok)return;
 const d=free.length;
 const Q=new Map();
 const red=(v)=>{
 for(let j=0;j<piv.length;j++){const k=piv[j],c=v[k],p=M[j][k];if(c){
 const er=p*v[10]+absB(c)*M[j][10]; v=ratnorm([...v.slice(0,10).map((x,l)=>p*x-c*M[j][l]),er]);}}
 return ratnorm(free.map(i=>v[i]*D0).concat(v[9]*D0+v[10]));
 };
 for(let i=0;i<6;i++)for(const a of adjF[f[i]]){const v=red(lin(a,U[i]).concat(4n));if(posAll(v.slice(0,d))){if(v[d]<0n)return;continue;}Q.set(key(v),v);}
 for(let i=0;i<d;i++)for(const sg of [1n,-1n]){const v=Array(d).fill(0n);v[i]=sg;v.push(5n);Q.set(key(v),v);}
 const X=(sgn===1?[[1,1,1]]:[[-1,1,1],[1,-1,1],[1,1,-1]]).map(m=>F.map((_,a)=>red(lin(a,m).map(x=>-x).concat(12n))));
 const lift=(x)=>{const den=x[d]*M.slice(0,piv.length).reduce((p,row,j)=>p*row[piv[j]],1n), B=Array(9);
  free.forEach((v,i)=>B[v]=x[i]*(den/x[d]));
  piv.forEach((v,i)=>{const row=M[i];let y=x[d]*row[9];for(let j=0;j<d;j++)y-=row[free[j]]*x[j];B[v]=y*(den/(x[d]*row[v]));});
  return ratnorm([...B,den]);};
 const ei=M.slice(0,piv.length).reduce((q,r,j)=>{const n=(r[10]+r[piv[j]]-1n)/r[piv[j]];return n>q?n:q;},0n);
 const errs=Array(9).fill(0n);piv.forEach((j,i)=>{const row=M[i];errs[j]=(row[10]+row[j]-1n)/row[j];});
 return {S:[...Q.values()],X,lift,d,free,M,piv,ei,errs};
}
const P=[0,0,1],sp=deep(...P,1)[4],sm=deep(...P,-1)[4];
let cells=[],stats={},contact={},emax=0n,rankNum={};
for(const [S,sgn]of [[sp,1],[sm,-1]])for(const f of orbits(S,sp,sgn)[3]){
 const T=chart(f,sgn);if(!T)continue;
 const {S:S0,X,d,lift,ei}=T,V=vertices(S0,d);const tag=[sgn,9-d,V.length?'feasible':'empty'].join(':');contact[tag]=(contact[tag]||0)+1;if(!V.length)continue;
 function go(S,V,i){
  if(i===X.length){const W=V.map(lift),name=[sgn,9-d].join(":");stats[name]=(stats[name]||0)+1;cells.push({sgn,f,W,V,S,T});if(ei>emax)emax=ei;return;}
  const seen=new Set();for(const H of X[i]){const Y=clip(S,V,H,d);if(!Y.length)continue;const k=Y.map(key).sort().join(";");if(seen.has(k))continue;seen.add(k);go([...S,H],Y,i+1);}
 }
 go(S0,V,0);
}
console.log({stats,contact,emax:String(emax)});

const anchors=["-10,-10,10,-4,4,-12,-8,8,4,5","-10,-10,10,-12,12,-4,-4,4,8,5","-20,-10,-10,0,-12,-4,0,-4,8,5","-20,-10,-10,0,-4,-12,0,-8,4,5","-20,-10,-10,0,-4,12,0,-8,-4,5","-20,-10,-10,0,-12,4,0,-4,-8,5","-8,-14,-12,-8,-4,8,-8,4,-4,5"].map(s=>s.split(",").map(BigInt));
const rhex=[[4,0,0],[-4,0,0],[2,4,0],[-2,4,0],[2,-4,0],[-2,-4,0]], rhset=new Set(rhex.map(key));
const Rset=[];
for(const u of rhex)for(const v of rhex)for(const c of signs){
 const R=[u.map(x=>2*x),v.map((x,i)=>2*x-u[i]),[0,0,8*c]];
 if(Math.abs(det(...R))!==512)continue;
 if(!rhex.every(P=>rhset.has(key(R[0].map((_,i)=>(P[0]*R[0][i]+P[1]*R[1][i])/8)))))continue;
 Rset.push(R.map(r=>r.map(BigInt)));}
if(Rset.length!==24)throw Error("wrong endpoint spatial group");
const cols=v=>ai(0,3).map(j=>[v[j],v[j+3],v[j+6]]);
const apply=(R,A)=>A.map(a=>a.reduce((V,x,j)=>V.map((y,k)=>y+x*R[j][k]),[0n,0n,0n]));
const refs=[[[6n,4n,2n],[4n,-4n,4n],[1n,-6n,-4n]],[[0n,8n,-2n],[5n,2n,-4n],[5n,-2n,4n]]];
const Dr=signs.flatMap(a=>signs.flatMap(b=>signs.map(c=>[a,b,c].map(BigInt))));
const norm=x=>x.reduce((s,v)=>s+absB(v),0n), max=(x,y)=>x>y?x:y;
function Matrix(R,M){return Array.from({length:9},(_,u)=>Array.from({length:9},(_,v)=>R[Math.floor(v/3)][Math.floor(u/3)]*M[u%3][v%3]));}
const mapBank=[];
const caps=anchors.map(a=>{
 let w=0n;const bank=[];
 for(const R of Rset){
  const U=apply(R,cols(a));const D=dotB(U[0],crossB(U[1],U[2]));const Adj=U.map((_,i)=>crossB(U[(i+1)%3],U[(i+2)%3]));
  let m=null;const mm=new Map();
  for(const B of refs)for(const s of Dr){
   const C=B.map(b=>Adj.map(r=>dotB(r,b.map((x,j)=>s[j]*x))*16n*a[9]));
   if(C.some(c=>c.some(x=>x%(5n*D))))continue;
   const M=C.map(c=>c.map(x=>x/(5n*D)));
   if(absB(dotB(M[0],crossB(M[1],M[2])))!==1n)throw Error("bad map");
   const cap=(R[0].map((_,i)=>norm(R.map(r=>r[i]))).reduce(max,0n)*M.map(norm).reduce(max,0n)*5n+15n)/16n;
   if(m===null||cap<m)m=cap;
   mm.set(key(M.flat()),Matrix(R,M));
  }
  if(m===null)throw Error("uncaptured continuing class");w=max(w,m);bank.push([...mm.values()]);
 }
 mapBank.push(bank);return w;
});
console.log({caps:caps.map(String)});
const mixed=(A,B,C)=>{const a=cols(A), b=cols(B), c=cols(C);return dotB(a[0],crossB(b[1],c[2]))+dotB(a[0],crossB(c[1],b[2]))+dotB(b[0],crossB(a[1],c[2]))+dotB(b[0],crossB(c[1],a[2]))+dotB(c[0],crossB(a[1],b[2]))+dotB(c[0],crossB(b[1],a[2]));};
const thresh=(W,sign,ei)=>{
 for(let i=0;i<W.length;i++)for(let j=0;j<=i;j++)for(let k=0;k<=j;k++){
  const n=sign*mixed(W[i],W[j],W[k]), d=6n*W[i][9]*W[j][9]*W[k][9];
  // 64*(7/25) plus the uniform determinant distortion under entrywise error ei/D0.
  if(25n*1000000n*D0*n<=((448n*1000000n*D0)+25n*ei)*d)return false;
 }
 return true;
};

const close=(W,ei,errs)=>anchors.some((a,i)=>{
 if(W.every(w=>w.slice(0,9).every((x,j)=>80n*caps[i]*(D0*absB(x*a[9]-a[j]*w[9])+ei*w[9]*a[9])<=11n*D0*w[9]*a[9])))return true;
 // Heuristic rejection only; all acceptance tests below are exact linear inequalities.
 if(W.some(w=>w.slice(0,9).some((x,j)=>5n*absB(x*a[9]-a[j]*w[9])>w[9]*a[9])))return false;
 const delta=W.map(w=>[w.slice(0,9).map((x,j)=>D0*(x*a[9]-a[j]*w[9])),w[9]*a[9]]);
 return mapBank[i].every(options=>options.some(M=>M.every(l=>{
  const e=dotB(l.map(absB),errs);
  return delta.every(([d,n])=>25n*(absB(dotB(l,d))+e*n)<=11n*D0*n); })));
});
let stat={visited:0,near:0,bern:0,maxdepth:0}, bad=[];
for(const {T,S,V,sgn,f} of cells){
 const {d,ei,lift}=T,W=V.map(lift);
 if(ei+1n>D0)throw Error('distortion hypothesis');
 function go(S,V,k){
  stat.visited++;stat.maxdepth=Math.max(stat.maxdepth,k);
  const W=V.map(lift);
  if(close(W,ei,T.errs)){stat.near++;return true;}
  const q=1000n;
  const U=Array(9).fill(0n);
  for(const w of W)for(let i=0;i<9;i++){const v=(q*absB(w[i])+w[9]-1n)/w[9]+(q*T.errs[i]+D0-1n)/D0; if(v>U[i])U[i]=v;}
  const err=T.errs.reduce((s,e,i)=>{const rs=[0,1,2].filter(j=>j!==Math.floor(i/3)),cs=[0,1,2].filter(j=>j!==i%3);return s+e*(U[3*rs[0]+cs[0]]*U[3*rs[1]+cs[1]]+U[3*rs[0]+cs[1]]*U[3*rs[1]+cs[0]]);},0n);
  if(thresh(W,1n,err)||thresh(W,-1n,err)){stat.bern++;return true;}
  if(k>=39){bad.push({f,sgn,d,k,V:V.map(v=>v.map(String))});return false;}
  const ranges=ai(0,d).map(j=>{let a=V[0],b=a;for(const v of V){if(v[j]*a[d]<a[j]*v[d])a=v;if(v[j]*b[d]>b[j]*v[d])b=v;}
    return {j,a,b,width:b[j]*a[d]-a[j]*b[d],wden:a[d]*b[d]};});
  const {a,b,j,width}=ranges.sort((x,y)=>{const v=y.width*x.wden-x.width*y.wden;return v>0n?1:v<0n?-1:0})[0];if(!width)throw Error("failed point");
  const half=ratnorm([...ai(0,d).map(k=>k===j?2n*a[d]*b[d]:0n),b[j]*a[d]+a[j]*b[d]]);
  return [half,half.map(x=>-x)].every(K=>{const Y=clip(S,V,K,d);return !Y.length||go([...S,K],Y,k+1);});
 }
 if(!go(S,V,0)){console.log({stat,bad});throw Error("unresolved box");}
}
if(stat.visited!==5465||stat.near!==359||stat.bern!==2782||stat.maxdepth!==24)throw Error("exact traversal count");console.log({stat});
