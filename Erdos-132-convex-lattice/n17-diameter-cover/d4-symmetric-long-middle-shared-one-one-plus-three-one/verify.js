"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

const longPrimary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-long-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(longPrimary).digest("hex")!=="485665cae99ad381e574a938c90c436771239b6af97bb95401d5732c86eaed62")
 throw Error("wrong primary long-middle verifier snapshot");

function rows(longPrimary){
 const tag="   const H=(count[f]??=Array(7).fill(0));H[0]++;";
 const cut=longPrimary.indexOf("const targets = process.argv");
 if(cut<0||!longPrimary.includes(tag))throw Error("unknown long-middle profile source");
 const filter="   const p=A.filter(t=>t>=4&&t<7).length,q0=C.filter(t=>t>=4&&t<7).length;\n"+
  "   if(f!==1||Math.min(p,q0)!==1||Math.max(p,q0)!==3)continue;\n";
 const code=longPrimary.slice(0,cut).replace(tag,filter+tag);
 const src=new Function(code+"\nreturn verify(3).res;")();
 const F=x=>x===0?1:x===1?0:x<4?x:x===7?4:x+1, groups=new Map();
 for(const [A,B,sg] of src){
  const P=A.map(F),Q=B.map(F),k=JSON.stringify([P,Q]),r=groups.get(k)||{P,Q,S:[]};
  r.S.push(sg);groups.set(k,r);
 }
 if(src.length!==103||groups.size!==51)throw Error("unexpected signed long-middle subset");
 return [...groups.values()];
}

