#!/usr/bin/env node
"use strict";
// Exact fixed-grid author pilot; no public claim without cold audit.
const Q=1n<<42n;
const mx=(a,b)=>a>b?a:b,mn=(a,b)=>a<b?a:b;
function fd(a,b){if(!(b>0n))throw Error('denominator');return a>=0n?a/b:-((-a+b-1n)/b);}
const cd=(a,b)=>-fd(-a,b);
const rat=(a,b)=>[fd(BigInt(a)*Q,BigInt(b)),cd(BigInt(a)*Q,BigInt(b))];
const I=x=>[x*Q,x*Q],z0=I(0n),two=I(2n),half=rat(1,2),unit=I(1n),quarter=rat(1,4);
const add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>{let u=a[0]*b[0],v=a[0]*b[1],w=a[1]*b[0],y=a[1]*b[1];return [fd(mn(mn(u,v),mn(w,y)),Q),cd(mx(mx(u,v),mx(w,y)),Q)];};
const sq=a=>{let l=a[0]>0n?a[0]:a[1]<0n?-a[1]:0n,r=mx(a[1],-a[0]);return [fd(l*l,Q),cd(r*r,Q)];};
const cut=(a,b)=>{let l=mx(a[0],b[0]),h=mn(a[1],b[1]);return l<=h?[l,h]:null;};
const inv=a=>{if(a[0]<=0n)throw Error("inverse");return [fd(Q*Q,a[1]),cd(Q*Q,a[0])];}, div=(a,b)=>mul(a,inv(b));
function isqrt(n){if(n<=0n)return 0n;let x=1n<<BigInt((n.toString(2).length+1)>>1);while(true){let y=(x+n/x)>>1n;if(y>=x)return x;x=y;}}
const rt=a=>{const l=isqrt(mx(a[0],0n)*Q),r=mx(a[1],0n)*Q,h=isqrt(r);return [l,h*h===r?h:h+1n];},F=a=>rt(sub(unit,mul(quarter,sq(a))));
const va=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],vs=(a,b)=>va(a,negV(b)),negV=a=>[neg(a[0]),neg(a[1])];
const vm=(a,t)=>[mul(a[0],t),mul(a[1],t)],rot=a=>[neg(a[1]),a[0]],d2=(a,b)=>{let d=vs(a,b);return add(sq(d[0]),sq(d[1]));};
const cr=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0]));
 function geomOpp(B){
   let [x,z,k]=B;
   const p=cut(mul(k,mul(x,z)),[Q>>9n,rat(1,3)[1]]);if(!p)return null;
   const d=rt(add(unit,p)),m0=rt(sub(add(unit,p),quarter)),w=sq(sub(m0,rt(rat(3,4))))[0], w0=mx(Q>>16n,w), band=[rt([w0,w0])[0],Q];
   x=cut(x,band);z=cut(z,band);if(!x||!z)return null;
   const y=cut(mul(k,z),band),q=cut(mul(k,x),band);
   if(!y||!q)return null;
   const s0=div(add(x,y),mul(two,d)), s1=div(add(z,q),mul(two,d));
   const c0=rt(sub(unit,sq(s0))),c1=rt(sub(unit,sq(s1)));
   const co=cut(sub(mul(c0,c1),mul(s0,s1)),[rat(1,3)[0],Q]);if(!co)return null;
   const W=[z0,z0],R=[z0,d],A=[neg(mul(x,c0)),mul(x,s0)],B0=[mul(y,c0),sub(d,mul(y,s0))],
     N=[mul(z,c1),mul(z,s1)],S=[neg(mul(q,c1)),sub(d,mul(q,s1))];
   const AS2=cut(d2(A,S),sub(sub(unit,p),mul(two,mul(k,mul(sq(x),co)))));
   if(!AS2)return null;
   const ell=cut(rt(AS2),band); if(!ell)return null;
   const opp=cut(div(p,ell),band); if(!opp)return null;
   const E=vm([mul(x,sub(c0,mul(k,c1))),sub(d,mul(x,add(s0,mul(k,s1))))],inv(ell)), G=vm(negV(rot(E)),F(sub(ell,opp)));
   const P=va(A,va(vm(E,mul(half,add(ell,opp))),G)),T=va(A,va(vm(E,mul(half,sub(ell,opp))),G));
   const V=[W,N,T,P,B0,R,S,A],keys="WNTPBRSA";
   const D=new Set(["WR","AB","NS","AP","ST"].map(s=>[...s].sort().join(""))),
         U=new Set(["WB","WS","RA","RN","AT","PS"].map(s=>[...s].sort().join("")));
   const AN=add(add(sq(x),sq(z)),mul(two,mul(x,mul(z,co))));
   const known={AS:AS2,AW:sq(x),BR:sq(y),NW:sq(z),RS:sq(q),PT:sq(opp),AN,BS:mul(sq(k),AN),BN:sub(sub(unit,p),mul(two,mul(k,mul(sq(z),co))))};
   const base=[];
   for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){
     const key=[keys[i],keys[j]].sort().join(""),v=d2(V[i],V[j]);
     if(D.has(key)){if(!cut(v,add(unit,p)))return null;}
     else if(U.has(key)){if(!cut(v,unit))return null;}
     else {const K=known[key], band=K?cut(K,[w0,Q]):[w0,Q];if(!band)return null;const b=cut(v,band);if(!b)return null;base.push(b);}
   }
   for(let i=0;i<8;i++)for(let k=2;k<8;k++)
     if(cr(vs(V[(i+1)%8],V[i]),vs(V[(i+k)%8],V[i]))[1]<=0n)return null;
   const g=(t,u)=>{
     const f=F(t), denom=add(f,F(sub(t,u))), r=div(sub(u,mul(two,t)),denom);
     return [div(add(f,mul(quarter,mul(t,r))),mul(two,d)),div(add(mul(I(3n),t),mul(f,r)),mul(I(4n),d))];
   };
   const DX=(t,u,sg,flip)=>{const [a,b]=vm(g(t,u),u);return [sg===1?a:neg(a),flip?b:sub(d,b)];}
   const mid=vm(va(A,S),half),F0=F(sub(ell,opp)),F1=F(opp);
   const E4=vm(rot(E),div(mul(ell,sub(ell,mul(two,opp))),mul(I(4n),add(F0,F1))));
   const opts=[[[DX(x,y,1,false),7,0,1],[DX(y,x,-1,true),4,5,0]],[[DX(z,q,-1,false),0,1,1],[DX(q,z,1,true),5,6,0]],[[va(mid,E4),2,3,0],[vs(mid,vm(rot(E),F(ell))),6,7,0]]];
   const tags=[0,0,0,0,1,1,1,0];
   const yoff=[z0,mul(z,s1),T[1],P[1],neg(mul(y,s0)),z0,neg(mul(q,s1)),mul(x,s0)];
   const dy0=[neg(mul(y,g(x,y)[1])),DX(y,x,-1,true)[1],neg(mul(q,g(z,q)[1])),DX(q,z,1,true)[1],opts[2][0][0][1],opts[2][1][0][1]];
   const inc=opts.map((g,group)=>g.map(([X,i,j,T],side)=>{
      const si=dy0[2*group+side],s=[];
      for(let t=0;t<8;t++)if(t!==i&&t!==j){
       const dx=sub(X[0],V[t][0]), r=sub(si,yoff[t]), dy=T===tags[t]?r:T>tags[t]?add(r,d):sub(r,d);
       let v=cut(add(sq(dx),sq(dy)),[w0,Q]);if(!v)return null;s.push(v);
      }
      return [X,s,T,si,d];
   }));
   return {V,base,inc,w0};
 }
 function geomSame(B){
   let [hh,p0,t]=B,p=cut(p0,[Q>>9n,rat(1,3)[1]]);if(!p)return null;
   const d=rt(add(unit,p)),r3=rt(rat(3,4)),m0=rt(add(rat(3,4),p)),w=sq(sub(m0,r3))[0], w0=mx(Q>>16n,w), band=[rt([w0,w0])[0],Q];
   hh=cut(hh,[fd(p[0],4n),Q/2n]);t=cut(t,band);if(!hh||!t)return null;
   const v=cut(div(p,t),band);if(!v)return null;
   const h1=sub(unit,hh),a0=mul(hh,h1),pp=add(p,a0),eta=div(pp,add(rt(add(rat(3,4),pp)),r3));
   const u=sub(half,hh);
   const x2=cut(add(sq(h1),sq(eta)),[w0,Q]),z2=cut(add(sq(hh),sq(eta)),[w0,Q]);if(!x2||!z2)return null;
   const x=rt(x2),z=rt(z2),y=cut(div(p,x),band),q=cut(div(p,z),band);if(!y||!q)return null;
   const ky=div(y,x),kq=div(q,z),f=F(sub(t,v)),
     V0=div(sub(t,v),two),pe=mul(t,f),te=mul(v,f);
   const W=[u,neg(eta)],R=[z0,r3],A=[neg(half),z0],N=[half,z0],
     B0=[mul(h1,ky),sub(r3,mul(eta,ky))],S=[neg(mul(hh,kq)),sub(r3,mul(eta,kq))],
     P=[sub(half,mul(t,V0)),pe],T=[neg(add(half,mul(v,V0))),te];
   const V=[W,N,P,B0,R,S,T,A],keys="WNPBRSTA";
   const D=new Set(["RW","AB","NS","AP","NT"]),
         U=new Set(["BW","SW","AR","NR","AN","PT"]);
   const known={AW:x2,NW:z2,BR:sq(y),RS:sq(q),NP:sq(t),AT:sq(v)};
   const base=[];
   for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){
     const key=[keys[i],keys[j]].sort().join(""),v=d2(V[i],V[j]);
     if(D.has(key)){if(!cut(v,add(unit,p)))return null;}
     else if(U.has(key)){if(!cut(v,unit))return null;}
     else {const K=known[key], band=K?cut(K,[w0,Q]):[w0,Q];if(!band)return null;const b=cut(v,band);if(!b)return null;base.push(b);}
   }
   for(let i=0;i<8;i++)for(let k=2;k<8;k++)
     if(cr(vs(V[(i+1)%8],V[i]),vs(V[(i+k)%8],V[i]))[1]<=0n)return null;
   const axisL=vm([eta,h1],inv(x)),axisR=vm([neg(eta),hh],inv(z)),axisP=[neg(f),neg(V0)],axisT=[f,V0];
   const opts=[[[A,W,x,7,0,axisL],[B0,R,y,3,4,negV(axisL)]],[[W,N,z,0,1,axisR],[R,S,q,4,5,negV(axisR)]],
     [[N,P,t,1,2,axisP],[T,A,v,6,7,axisT]]];
   const inc=opts.map(g=>g.map(([a,b,r,i,j,dir])=>{
      const X=va(vm(va(a,b),half),vm(dir,F(r)));
      const s=[];
      for(let t=0;t<8;t++)if(t!==i&&t!==j){let v=cut(d2(X,V[t]),[w0,Q]);if(!v)return null;s.push(v);}
      return [X,s];
   }));
   return {V,base,inc,w0};
 }

