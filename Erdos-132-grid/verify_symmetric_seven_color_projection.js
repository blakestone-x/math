
"use strict";
const p=1645504557321206042154999467688006468496312699416724257321779023n,t=1n<<26n;
const Q=(1n<<127n)-1n,K=9671406556917033397649586n;
function must(x){if(!x)throw Error("modular certificate mismatch")}
function gcd(a,b){a=a<0n?-a:a;while(b)[a,b]=[b,a%b];return a}
function pow(a,n,m=p){let z=1n;while(n){if(n&1n)z=z*a%m;a=a*a%m;n>>=1n;}return z;}
let L=4n;for(let j=0;j<125;j++)L=(L*L-2n)%Q;must(L===0n);
must(p===Q*K+1n&&Q*Q>p&&p%4n===3n&&pow(2n,p-1n)===1n&&gcd(pow(2n,K)-1n,p)===1n);
const C=120n*8n**4n*72n;must(t>C&&C*t**7n<p);
const mp=p-1n, ip=(p+1n)/2n;
function md(a){let k=a%p;return k<0n?k+p:k;}
function cm(a,b,c,d){const r=Array(5);for(let i=0;i<5;i++)r[i]=md(a[i]*b+c[i]*d);return r;}
function ax(a,b,z){const r=Array(5);for(let i=0;i<5;i++)r[i]=md(a[i]-b[i]*z);return r;}
function inv(a){let y=IC.get(a);if(y!==undefined)return y;let q=p,u=1n,v=0n,b=a;
 while(b){let k=q/b;[q,b]=[b,q-k*b];[v,u]=[u,v-k*u];}
 must(q===1n);y=md(v);IC.set(a,y);return y;
}
let IC=new Map;
const key=B=>B.map(([j,r])=>r.join()).join(";");
function insert(B,w){
 for(let [i,r] of B)if(w[i])w=ax(w,r,w[i]);let j=w.findIndex(x=>x!==0n);
 if(j<0)return B;if(j===4)return null;
 if(w[j]!==1n){let z=inv(w[j]);w=w.map(x=>md(x*z));}
 return [...B.map(([i,r])=>[i,r[j]?ax(r,w,r[j]):r]),[j,w]].sort((a,b)=>a[0]-b[0]);
}
function constv(B,w){for(let [i,r] of B)if(w[i])w=ax(w,r,w[i]);return w.slice(0,4).some(x=>x!==0n)?null:w[4];}
const c0=x=>[0n,0n,0n,0n,md(BigInt(x))];
const o=[[1,0,0,1],[2,1,0,1],[2,1,0,0],[3,1,0,2],[3,2,0,1],[3,2,1,0]];
function picks(k){let L=[];function f(a,j){if(a.length===k){L.push(a);return;}for(let x=j;x<8;x++)f([...a,x],x+1);}f([],0);return L;}
const S={2:picks(2),3:picks(3),4:picks(4)};
let SQ=new Map;
function sqrt(a){let e=SQ.get(a);if(e!==undefined)return e;let d=pow(a,(p+1n)/4n);e=md(d*d)===a?[d,0n]:[0n,d];SQ.set(a,e);return e;}
function dist(a,b){const x=a[0]-b[0],u=a[1]-b[1],v=a[2]-b[2];return [md(x*x+u*u-v*v),md(2n*u*v)].join();}
function geom(B,P,active){
 let palette=P.map(a=>constv(B,a)),colors=new Set(palette.filter(c=>c!==null).map(c=>[c,0n].join())),free=8-colors.size,pts=[],mv=0;
 for(let a of active){let x=constv(B,a.x),z=constv(B,a.z);if(x===null||z===null){mv+=a.w;continue;}
 x=md(ip*x);let [y0,y1]=sqrt(md(z-x*x));
 for(let j of [1n,-1n]){let y=[md(j*y0),md(j*y1)];pts.push([x,...y]);if(a.w===4)pts.push([md(2n+t-x),...y]);}
 }
 let N=13-mv;if(pts.length<N)return false;
 let E=pts.map((a,i)=>pts.slice(0,i).map(b=>dist(a,b)));
 function go(j,sel,M){if(sel.length>=N)return true;
   for(let i=j;i+N-sel.length<=pts.length;i++){let Z=new Set(M);for(let x of sel)if(!colors.has(E[i][x]))Z.add(E[i][x]);if(Z.size<=free&&go(i+1,[...sel,i],Z))return true;}
   return false;
 }
 return go(0,[],new Set);
}

const rranks=[[1,0,0,1],[2,1,0,1],[2,1,0,0],[3,1,0,2],[3,2,0,1],[3,2,1,0]];