const SX2=ratI(1,12), LMX=ratI(9,32);
const PhaseRoot=()=>[[SX2[0],LMX[1]],[ratI(1,36)[0],LMX[1]]];
function d4state(u,v){
 const vc=sq(v);
 if(!pos(sub(u,v))||!pos(sub(sub(times(v,3),mul(v,vc)),mul(u,sub(K(1),times(vc,3))))))return;
 const T=SIN(u),C=COS(u),s=SIN(v),c=COS(v);
 if(T[0]*2n>=S)return;
 return {ref:[[C,neg(T)],[c,neg(s)],[c,s],[C,T]],pal:[times(sq(s),4),times(sub(K(1),add(mul(C,c),mul(T,s))),2),
      times(sub(K(1),sub(mul(C,c),mul(T,s))),2),times(sq(T),4),K(1)],T,C,s,c};
}
function d4reduce(row,u,v){
 const z=d4state(u,v);
 if(!z)return 0;
 const {ref,pal}=z;
 const mirror=row.P.filter(t=>t>=5).length===3;
 const P0=mirror?row.Q:row.P,Q0=mirror?row.P:row.Q;
 const bs=row.S.map(sg=>mirror?-sg:sg);
 const rec=(L,knownPal)=>{
  const known=L.map((j,i)=>knownPal[j]?i:-1).filter(j=>j>=0);
  const i=known[0], j=known.at(-1), U=plus(ref[i],ref[j]), V=minus(ref[j],ref[i]);
  const uu=sqrt(dot(U,U)), vv=sqrt(dot(V,V));
  if(abs(sub(knownPal[L[i]],knownPal[L[j]]))[0]>times(vv,2)[1])return 0;
  if(uu[0]<=0n||vv[0]<=0n)return 3;
  const uuInv=div(K(1),uu),vvInv=div(K(1),vv);
  const M=vscale(U,uuInv),N=vscale(V,vvInv);
  const t=div(sub(knownPal[L[i]],knownPal[L[j]]),times(vv,2));
  const h=sqrt(sub(knownPal[L[i]],sq(sub(t,dot(ref[i],N)))));
  if(!h)return 0;
  const p=plus(vscale(M,sub(dot(ref[i],M),h)),vscale(N,t));
  const lp=ref.map(A=>ds(p,A));
  const rad=ds(p,[K(0),K(0)]);
  if(lp.some((r,k)=>r[0]>S||knownPal[L[k]]&&!meets(r,knownPal[L[k]])))return 0;
  if(rad[0]>=S||p[0][1]<=0n||p[1][0]>=0n)return 0;
  if(area(ref[0],p)[0]>=0n||lp.some((r,i)=>i&&r[1]<=lp[i-1][0]))return 0;
  return {p,lp};
 };
 const P=rec(P0,pal);
 if(!P)return 0;if(P===3)return 3;
 function noLarger(t,i){return i===1?t===1:i===2?t<3:t<4;}
 function strong(D,L){
  return dot(D.p,D.p)[1]<S/4n && [1,2,3].some(i=>noLarger(L[i],i));
 }
 if(P0[3]===4&&strong(P,Q0))return 0;
 const measured=pal.slice();
 for(let i=0;i<4;i++)if(P0[i]>=5)measured[P0[i]]=P.lp[i];
 const qknown=Q0.map((t,i)=>measured[t]?i:-1).filter(i=>i>=0);
 let qs;
 if(ds(ref[qknown[0]],ref[qknown[1]])[0]<=ratI(1,10000)[1]){
  // Radial charts avoid the transfer denominator at a collapsing outer gap.
  const j=Q0.findIndex(t=>t<5), Y=ref[j],r=measured[Q0[j]];
  const candidates=[];
  for(let tag=0;tag<=7;tag++){
   if(tag===4||measured[tag]&&measured[tag][0]>=S)continue;
   if(measured[tag]){
    const x=mul(ratI(1,2),sub(add(K(1),measured[tag]),r)),
          h=sqrt(sub(measured[tag],sq(x)));
    if(h)candidates.push(minus(vscale(Y,x),vscale([neg(Y[1]),Y[0]],h)));
   }else{
    const i=Q0.indexOf(tag);
    if(i<0)throw Error("unassigned label is not at Q");
    const X=ref[i],N=[neg(X[1]),X[0]],x=ratI(1,2),y=dot(Y,N),
          h=sqrt(sub(r,sq(sub(x,dot(Y,X)))));
    if(h)for(const b of [h,neg(h)])candidates.push(plus(vscale(X,x),vscale(N,add(y,b))));
   }
  }
  qs=candidates.map(p=>{
   const lp=ref.map(A=>ds(p,A));
   if(p[0][1]<=0n||p[1][0]>=0n||area(ref[0],p)[0]>=0n||
      lp.some((r,i)=>r[0]>S||measured[Q0[i]]&&!meets(r,measured[Q0[i]])||i&&r[1]<=lp[i-1][0]))return null;
   return {p,lp};
  }).filter(Boolean);
 }else{
  const Q=rec(Q0,measured);
  if(!Q)return 0;if(Q===3)return 3;
  qs=[Q];
 }
 const pp=P.p;
 function accept(Q){
 const qq=[Q.p[0],neg(Q.p[1])];
 if(!meets(ds(pp,qq),K(1)))return 0;
 // Opposite contact rotor: a slot no larger than its chord offset forces
 // the opposite endpoint's near angle above the complementary offset.
 function rotor(D,L){
  for(let i=1;i<=2;i++)if((L[i]===i||i===2&&L[i]<2||D.lp[i][1]<=pal[i][0])
           &&D.lp[0][1]<=pal[3-i][0])return false;
  return true;
 }
 if(Q0[3]===4&&(!rotor(P,P0)||strong(Q,P0))||P0[3]===4&&!rotor(Q,Q0))return 0;

 const pr=dot(pp,pp),qr=dot(qq,qq);if(qr[0]>=S)return 0;
 if(!bs.some(sg=>sg?pos(times(sub(pr,qr),sg)):meets(pr,qr)))return 0;
 const all=pal.slice();
 for(const [L,d] of [[P0,P.lp],[Q0,Q.lp]])for(let i=0;i<4;i++)if(L[i]>=5){
  const j=L[i];if(all[j]&&!meets(all[j],d[i]))return 0;all[j]=all[j]?con(all[j],d[i]):d[i];
 }
 if(all[5][1]<=0n||all[6][1]<=all[5][0]||all[7][1]<=all[6][0]||all[7][0]>=S)return 0;
 function rad(r,W,L){
  return all.some((a,t)=>{
   if(t===4||!meets(r,a))return false;
   const k=L.indexOf(t);
   return k<0||meets(times(dot(W.p,ref[k]),2),K(1));
  });
 }
 if(!rad(pr,P,P0)||!rad(qr,Q,Q0))return 0;
 return {z,pp,qq,pal:all,pr,qr};
 }
 const out=qs.map(accept).filter(Boolean);return out.length?out:0;
}

