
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

function normB(a){while(a.length&&!a.at(-1))a.pop();return a;}
function BA(a,b,s=1n){return normB(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+s*(b[i]||0n)));}
function BM(a,b){if(!a.length||!b.length)return [];let q=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)q[i+j]+=a[i]*b[j];return q;}
const bp=a=>a.map(BigInt), bs=a=>BM(a,a);
function divB(a,b){
 const o=Array(Math.max(a.length-b.length+1,0)).fill(0n);
 while(a.length>=b.length){let n=a.length-b.length;must(a.at(-1)%b.at(-1)===0n);let c=a.at(-1)/b.at(-1);o[n]=c;
   a=normB(a.map((x,j)=>x-(j>=n?c*b[j-n]:0n)));
 }must(!a.length);return normB(o);
}
function sqfree(a){if(a.length<=1)return a;let d=a.slice(1).map((z,i)=>z*BigInt(i+1));
 let g=gcdP(a,d);return g.length>1?primitive(divB(a,g)):a;
}
function powp(a,n){let r=[1n];while(n){if(n&1)r=BM(r,a);n>>=1;if(n)a=bs(a);}return r;}
function interval(p,l,ld,r,rd){
 // t=(l+ru)/(ld+rdu), giving a positive factor (ld+rdu)^degree.
 const num=[l,r],den=[ld,rd];let z=[];
 for(let i=p.length-1;i>=0;i--)z=BA(BM(z,num),BM([p[i]],powp(den,p.length-1-i)));
 return z;
}
function tr(p,ord){return ord===1?interval(p,1n,1n,14n,1n):interval(p,1n,43n,1n,1n);}
function canPos(p,ord){return tr(p,ord).some(a=>a>0n);}
function hasRoot(p,ord){let z=tr(p,ord);return !z[0]||z.some(a=>a>0n)&&z.some(a=>a<0n);}
function getBasis(A,Cidx){
 let B=[],M=[],k0=0;
 for(let part of [0,1])for(let q of A){
   let x=q.W[part],y=x.map(val);y[4]=0n;
   let T=insert(B,y);if(T.length>B.length){B=T;M.push(x);if(part===0)k0++;}
   if(B.length===4)break;
 }
 must(B.length===4);
 if(k0<2)return {k0};
 const d=bp(det(M.map(r=>r.slice(0,4))));must(d.length>0);
 const V=[];for(let j=0;j<4;j++)V.push(bp(det(M.map(r=>r.slice(0,4).map((v,i)=>i===j?r[4].map(n=>-n):v)))));
 return {k0,d,N:Cidx.map(i=>i<4?BM(d,bp(f0[i])):V[i-4])};
}
function geometryGuards(A,P,Cidx,B,ord,out){
 const {k0,d,N}=getBasis(A,Cidx);
 out.sums[k0]=(out.sums[k0]||0)+1;
 if(k0<2)return;
 for(let i=0;i<8;i++){let q=BM(d,i?BA(N[i],N[i-1],-1n):N[0]);if(!canPos(q,ord)){out.order++;return;}}
 let pts=[],pal=P.map(x=>constv(B,x)), colors=new Set(pal.map(c=>[c,0n].join()));
 for(let a of A){
  let R=N[a.ix[0]],X=BA(BA(R,N[a.ix[1]],-1n),d),H=BA(BM([4n],BM(d,R)),bs(X),-1n);
  if(!canPos(H,ord))continue;
  let x=md(ip*required(constv(B,a.x))),z=required(constv(B,a.z)),[y0,y1]=sqrt(md(z-x*x));
  for(let j of [1n,-1n]){
   let yy=[md(j*y0),md(j*y1)];pts.push({v:[x,...yy],r:R,x:X});
   if(a.w===4)pts.push({v:[md(t+2n-x),...yy],r:N[a.ix[3]],x:BA(BM(d,[4n,2n]),X,-1n)});
  }
 }
 if(pts.length<13){out.height++;return;}
 out.geom++;
 const E=pts.map((a,i)=>pts.slice(0,i).map(b=>colors.has(dist(a.v,b.v)))),Q=new Set;
 function dfs(s,L){
   if(L.length>=13)return true;
   for(let j=s;j+13-L.length<=pts.length;j++){
     let f=L.find(i=>!E[j][i]);if(f!==undefined){Q.add(j+','+f);continue;}
     if(dfs(j+1,[...L,j]))return true;
   }
   return false;
 }
 must(!dfs(0,[]));
 out.nonedge+=Q.size;
 const local=new Map;
 for(let q of Q){
  const [j,i]=q.split(',').map(Number);let a=pts[j],b=pts[i],A0=BA(a.r,b.r),B0=BM([4n],BM(a.r,b.r)),XY=BM(a.x,b.x);
  let D0=BA(BM(a.r,bs(b.x)),BM(b.r,bs(a.x)));
  for(let E of N){
   let U=BA(A0,E,-1n),F=BA(BA(BM(d,BA(bs(U),B0,-1n)),BM(U,XY),-1n),D0);
   if(F.length<=1)continue;
   let G=sqfree(primitive(F)),G0=gcdP(G,primitive(d));if(G0.length>1)G=primitive(divB(G,G0));
   if(G.length<=1||!hasRoot(G,ord))continue;
   out.K.set(G.join(),G.map(String));local.set(G.join(),G.map(String));
  }
 }
 if(local.size)console.log(JSON.stringify({kind:'fiber',ord,d:d.map(String),N:N.map(v=>v.map(String)),A:A.map(q=>({ix:q.ix,w:q.w})),K:[...local.values()]}));
}
function required(a){must(a!==null);return a;}