const cmp=(x,y)=>x<y?-1:x>y?1:0;
function rank(M){
 const n=M.length,r=Array(n).fill(0),I=M.map((_,i)=>i).sort((i,j)=>cmp(M[i][1],M[j][1]));
 for(let t=0;t<n;t++){
  const i=I[t];
  for(let s=0;s<t;s++){const j=I[s];if(M[j][1]>=M[i][0])break;let k=1;
    while(k<=8&&(M[j][1]<<BigInt(2*k))<M[i][0])k++;
    r[i]=mx(r[i],r[j]+k);
  }
  let k=1;while(k<=8&&(M[i][1]<<BigInt(2*k))<Q)k++;
  if(r[i]+k>8)return false;
 }
 return true;
}
function measurements(J,m,mode){
 const H=J.inc.map((g,i)=>g[m>>i&1]);
 if(H.some(x=>!x))return null;
 const M=[...J.base,...H.flatMap(h=>h[1])];
 for(let a=1;a<3;a++)for(let b=0;b<a;b++){
  const X=H[a],Y=H[b];let dxy;
  if(mode===0){
   const D=X[4],t=X[2]-Y[2],ds=sub(X[3],Y[3]),dy=t===0?ds:t>0?add(ds,D):sub(ds,D);
   dxy=add(sq(sub(X[0][0],Y[0][0])),sq(dy));
  } else dxy=d2(X[0],Y[0]);
  const p=cut(dxy,[J.w0,Q]);if(!p)return null; M.push(p);
 }
 return M;
}
function test(B,mask,mode){
 const J=(mode===0?geomOpp:geomSame)(B);if(!J||!rank(J.base))return 0;
 let out=0;
 for(let m=0;m<8;m++)if(mask>>m&1){
  const M=measurements(J,m,mode);
  if(M&&rank(M))out|=1<<m;
 }
 return out;
}
function controls(){
 const box=[rat(1,3),rat(1,3),I(1n)], J=geomOpp(box);
 if(!J||J.base.length!==17)throw Error("2613 geometry rejected");
 const M=measurements(J,6,0);
 if(!M||M.length!==38||rank(M))throw Error("2613 incorrect low list or rank decision");
 let h=-1n, n=0;
 for(const [l,u]of [...M].sort((a,b)=>cmp(a[1],b[1])))if(l>h){n++;h=u;}
 if(n!==18)throw Error("2613 exact low interval separation");
 return [J.base.length,6,M.length,n];
}
function run(mode=0,depth=6,shard=0,shards=1){
 if(![0,1].includes(mode)||!Number.isInteger(depth)||depth<0||depth>16||!Number.isInteger(shards)||shards<1||!Number.isInteger(shard)||shard<0||shard>=shards)throw Error('mode/depth/shard');
 let total=0,maxD=0,open=0,maxMask=0,sample=[],kill=Array(9).fill(0),maskHist=Array(8).fill(0);
 let root=0,nRoots=0,leafInfo=[];
 function dfs(B,d,K,path){
  total++;maxD=mx(maxD,d);
  const k=test(B,K,mode);
  for(let j=0;j<8;j++)if((K>>j&1)&&!(k>>j&1))kill[j]++;
  if(!k){kill[8]++;return;}
  if(d===depth){open++;maxMask|=k;if(sample.length<20)sample.push([B.map(e=>e.map(String)),k,path]);if(process.env.FULL_OPEN==='1')leafInfo.push([B.map(e=>e.map(String)),k,path]);for(let j=0;j<8;j++)if(k>>j&1)maskHist[j]++;return;}
  const mid=B.map(r=>(r[0]+r[1])>>1n);
  for(let j=0;j<8;j++)dfs(B.map((r,i)=>j>>i&1?[mid[i],r[1]]:[r[0],mid[i]]),d+1,k,path+j);
 }
 const interval=e=>[Q>>BigInt(e+1),Q>>BigInt(e)];
 const rootTry=(box,i,j,k)=>{const id=root++;if(id%shards!==shard)return; nRoots++;dfs(box,0,255,i+','+j+','+k+':');};
 if(mode===0){
  for(let i=0;i<8;i++)for(let j=0;j<8;j++)for(let k=0;k<8;k++){
   const B=[i,j,k].map(interval);
   if(B[0][1]*B[1][1]*B[2][1]<((Q*Q*Q)>>9n))continue;
   rootTry(B,i,j,k);
  }
 }else{
  for(let i=1;i<11;i++)for(let j=1;j<9;j++)for(let k=0;k<8;k++){
   const B=[i,j,k].map(interval);
   if(4n*B[0][1]<B[1][0]||3n*B[1][0]>Q||B[2][0]>B[1][1]*256n||B[2][1]<B[1][0])continue;
   rootTry(B,i,j,k);
  }
 }
 return {mode,depth,shard,shards,roots:nRoots,total,maxD,open,maxMask,kill,maskHist,control:controls(),sample,...(leafInfo.length?{leafInfo}:{})};
}