const LHC=band(22508587n,12329182n,6n);
const HIlow=ratI(97,100),HIhigh=ratI(103,100);
function phaseGate(row,u,v){
 const mirror=row.P.filter(t=>t>=5).length===3,p=mirror?row.P:row.Q;
 if(p.join()!=="1,5,6,7")return false;
 const w=d4state(u,v);if(!w)return false;
 const f=w.pal;
 return f[1][1]<ratI(1,10000)[0]&&[0,2,3].every(k=>f[k][0]>=HIlow[1]&&f[k][1]<=HIhigh[0]);
}
function compactLong(row){
 const W=d4reduce(row,...LHC);
 if(!W||W===3)throw Error("missing compact long-middle support hull");
 const A=[];
 for(const w of W){
  const {pal,z,pp,qq}=w,ref=[[K(0),K(0)],...z.ref,pp,qq];let n=0;
  for(let i=1;i<=4;i++)for(let j=i+1;j<=4;j++){
   const l=bis(ref[i],ref[j]);
   for(const x of pal)for(const y of pal)for(const p of lc([l[0],add(l[1],sub(x,y))],ref[i],x)){
    n++;
    if(ref.some(Q=>{const r=ds(p,Q);return r[0]>S||pal.every(v=>!meets(v,r));}))continue;
    throw Error("unresolved compact long-middle extra point");
   }
  }
  A.push(n);
 }
 return A;
}
function coverLong(i,row,lim){
 const [U,V]=PhaseRoot();
 const todo=[[U,V,0]];let n=0,d=0,h=0,c=0,dual=0;
 while(todo.length){
  const [u,v,k]=todo.pop();n++;d=Math.max(d,k);
  if(phaseGate(row,u,v)){c++;continue;}
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(w!==3&&w.length>1)dual++;
  if(i===15&&inside(u,LHC[0])&&inside(v,LHC[1])){h++;continue;}
  if(k>=lim)throw Error('uncovered long-middle phase cell: '+JSON.stringify([i,u.map(String),v.map(String)]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d,c,h,dual];
}
const z=[0],X=[0,1],K0=[1];
function trim(a){while(a.length>1&&a.at(-1)===0)a.pop();return a;}
const pl=(a,b)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0)+(b[i]||0)));
const pt=(a,s)=>trim(a.map(x=>x*s));
const pm=(a,b)=>{const v=Array(a.length+b.length-1).fill(0);a.forEach((x,i)=>b.forEach((y,j)=>v[i+j]+=x*y));return trim(v);};
const ps=(a,b)=>pl(a,pt(b,-1));
function detp(aa,bb,cc,dd,ee,ff){
 const [x,y,z]=[aa,bb,cc].map(u=>pt(u,2));
 const u=ps(pl(aa,bb),dd),v=ps(pl(aa,cc),ee),w=ps(pl(bb,cc),ff);
 return ps(ps(ps(pl(pm(pm(x,y),z),pt(pm(pm(u,v),w),2)),pm(x,pm(w,w))),pm(y,pm(v,v))),pm(z,pm(u,u)));
}
function bits(g,n){return Array.from({length:n},(_,i)=>(g>>i)&1);}
const ideal=Array.from({length:64},(_,i)=>detp(...bits(i,6).map(t=>t?X:K0)));