function scan(ord,fixed,out){
 IC=new Map;SQ=new Map;
 let a=0,b=0,old=[1n,t*t,(t+1n)**2n,(t+2n)**2n];if(ord<0)[old[0],old[1]]=[old[1],old[0]];
 const knownNeg=old.map(x=>c0(-x).join());
 const pal=Array.from({length:8},(_,i)=>{let z=c0(0);if(fixed.includes(i))z[4]=old[b++];else z[a++]=1n;return z});
 const variable=Array.from({length:4},(_,i)=>{let w=c0(0);w[i]=mp;return w.join()});
 const zero=c0(0).join();
 let al=[],cache=new Map;const ids=ord===1?[0,1,2,3]:[1,0,2,3];let aa=0,bb=4;
 const Cidx=Array.from({length:8},(_,i)=>fixed.includes(i)?ids[aa++]:bb++);
 function test(B){
   const seen=new Set(knownNeg);let j=0;
   for(let i=0;i<4;i++){
    let k;
    if(j===B.length||B[j][0]!==i)k=variable[i];
    else{let v=[...B[j++][1]];v[i]=0n;k=v.join();}
    if(k===zero||seen.has(k))return false;seen.add(k);
   }
   return true;
 }
 function ok(B){const k=key(B);let r=cache.get(k);if(r===undefined){r=test(B);cache.set(k,r);}return r;}
 const M=2n+2n*t,U=t+2n;
 for(let a of o)for(let s of S[Math.max(...a)+1]){
  let ix=a.map(i=>s[i]),[u,v,w,z]=ix.map(i=>pal[i]);let r=cm(cm(u,1n,z,1n),1n,cm(v,1n,w,1n),-1n);
  r[4]=md(r[4]-M);
  let s1=cm(cm(u,1n,z,-1n),t,cm(v,1n,w,-1n),-U);
  let B=insert([],r);if(!B)continue;B=insert(B,s1);if(!B||!ok(B))continue;
  let x=cm(u,1n,v,-1n);x[4]=md(x[4]+1n);
  al.push({B,x,z:u,w:ix[0]===ix[3]?2:4,ix,W:raw(ix.map(j=>Cidx[j]))});
 }
 let n=0,H={},winners=[],seen=new Set;
 function walk(B,Q,K=key(B)){
   if(seen.has(K))return;seen.add(K);n++;
   if(B.length===4){
     let C=pal.map(a=>constv(B,a)),A=[];
     for(let a of Q){let [u,v,w,z]=a.ix.map(i=>C[i]);
       if(md(u+z-v-w-M)===0n&&md(t*(u-z)-U*(v-w))===0n)A.push(a);
     }
     if(A.reduce((x,y)=>x+y.w,0)>=13){H[4]=(H[4]||0)+1;geometryGuards(A,pal,Cidx,B,ord,out);}
     return;
   }
   let N=[],A=[],T=new Map;
   for(let q of Q){let cur=B;for(let [_,r] of q.B){cur=insert(cur,r);if(!cur)break;}
     if(!cur||!ok(cur))continue;
     N.push(q);if(cur.length===B.length)A.push(q);else T.set(key(cur),cur);
   }
   if(A.reduce((x,y)=>x+y.w,0)>=13){H[B.length]=(H[B.length]||0)+1;if(geom(B,pal,A))winners.push([B.length,K,A.length]);}
   if(N.reduce((x,y)=>x+y.w,0)>=13)for(let [k,r] of T)walk(r,N,k);
 }
 walk([],al);
 return {ord,fixed,n,pat:al.length,H,winners};
}

for(let ord of [1,-1]){
 const out={ord,sums:{},order:0,height:0,geom:0,nonedge:0,K:new Map};
 for(let w of picks(4))scan(ord,w,out);
 const E=ord===1?[20,3762,2016,5504,19,275,2687,414]:[25,2766,1747,4331,17,190,2079,235];
 const V=[out.sums[2],out.sums[3],out.sums[4],out.order,out.height,out.geom,out.nonedge,out.K.size];
 must(V.slice(0,7).every((x,i)=>x===E[i]));
 console.log(JSON.stringify({kind:'summary',...out,K:out.K.size}));
}
