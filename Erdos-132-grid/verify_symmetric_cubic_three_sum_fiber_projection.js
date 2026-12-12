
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

const pp=32749;for(let k=2;k*k<=pp;k++)must(pp%k!==0);
function m(x){let k=x%pp;return k<0?k+pp:k;}
const invSmall=Array(pp).fill(0);invSmall[1]=1;for(let i=2;i<pp;i++)invSmall[i]=m(-Math.floor(pp/i)*invSmall[pp%i]);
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
   const rawk=[...k];let cum=0,lo=0,hi=0;for(let i=7;i>0;i--){cum+=k[i];lo=Math.min(lo,cum);hi=Math.max(hi,cum);}if(lo>=0||hi<=0)continue;
   k=k.map(m);if(!I.some(i=>k[i]))continue;
   const z=k.join(),q={ix,w,j,W,S0,S1};
   if(!K.has(z))K.set(z,{v:k,S:rawk,L:[],types:new Set});K.get(z).L.push(q);K.get(z).types.add(j);Q.push(q);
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

function gaps1(K){let q=[];let v=0;for(let j=7;j>0;j--){v+=K[j];q.push(v);}return q;}
function ok2(a,b){
 const X=a.G,Y=b.G;
 for(let i=0;i<7;i++)if(X[i]||Y[i]){
   let lo=0,hi=0;for(let j=0;j<7;j++){let d=X[i]*Y[j]-Y[i]*X[j];if(d<0)lo=1;if(d>0)hi=1;}
   if(!lo||!hi)return false;
 }return true;
}
function ok3(a,b,c){
 const X=a.G,Y=b.G,Z=c.G;
 for(let i=0;i<7;i++)for(let j=0;j<i;j++){
  const u=Y[i]*Z[j]-Z[i]*Y[j],v=Z[i]*X[j]-X[i]*Z[j],w=X[i]*Y[j]-Y[i]*X[j];
  if(!u&&!v&&!w)continue;
  let lo=0,hi=0;for(let k=0;k<7;k++){let s=u*X[k]+v*Y[k]+w*Z[k];if(s<0)lo=1;if(s>0)hi=1;}
  if(!lo||!hi)return false;
 }
 return true;
}
function weightL(L){let n=0,c=0;for(let z of L)for(let j of z.types)if(j===0)c++;else n++;return [n,c];}
function smallRank(V){
 let B=[];
 for(let w of V){
  for(let [i,r] of B)if(w[i])w=ec(w,r,w[i]);
  let i=w.findIndex(x=>x!==0);if(i>=0)B.push([i,w.map(x=>m(x*invSmall[w[i]]))]);
 }return B.length;
}
function ext3(L,i,I){
 const a=L[i],j0=a.v.findIndex(x=>x!==0),M1=new Map;
 for(let j=0;j<L.length;j++)if(j!==i){let v=smallCanon(ec(L[j].v,a.v,L[j].v[j0])),k=String.fromCharCode(...v);
  if(!M1.has(k))M1.set(k,{v,J:[],n:0,c:0});let o=M1.get(k);o.J.push(j);o.n+=L[j].n;o.c+=L[j].c;
 }
 const M=[...M1.values()];
 if(smallRank([I.map(k=>a.v[k])])<1)return [];
 const res=[];
 for(let q=0;q<M.length;q++){
   let b=M[q];if(b.J[0]<i||!ok2(a,L[b.J[0]]))continue;
   let k0=b.v.findIndex(x=>x!==0),U=new Map;
   for(let r=0;r<M.length;r++)if(r!==q){
      let d=M[r],v=smallCanon(ec(d.v,b.v,d.v[k0])),key=String.fromCharCode(...v);
      if(!U.has(key))U.set(key,{v,H:[],n:0,c:0,earliest:r,min:d.J[0]});
      let z=U.get(key);z.H.push(r);z.n+=d.n;z.c+=d.c;z.min=Math.min(z.min,d.J[0]);
   }
   for(let o of U.values()){
    if(o.earliest<q||o.min<i||statWeight(a.n+b.n+o.n,a.c+b.c+o.c)<13||!ok3(a,L[b.J[0]],L[M[o.earliest].J[0]]))continue;
    if(smallRank([a.v,b.v,o.v].map(w=>I.map(j=>w[j])))!==3)continue;
    res.push([...a.L,...b.J.flatMap(j=>L[j].L),...o.H.flatMap(r=>M[r].J.flatMap(j=>L[j].L))]);
   }
 }
 return res;
}
const gn=(a,b)=>b?gn(b,a%b):Math.abs(a);
function primN(a){let k=a.reduce(gn,0);if(a.at(-1)<0)k=-k;return a.map(x=>x/k);}
function numRows(A){
 let B=[],R=[];
 for(let a of A){
  let row=a.L[0].W[0],w=row.slice(0,4).map(x=>m(x[0]||0));
  for(let [p,r] of B)if(w[p])w=ec(w,r,w[p]);
  let j=w.findIndex(x=>x);if(j<0)continue;
  B.push([j,w.map(x=>m(x*invSmall[w[j]]))]);R.push(row);
  if(B.length===3)break;
 }
 must(B.length===3);let J=B.map(x=>x[0]),free=[0,1,2,3].find(j=>!J.includes(j));
 return {R,J,free};
}
function linePalette(A,Cidx){
 const {R,J,free}=numRows(A),d=det(R.map(w=>J.map(j=>w[j])));must(d.length===1);
 let V=Array(4),Y=Array(4);V[free]=d;Y[free]=Z;
 for(let a of J){
  V[a]=det(R.map(w=>J.map(j=>j===a?w[free].map(x=>-x):w[j])));
  Y[a]=det(R.map(w=>J.map(j=>j===a?w[4].map(x=>-x):w[j])));
 }
 return {d,Y:Cidx.map(i=>i<4?pm(f0[i],d):Y[i-4]),V:Cidx.map(i=>i<4?Z:V[i-4])};
}
function eq4(ix,P){
 const [a,b,c,d]=ix.map(i=>P[i]);
 return poly(pm(poly(a,d,-1),ft),pm(poly(b,c,-1),fu),-1);
}
function acquire(P,i,As,Bs,ord){
 const {d,Y,V}=P,A=As[i],B=Bs[i],D=bp(pm(d,A));
 const N=Y.map((v,k)=>poly(pm(v,A),pm(V[k],B),-1));
 for(let i=0;i<8;i++){let a=BM(D,bp(i?poly(N[i],N[i-1],-1):N[0]));if(!canPos(a,ord))return false;}
 return true;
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

function scan3Fast(ord,fixed,out){
 const {P,Q,I,L,Cidx}=preparePlane(ord,fixed);
 for(let a of L){[a.n,a.c]=weightL(a.L);a.G=gaps1(a.L[0].S);}
 for(let i=0;i<L.length;i++)for(let A of ext3(L,i,I)){
   out.planes++;
   const {d,Y,V}=linePalette(A,Cidx),L0={d,Y,V};
   let G0n=0,G0c=0,T=[],As=[],Bs=[];
   for(let a of A)for(let q of a.L){
     let X=eq4(q.ix,V),Z0=eq4(q.ix,Y);
     if(!X.length&&!Z0.length){if(q.w===4)G0n++;else G0c++;continue;}
     if(!X.length&&Z0.length<4)continue;
     T.push(q);As.push(X);Bs.push(Z0);
   }
   for(let i=0;i<T.length;i++){
      if(!As[i].length)continue;
      let n=G0n+(T[i].w===4?1:0),c=G0c+(T[i].w===2?1:0),P=[];
      for(let j=0;j<T.length;j++)if(i!==j){
        let r=poly(pm(As[i],Bs[j]),pm(As[j],Bs[i]),-1);
        if(!r.length){if(T[j].w===4)n++;else c++;continue;}
        if(r.length<4)continue;
        let q=sqfree(clear(bp(r)));if(q.length<4)continue;
        P=addFactor(P,q,T[j].w===4?1:0,T[j].w===2?1:0).filter(x=>x.p.length>=4);
      }
      if(statWeight(n,c)>=13)out.generic++;
      let J=P.filter(x=>statWeight(n+x.n,c+x.c)>=13);
      if(!J.length)continue;
      if(!acquire(L0,i,As,Bs,ord)){out.order++;continue;}
      for(let {p:q} of J)if(hasRoot(q,ord)){
        out.hit++;out.K.set(q.join(),q.map(String));
        const D=pm(d,As[i]),N=Y.map((v,k)=>poly(pm(v,As[i]),pm(V[k],Bs[i]),-1));
        const F={kind:'fiber',ord,d:D,N,A:A.flatMap(a=>a.L.map(({ix,w})=>({ix,w}))),K:[q.map(String)]};
        console.log(JSON.stringify(F));
      }
   }
 }
}
function compute3(ord){
 const out={ord,planes:0,order:0,generic:0,hit:0,K:new Map};let j=0;
 for(let f of picks(4)){
  scan3Fast(ord,f,out);
  if(++j%5===0)console.log(JSON.stringify({kind:"progress",ord,j,planes:out.planes,hit:out.hit,guards:out.K.size}));
 }
 return {...out,K:[...out.K.values()]};
}
for(let ord of [1,-1]){
 const R=compute3(ord),E=ord===1?[1998828,66637,18939,6941,28]:[2291789,41720,11020,2200,16];
 must([R.planes,R.order,R.generic,R.hit,R.K.length].every((n,i)=>n===E[i]));
 console.log(JSON.stringify({kind:"final",...R}));
}