const table=[[4],[0,6,-2],[-2,8,-2],[-2,6],[0,0,6,-2],[0,0,8,-4],[-2,4,4,-2],[0,-2,8,-2],[-4,8],[0,-2,6],[0,0,0,4]];
function divides(a,f){
 a=a.slice();while(a.length>=f.length){
  const d=a.length-f.length,v=a.at(-1);
  a=ps(a,Array(d).fill(0).concat(pt(f,v)));
 }
 return a.length===1&&a[0]===0;
}
function twoShort(){
 if(new Set(ideal.map(p=>p.join())).size!==table.length||
    ideal.some(p=>!table.some(q=>p.join()===q.join())))throw Error("unexpected determinant coefficients");
 const ans=[];
 for(const f of [[-2,1],[-3,1],[1,-3,1],[1,-4,1]]){
  const good=ideal.map(p=>divides(p,f));
  const E=Array.from({length:6},()=>Array(6)), tot=[0,0,0,0,0,0,0];
  function dfs(k){
   if(k===6)return;
   for(let g=0;g<(1<<k);g++){
    const z=bits(g,k);let pass=true;
    for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let l=j+1;l<k;l++)
     if(!good[E[i][j]+2*E[i][l]+4*z[i]+8*E[j][l]+16*z[j]+32*z[l]])pass=false;
    if(!pass)continue;
    for(let i=0;i<k;i++)E[i][k]=z[i];
    tot[k+1]++;
    dfs(k+1);
   }
  }
  for(let a=0;a<2;a++)for(let b=a;b<2;b++)for(let c=b;c<2;c++){
   E[0][1]=a;E[0][2]=b;E[1][2]=c;tot[3]++;dfs(3);
  }
  if(tot[6])throw Error("six-point two-distance assignment");
  ans.push([f,good.filter(Boolean).length,tot.slice(3)]);
 }
 return ans;
}

