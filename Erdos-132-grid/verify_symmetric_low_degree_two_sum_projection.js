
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

const pp=1009;
function m(x){let k=x%pp;return k<0?k+pp:k;}
const invSmall=Array(pp).fill(0);for(let i=1;i<pp;i++)for(let j=1;j<pp;j++)if(i*j%pp===1){invSmall[i]=j;break;}
function ec(x,y,f){return x.map((v,i)=>m(v-f*y[i]));}
function smallCanon(q){let i=q.findIndex(x=>x!==0);must(i>=0);return q.map(x=>m(x*invSmall[q[i]]))}
function statWeight(n,c){return 4*n+Math.min(4,2*c);}
function preparePlane(ord,fixed){
 const ids=ord===1?[0,1,2,3]:[1,0,2,3];let ia=0,ib=4;
 const Cidx=Array.from({length:8},(_,i)=>fixed.includes(i)?ids[ia++]:ib++);
 const old=[1n,t*t,(t+1n)**2n,(t+2n)**2n], P=Cidx.map(i=>{let x=c0(0);if(i<4)x[4]=old[i];else x[i-4]=1n;return x;});
 const d1=Cidx.indexOf(1),d3=Cidx.indexOf(3),I=Cidx.flatMap((j,i)=>j>=4?[i]:[]);
 const K=new Map,Q=[];
 for(let j=0;j<o.length;j++){
  let r=o[j],w=j?4:2;
  for(let s of S[Math.max(...r)+1]){
   if(s.filter(i=>Cidx[i]>=4).length<(j?2:1))continue;
   const ix=r.map(i=>s[i]),W=raw(ix.map(i=>Cidx[i])),S0=W[0].map(val),S1=W[1].map(val);
   let k=Array(8).fill(0);for(let a=0;a<4;a++)k[ix[a]]+=a===0||a===3?2:-2;k[d1]++;k[d3]--;
   k=k.map(m);if(!I.some(i=>k[i]))continue;
   const z=k.join(),q={ix,w,j,W,S0,S1};
   if(!K.has(z))K.set(z,{v:k,L:[],types:new Set});K.get(z).L.push(q);K.get(z).types.add(j);Q.push(q);
  }
 }
 const M=new Map;
 for(let z of K.values()){let v=smallCanon(z.v),k=v.join();
   if(!M.has(k))M.set(k,{v,L:[]});M.get(k).L.push(z);
 }
 const L=[...M.values()];
 return {P,Q,I,L,Cidx};
}
function keeper(A,N,d){
 const [a,b,c,e]=A.ix.map(i=>N[i]);
 const F=BA(BA(BA(a,e),BA(b,c),-1n),BM(d,[2n,2n]),-1n);
 if(F.length)return null;
 return BA(BM(BA(a,e,-1n),[0n,1n]),BM(BA(b,c,-1n),[2n,1n]),-1n);
}
function numerator(M,Cidx){
 const d=bp(det(M.map(v=>v.slice(0,4))));must(d.length&&d.length<=3);
 let N=[];for(let i=0;i<4;i++)N.push(bp(det(M.map(v=>v.slice(0,4).map((w,j)=>i===j?v[4].map(n=>-n):w)))));
 return {d,N:Cidx.map(i=>i<4?BM(d,bp(f0[i])):N[i-4])};
}
function divB(a,b){
 const o=Array(Math.max(a.length-b.length+1,0)).fill(0n);
 while(a.length>=b.length){let n=a.length-b.length;must(a.at(-1)%b.at(-1)===0n);let c=a.at(-1)/b.at(-1);o[n]=c;
   a=cleanB(a.map((x,j)=>x-(j>=n?c*b[j-n]:0n)));
 }must(!a.length);return cleanB(o);
}
const rationalExceptions=[[2n,1n],[1n,1n],[4n,1n],[2n,3n],[6n,1n],[4n,3n],[2n,5n],[1n,2n],[3n,1n],[8n,1n],[1n,3n],[3n,2n],[8n,3n],[10n,1n],[6n,5n],[2n,7n],[4n,5n],[12n,1n],[10n,3n],[14n,1n],[5n,1n],[5n,3n],[5n,2n],[9n,4n],[1n,4n],[1n,5n],[3n,4n],[3n,5n],[0n,1n],[-1n,1n],[-2n,1n]];
function clear(x){
 let a=x;for(let [u,v] of rationalExceptions){
  function ev(){
   let z=a.at(-1),b=1n;for(let j=a.length-2;j>=0;j--){b*=v;z=z*u+a[j]*b;}return z;
  }
  while(a.length>1&&ev()===0n)a=divB(a,[-u,v]);
 }
 return primitive(a);
}
function sqfree(a){if(a.length<=1)return a;let d=a.slice(1).map((z,i)=>z*BigInt(i+1));
 let g=gcdP(a,d);return g.length>1?primitive(divB(a,g)):a;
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

function classify(ord,fixed,out){
 const {P,Q,I,L,Cidx}=preparePlane(ord,fixed),seen=new Set,M=2n+2n*t, U=t+2n;
 function test(B,rows){
   let C=P.map(x=>constv(B,x));if(C.includes(0n)||new Set(C).size!==8)return;
   const k=C.join();if(seen.has(k))return;seen.add(k);out.bases++;
   let candidates=Q.filter(q=>{const [a,b,c,d]=q.ix.map(i=>C[i]);return md(a+d-b-c-M)===0n;});
   let Zn=candidates.filter(z=>z.w===4).length,Zc=candidates.length-Zn;
   if(statWeight(Zn,Zc)<13){out.sum++;return;}
   const {N,d}=numerator(rows,Cidx);
   for(let i=0;i<8;i++){let a=BM(d,i?BA(N[i],N[i-1],-1n):N[0]);if(!canPos(a,ord)){out.order++;return;}}
   let S=[],gn=0,gc=0;
   for(let q of candidates){
     let G=keeper(q,N,d);must(G!==null&&G.length<=6);
     if(!G.length){if(q.w===4)gn++;else gc++;continue;}
     if(G.length<2)continue;
     let a=sqfree(clear(G));if(a.length<2)continue;
     S=addFactor(S,a,q.w===4?1:0,q.w===2?1:0).filter(z=>z.p.length>=2);
   }
   if(statWeight(gn,gc)>=13)out.generic++;
   for(let {p:a,n,c} of S)if(statWeight(gn+n,gc+c)>=13&&hasRoot(a,ord)){
     out.hit++;out.K.set(a.join(),a.map(String));
     console.log(JSON.stringify({kind:'fiber',ord,d:d.map(String),N:N.map(w=>w.map(String)),A:candidates.map(x=>({ix:x.ix,w:x.w})),K:[a.map(String)]}));
   }
 }
 for(let i=0;i<L.length;i++){
  const a=L[i],j0=a.v.findIndex(x=>x!==0),I0=I.find(j=>a.v[j]!==0),M=new Map;
  if(I0===undefined)continue;
  for(let j=0;j<L.length;j++)if(j!==i){
    let v=smallCanon(ec(L[j].v,a.v,L[j].v[j0])),k=v.join();
    if(!M.has(k))M.set(k,{v,J:[]});M.get(k).J.push(j);
  }
  for(let {v,J} of M.values()){
    if(J[0]<i||!I.some(k=>m(a.v[I0]*v[k]-a.v[k]*v[I0])))continue;
    let A=[...a.L,...J.flatMap(j=>L[j].L)],cn=0,no=0;
    for(let z of A)for(let j of z.types)if(j===0)cn++;else no++;
    if(statWeight(no,cn)<13)continue;
    out.planes++;
    const A0=a.L[0].L[0],A1=L[J[0]].L[0].L[0],B0=insert(insert([],A0.S0),A1.S0);must(B0&&B0.length===2);
    const d=A.flatMap(z=>z.L),R=[];
    for(let x of d){let F=insert(B0,x.S1);if(F&&F.length===3)R.push([x,F]);}
    for(let q=0;q<R.length;q++)for(let j=0;j<q;j++){
      let [x,B]=R[q],y=R[j][0];let C=insert(B,y.S1);if(C&&C.length===4)test(C,[A0.W[0],A1.W[0],x.W[1],y.W[1]]);
    }
  }
 }
}
function compute5(ord,one=null){
 const out={ord,planes:0,bases:0,sum:0,order:0,generic:0,hit:0,K:new Map};
 for(let f of picks(4)){
  if(one&&f.join()!==one)continue;
  classify(ord,f,out);
 }
 return {...out,K:[...out.K.values()]};
}



for(let ord of [1,-1]){
 let q=compute5(ord);must(q.planes===(ord===1?55613:63747));
 console.log(JSON.stringify({kind:"final",...q}));
}