function checkGeometryControl(mode,box,mask) {
 const J=(mode===0?geomOpp:geomSame)(box);if(!J)throw Error("geometry control rejected");
 const H=J.inc.map((g,j)=>g[mask>>j&1]),M=measurements(J,mask,mode);
 if(H.some(x=>!x)||!M||M.length!==38)throw Error("control anchor incidence lost");
 const pp=mode===0?mul(box[2],mul(box[0],box[1])):box[1], ww=sq(sub(rt(add(rat(3,4),pp)),rt(rat(3,4))))[1];
 if(M.some(([l,u])=>l<=ww||l<=(Q>>16n)||u>=Q))throw Error("control strict weak/low bound");
 const V=J.V;
 for(let i=0;i<8;i++)for(let k=2;k<8;k++)if(cr(vs(V[(i+1)%8],V[i]),vs(V[(i+k)%8],V[i]))[0]<=0n)throw Error("control convex order");
 const sides=mode===0?[[[7,0],[4,5]],[[0,1],[5,6]],[[2,3],[6,7]]]:[[[7,0],[3,4]],[[0,1],[4,5]],[[1,2],[6,7]]];
 for(let j=0;j<3;j++){
  const [a,b]=sides[j][mask>>j&1], L=d2(V[a],V[b]), r=rt(L), E=vm(vs(V[b],V[a]),inv(r));
  const expected=va(vm(va(V[a],V[b]),half),vm(rot(E),F(r)));
  if(!cut(expected[0],H[j][0][0])||!cut(expected[1],H[j][0][1])||!cut(d2(H[j][0],V[a]),unit)||!cut(d2(H[j][0],V[b]),unit))throw Error("control inward junction or support mismatch");
 }
 let n=0,h=-1n;
 for(const [l,u]of [...M].sort((a,b)=>cmp(a[1],b[1])))if(l>h){h=u;n++;}
 if(n<9||rank(M))throw Error("control not a strict cardinality rejection");
 return [mode,mask,M.length,n];
}
function main(){
 const args=process.argv.slice(2);
 if(args[0]==='--controls'){
  if(args.length!==1)throw Error("control option");
  const X=checkGeometryControl(0,[rat(1,3),rat(1,3),I(1n)],6);
  const Y=checkGeometryControl(1,[rat(3,100),rat(21,1000),rat(507,1000)],3);
  console.log(JSON.stringify({strictGeometryThenCardinality:[X,Y]}));
 }else if(args.length){
  if(args.length!==4)throw Error("mode depth shard shard-count");
  console.log(JSON.stringify(run(...args.map(Number))));
 }else{
  for(const k of [[0,10,0,3],[0,10,1,3],[0,10,2,3],[1,7,0,1]])console.log(JSON.stringify(run(...k)));
 }
}
if(require.main===module||process.argv[1]==='-')main();
module.exports={run,controls,checkGeometryControl};