function receipt(G){
 const O=[["two short Gram",twoShort()]],sum=[0,0,0,0,0];
 for(const [i,r] of G.entries()){
  const [n,d,c,h,di]=coverLong(i,r,56),v=[i,r.P,r.Q,r.S,n,d,c,h,di];
  if(h)v.push(compactLong(r));O.push(v);sum[0]+=n;sum[1]=Math.max(sum[1],d);sum[2]+=c;sum[3]+=h;sum[4]+=di;
 }
 O.push(["totals",103,G.length,...sum]);return O;
}
const expected=[["two short Gram",[[[-2,1],3,[4,1,0,0]],[[-3,1],10,[4,6,6,0]],[[1,-3,1],12,[4,4,4,0]],[[1,-4,1],24,[4,12,0,0]]]],[0,[1,0,5,4],[2,5,6,7],[-1,0,1],751,15,0,0,24],[1,[1,0,5,4],[5,3,6,7],[-1,0,1],1279,18,0,0,24],[2,[1,0,5,4],[5,6,3,7],[-1,0,1],599,14,0,0,0],[3,[1,0,6,4],[0,5,6,7],[1],891,18,0,0,0],[4,[1,0,6,4],[2,5,6,7],[-1,1],549,15,0,0,0],[5,[1,0,6,4],[5,2,6,7],[-1,1],741,16,0,0,0],[6,[1,0,6,4],[5,6,3,7],[-1,0,1],659,14,0,0,0],[7,[1,0,7,4],[1,5,6,7],[1],389,12,0,0,0],[8,[1,0,7,4],[0,5,6,7],[1],325,12,0,0,0],[9,[1,0,7,4],[2,5,6,7],[-1,0,1],299,12,0,0,0],[10,[1,0,7,4],[5,0,6,7],[1],349,12,0,0,0],[11,[1,0,7,4],[5,2,6,7],[-1,0,1],315,12,0,0,0],[12,[1,0,7,4],[5,6,2,7],[-1,0,1],589,15,0,0,24],[13,[1,5,6,7],[2,6,3,4],[-1,0,1],12645,29,1301,0,0],[14,[1,5,6,7],[2,7,3,4],[-1,0,1],3837,27,149,0,0],[15,[1,5,6,7],[5,0,3,4],[-1,0,1],3107,49,0,12,35,[546]],[16,[1,5,6,7],[5,2,3,4],[-1,0,1],1179,18,0,0,33],[17,[0,5,3,4],[5,2,6,7],[-1,0,1],1047,15,0,0,28],[18,[0,5,3,4],[5,6,2,7],[-1,0,1],273,10,0,0,0],[19,[0,5,3,4],[5,6,3,7],[1],1567,25,0,0,0],[20,[0,5,6,7],[0,6,3,4],[-1],303,11,0,0,0],[21,[0,5,6,7],[0,7,3,4],[-1],221,10,0,0,0],[22,[0,5,6,7],[2,6,3,4],[-1,0,1],357,13,0,0,0],[23,[0,5,6,7],[2,7,3,4],[-1,0,1],301,10,0,0,0],[24,[0,5,6,7],[5,2,3,4],[-1,0,1],1509,15,0,0,27],[25,[0,5,6,7],[6,2,3,4],[-1,0,1],307,10,0,0,0],[26,[0,5,6,7],[7,2,3,4],[-1,0,1],223,9,0,0,0],[27,[0,6,3,4],[5,0,6,7],[1],383,13,0,0,0],[28,[0,6,3,4],[5,6,2,7],[-1,1],263,10,0,0,0],[29,[0,7,3,4],[5,0,6,7],[1],217,10,0,0,0],[30,[0,7,3,4],[5,6,0,7],[0],491,13,0,0,27],[31,[2,5,3,4],[5,3,6,7],[-1],1361,15,0,0,28],[32,[2,5,3,4],[5,6,3,7],[1],281,10,0,0,0],[33,[2,5,6,7],[2,6,3,4],[-1],233,10,0,0,0],[34,[2,5,6,7],[2,7,3,4],[-1],221,10,0,0,0],[35,[2,6,3,4],[5,0,6,7],[-1,0,1],459,15,0,0,0],[36,[2,6,3,4],[5,2,6,7],[1],263,12,0,0,0],[37,[2,7,3,4],[5,0,6,7],[-1,0,1],273,11,0,0,0],[38,[2,7,3,4],[5,2,6,7],[1],199,10,0,0,0],[39,[2,7,3,4],[5,6,2,7],[0],277,11,0,0,28],[40,[5,0,3,4],[5,6,0,7],[1],237,10,0,0,0],[41,[5,0,3,4],[5,6,2,7],[-1,1],367,13,0,0,0],[42,[5,0,6,7],[6,2,3,4],[-1,0,1],277,10,0,0,0],[43,[5,0,6,7],[7,2,3,4],[-1,0,1],207,9,0,0,0],[44,[5,2,3,4],[5,6,2,7],[1],327,12,0,0,0],[45,[5,6,0,7],[6,0,3,4],[-1],227,10,0,0,0],[46,[5,6,0,7],[7,2,3,4],[-1,0,1],361,11,0,0,26],[47,[5,6,2,7],[6,0,3,4],[-1,0,1],475,15,0,0,0],[48,[5,6,2,7],[6,2,3,4],[-1],467,15,0,0,0],[49,[5,6,3,7],[6,0,3,4],[1],471,15,0,0,0],[50,[5,6,3,7],[6,2,3,4],[1],647,15,0,0,0],["totals",103,51,43595,49,1450,12,304]];
const actual=receipt(rows(longPrimary));
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