const f0=[[1],[0,0,1],[1,2,1],[4,4,1]],f1=[1],f2=[2],ft=[0,1],fu=[2,1],delta=[-2,-2],Z=[];
function clean(a){while(a.length&&!a.at(-1))a.pop();return a;}
function poly(a,b,s=1){const out=Array(Math.max(a.length,b.length));for(let i=0;i<out.length;i++)out[i]=(a[i]||0)+s*(b[i]||0);return clean(out);}
function pm(a,b){if(!a.length||!b.length)return Z;const r=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)r[i+j]+=a[i]*b[j];return r;}
function comb(a,b,c,d){return a.map((p,i)=>poly(pm(p,b),pm(c[i],d)));}
function raw(w){
 const e=w.map(i=>{let a=[Z,Z,Z,Z,Z];a[i>=4?i-4:4]=i>=4?f1:f0[i];return a;});
 const a=comb(comb(e[0],f1,e[3],f1),f1,comb(e[1],f1,e[2],f1),[-1]);a[4]=poly(a[4],delta);
 const b=comb(comb(e[0],f1,e[3],[-1]),ft,comb(e[1],f1,e[2],[-1]),[-2,-1]);
 return [a,b];
}
function val(P){let n=0n;for(let j=P.length-1;j>=0;j--)n=n*t+BigInt(P[j]);return md(n);}
function det(M){
 if(!M.length)return f1;if(M.length===1)return M[0][0];let out=Z;
 for(let j=0;j<M.length;j++)if(M[0][j].length){
  let N=M.slice(1).map(r=>r.filter((_,i)=>i!==j));out=poly(out,pm(M[0][j],det(N)),j%2?-1:1);
 }
 return out;
}
function project(A){
 let B=[],keep=[];
 for(let i=0;i<A.length;i++){
  const v=A[i].map(val);v[4]=0n;let T=insert(B,v);
  if(T.length>B.length){B=T;keep.push(i);}
 }
 const cols=B.map(e=>e[0]),M=keep.map(i=>A[i]);
 return A.map((a,i)=>keep.includes(i)?Z:det([...M,a].map(w=>[...cols.map(j=>w[j]),w[4]])));
}
function cleanB(a){while(a.length&&!a.at(-1))a.pop();return a;}
function primitive(a){if(!a.length)return a;let g1=a.reduce((x,y)=>gcd(x,y<0n?-y:y),0n);if(a.at(-1)<0n)g1=-g1;return a.map(d=>d/g1);}
function modP(a,b){while(a.length>=b.length){
 const z=b.at(-1),w=a.at(-1),k=a.length-b.length;
 a=cleanB(a.map((x,i)=>x*z-(i>=k?b[i-k]*w:0n)));
 a=primitive(a);
 }return a;}
function gcdP(a,b){
 a=primitive(a);b=primitive(b);
 while(b.length){if(b.length===1)return [1n];[a,b]=[b,modP(a,b)];}return a;
}
function pu(P){
 let a=Z;for(let p of P){if(!p.length)continue;a=gcdP(a,p.map(BigInt));if(a.length===1)return null;}
 return a.length>1?a.map(Number):null;
}
function pick7(k){let A=[];function f(a,n){if(a.length===k){A.push(a);return;}for(let j=n;j<7;j++)f([...a,j],j+1);}f([],0);return A;}
const R7={2:pick7(2),3:pick7(3),4:pick7(4)};
function prepare7(ord,fixed){
 const old=[1n,t*t,(t+1n)**2n,(t+2n)**2n];if(ord<0)[old[0],old[1]]=[old[1],old[0]];
 let a=0,b=0;const P=Array.from({length:7},(_,i)=>{let z=c0(0);if(fixed.includes(i))z[4]=old[b++];else z[a++]=1n;return z});
 const oldIds=ord===1?[0,1,2,3]:[1,0,2,3];let i0=0,i1=4;
 const Cidx=Array.from({length:7},(_,i)=>fixed.includes(i)?oldIds[i0++]:i1++);
 const M=2n+2n*t,U=t+2n,R=[];
 for(let a of o)for(let s of R7[Math.max(...a)+1]){
  let ix=a.map(i=>s[i]),w=ix[0]===ix[3]?2:4,nu=s.filter(i=>!fixed.includes(i)).length;
  if(nu<(w===2?1:2))continue;
  let [u,v,y,z]=ix.map(i=>P[i]);let r=cm(cm(u,1n,z,1n),1n,cm(v,1n,y,1n),-1n);r[4]=md(r[4]-M);
  let ss=cm(cm(u,1n,z,-1n),t,cm(v,1n,y,-1n),-U);
  let B=insert([],r);must(B);B=insert(B,ss);must(B&&B.length===(w===2?1:2));
  let x=cm(u,1n,v,-1n);x[4]=md(x[4]+1n);
  R.push({B,ix,w,x,z:u,W:raw(ix.map(i=>Cidx[i]))});
 }
 return {P,R,Cidx};
}

function divB(a,b){
 const o=Array(Math.max(a.length-b.length+1,0)).fill(0n);
 while(a.length>=b.length){let n=a.length-b.length;must(a.at(-1)%b.at(-1)===0n);let c=a.at(-1)/b.at(-1);o[n]=c;
   a=cleanB(a.map((x,j)=>x-(j>=n?c*b[j-n]:0n)));
 }must(!a.length);return cleanB(o);
}
function clear(x){
 let a=x;for(let i of [0n,1n,-1n,-2n]){
  while(a.length>1&&a.reduceRight((n,c)=>n*i+c,0n)===0n)a=divB(a,[-i,1n]);
 }
 return primitive(a);
}
function sqfree(a){if(a.length<=1)return a;let d=a.slice(1).map((z,i)=>z*BigInt(i+1));
 let g=gcdP(a,d);return g.length>1?primitive(divB(a,g)):a;
}
function paletteNum(A,Cidx){
 let B=[],M=[];
 for(let x of A){let R=x.map(val);R[4]=0n;let T=insert(B,R);if(T.length>B.length){B=T;M.push(x);}}
 must(B.length===3);let N=M.map(x=>x.slice(0,3)),d=det(N);must(d.length>0);
 let V=[];for(let i=0;i<3;i++)V.push(det(M.map(x=>x.slice(0,3).map((v,j)=>i===j?x[4].map(c=>-c):v))));
 return {d,N:Cidx.map(i=>i<4?pm(d,f0[i]):V[i-4])};
}
function residual(q,N,d){
 const [a,b,c,e]=q.ix.map(i=>N[i]);
 const F=poly(poly(poly(a,e),poly(b,c),-1),pm(d,[2,2]),-1);
 const G=poly(pm(poly(a,e,-1),ft),pm(poly(b,c,-1),fu),-1);
 return [F,G];
}
function addFactor(L,p,n,c){
 let newL=[];
 for(let C of L){
   if(p.length<=1||C.p.length<=1){newL.push(C);continue;}
   let d=gcdP(C.p,p);
   if(d.length<=1){newL.push(C);continue;}
   let r=primitive(divB(C.p,d));if(r.length>1)newL.push({...C,p:r});
   newL.push({p:d,n:C.n+n,c:C.c+c});p=primitive(divB(p,d));
 }
 if(p.length>1)newL.push({p,n,c});return newL;
}
function possible(n,c){return 4*n+Math.min(4,2*c)>=13;}
function analyze7(ord,fixed){
 const {P,R,Cidx}=prepare7(ord,fixed);
 const bases=new Map;
 for(let i=0;i<R.length;i++)for(let j=0;j<i;j++){
  let B=R[i].B;for(let [_,w] of R[j].B){B=insert(B,w);if(!B)break;}
  if(!B||B.length!==3)continue;const pal=P.map(x=>constv(B,x));
  if(pal.includes(0n)||new Set(pal).size!==7)continue;
  bases.set(pal.join(),[i,j]);
 }
 const L=new Map;let generic=0,hit=0,maxdeg=0;
 for(let [i,j] of bases.values()){
   const {d,N}=paletteNum([...R[i].W,...R[j].W],Cidx);let parts=[],Gn=0,Gc=0;
   for(let q of R){
      let [F,G]=residual(q,N,d),n=q.w===4?1:0,c=q.w===2?1:0;
      if(!F.length&&!G.length){Gn+=n;Gc+=c;continue;}
      let A=clear(F.map(BigInt)),B=clear(G.map(BigInt));if(A.length===1||B.length===1)continue;
      let H=sqfree(gcdP(A,B));if(H.length>1)parts=addFactor(parts,H,n,c);
   }
   if(possible(Gn,Gc))generic++;
   for(let O of parts)if(possible(Gn+O.n,Gc+O.c)){hit++;maxdeg=Math.max(maxdeg,O.p.length-1);L.set(O.p.join(),O.p.map(x=>String(x)));}
 }
 return {patterns:R.length,bases:bases.size,generic,hit,maxdeg,polys:[...L.values()]};
}
function project7(ord){
 const count={ord,patterns:0,bases:0,generic:0,hit:0,maxdeg:0},F=new Map;
 for(let f of pick7(4)){let x=analyze7(ord,f);for(let k of ["patterns","bases","generic","hit"])count[k]+=x[k];
  count.maxdeg=Math.max(count.maxdeg,x.maxdeg);for(let a of x.polys)F.set(a.join(),a);}
 return {...count,polys:[...F.values()]};
}

const R=[project7(1),project7(-1)];
must(R.every(x=>x.patterns===3745&&x.generic===0&&x.maxdeg===3&&x.polys.length===54));
must(R[0].bases===17728&&R[0].hit===20512&&R[1].bases===17938&&R[1].hit===20856);
console.log(JSON.stringify(R));
