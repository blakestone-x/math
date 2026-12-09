"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,E2}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,E2})",{console:{log(){}}});

const SX2=ratI(1,12), LMX=ratI(9,32), VMAX=ratI(1,8);
const PhaseRoot=(contacts)=>[[contacts?S/8n:SX2[0],LMX[1]],[0n,VMAX[1]]];
function d4state(u,v){
 const vc=sq(v);
 if(!pos(sub(mul(u,sub(K(1),times(vc,3))),sub(times(v,3),mul(v,vc)))))return;
 const T=SIN(u),C=COS(u),s=SIN(v),c=COS(v);
 if(T[0]*2n>=S)return;
 return {ref:[[C,neg(T)],[c,neg(s)],[c,s],[C,T]],pal:[times(sq(s),4),times(sub(K(1),add(mul(C,c),mul(T,s))),2),
      times(sub(K(1),sub(mul(C,c),mul(T,s))),2),times(sq(T),4),K(1)],T,C,s,c};
}
function AT(I){
 let ans=K(0), p=I, Q=sq(I);
 for(let i=0;i<8;i++){let v=div(p,K(2*i+1));ans=add(ans,i%2?neg(v):v);p=mul(p,Q);}
 return [ans[0],add(ans,div(p,K(17)))[1]];
}
function d4reduce(row,u,v){
 const z=d4state(u,v);
 if(!z)return 0;
 const {ref,pal}=z;
 const [P0,Q0]=[row.P,row.Q];
 const bb=AT(v), delta=sub(AT(u),bb), iw=delta[0]>0n?div(times(bb,2),delta):[0n,S];
 const symmetrical=P0.every((t,i)=>t===Q0[i]);
 if(symmetrical&&[1,2,3].some(i=>row.order.indexOf(P0[i])<=row.order.indexOf(i)))return 0;
 const bs=row.Bs.filter(([sg,range])=>{const a=range.match(/-?\d+\/\d+/g).map(x=>ratI(...x.split("/").map(Number)));return a.length===1?meets(iw,a[0]):(iw[1]>=a[0][0]&&iw[0]<=a[1][1]);});
 if(!bs.length)return 0;
 const rec=L=>{
  const known=L.map((j,i)=>j<5?i:-1).filter(j=>j>=0);
  const i=known[0], j=known.at(-1), U=plus(ref[i],ref[j]), V=minus(ref[j],ref[i]);
  const uu=sqrt(dot(U,U)), vv=sqrt(dot(V,V));
  if(abs(sub(pal[L[i]],pal[L[j]]))[0]>times(vv,2)[1])return 0;
  if(uu[0]<=0n||vv[0]<=0n)return 3;
  const uuInv=div(K(1),uu),vvInv=div(K(1),vv);
  const M=vscale(U,uuInv),N=vscale(V,vvInv);
  const t=div(sub(pal[L[i]],pal[L[j]]),times(vv,2));
  const h=sqrt(sub(pal[L[i]],sq(sub(t,dot(ref[i],N)))));
  if(!h)return 0;
  const p=plus(vscale(M,sub(dot(ref[i],M),h)),vscale(N,t));
  const lp=ref.map(A=>ds(p,A));
  const rad=ds(p,[K(0),K(0)]);
  if(lp.some((r,k)=>r[0]>S||L[k]<5&&!meets(r,pal[L[k]])))return 0;
  if(rad[0]>=S||p[0][1]<=0n||p[1][0]>=0n)return 0;
  if(area(ref[0],p)[0]>=0n||lp.some((r,i)=>i&&r[1]<=lp[i-1][0]))return 0;
  return {p,lp};
 };
 let P,Q;
 if(symmetrical){
  const k=P0.indexOf(P0.find(t=>t<5));
  const w=sqrt(sub(pal[P0[k]],sq(add(ratI(1,2),ref[k][1]))));if(!w)return 0;
  const p=[sub(ref[k][0],w),ratI(-1,2)];
  const lp=ref.map(A=>ds(p,A));
  if(lp.some((r,j)=>r[0]>S||P0[j]<5&&!meets(r,pal[P0[j]])))return 0;
  if(!pos(sub(C,p[0]))||!pos(p[0])||dot(p,p)[0]>=S)return 0;
  P=Q={p,lp};
 }else {P=rec(P0);Q=rec(Q0);}
 if(!P||!Q)return 0;if(P===3||Q===3)return 3;
 const pp=P.p,qq=[Q.p[0],neg(Q.p[1])];
 if(!meets(ds(pp,qq),K(1)))return 0;
 const pr=dot(pp,pp),qr=dot(qq,qq);
 if(!bs.some(([sg,range])=>sg?pos(times(sub(pr,qr),sg)):meets(pr,qr)))return 0;
 const all=pal.slice();
 for(const [L,d] of [[P0,P.lp],[Q0,Q.lp]])for(let i=0;i<4;i++)if(L[i]>=5){
  const j=L[i];if(all[j]&&!meets(all[j],d[i]))return 0;all[j]=all[j]?con(all[j],d[i]):d[i];
 }
 if(row.order.some((t,i)=>i&&all[t][1]<=all[row.order[i-1]][0]))return 0;
 if([pr,qr].some(r=>all.every(l=>!meets(l,r))))return 0;
 return {z,pp,qq,pal:all,pr,qr};
}

function possibleEndLeaf(w,row,side){
 const {z,pp,qq,pal}=w;
 const Q=side?[pp[0],neg(pp[1])]:qq, P=side?[qq[0],neg(qq[1])]:pp, T=side?row.P:row.Q;
 const R=[[K(0),K(0)],...z.ref,P,Q], A0=R[1], order=row.order;
 for(let j=2;j<=4;j++){
  const V=minus(R[j],A0), m=z.pal[j-1];
  if(m[0]<=0n)return true;
  for(const t of order.slice(0,-1)){
   if(order.indexOf(t)<=order.indexOf(T[4-j]))continue;
   const a=div(sub(add(K(1),m),pal[t]),times(m,2)),
         b=sqrt(sub(div(K(1),m),sq(a)));
   if(!b)continue;
   const x=plus(plus(A0,vscale(V,a)),vscale([neg(V[1]),V[0]],b));
   if(!pos(x[0])||!pos(x[1])||!pos(sub(Q[0],x[0]))||!pos(sub(Q[1],x[1]))||!pos(area(R[4],x)))continue;
   const D=R.map(p=>ds(x,p)); D[1]=K(1);D[j]=pal[t];
   if(D[0][0]>=S||D.some(r=>r[0]>S||pal.every(z=>!meets(r,z))))continue;
   // RQ is forced to b, both orientated inner levels at Q are consecutive, and Y_Q > ell_g.
   if(pal.every((q,k)=>k===0||!meets(q,D[6]))&&Q[1][0]>0n&&sq(Q[1])[0]>z.pal[2][1]&&
      order.indexOf(T[2])===order.indexOf(T[1])+1)continue;
   return true;
  }
 }
 return false;
}
const H22={
 727:band(22994985n,4803033n,5n),
 1267:band(21873780n,6345891n,14n),
 1509:band(21873780n,6345891n,14n),
 1511:band(21136826n,3494519n,5n),
 1661:band(17923907n,4707842n,5n)
};
function cover22(i,row){
 const [U,V]=PhaseRoot(true);
 const todo=[[U,V,0]];let n=0,d=0,c=0,h=0;
 const target=H22[i];
 while(todo.length){
  const [u,v,k]=todo.pop();n++;d=Math.max(d,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(w!==3&&i===1503&&!possibleEndLeaf(w,row,false)&&!possibleEndLeaf(w,row,true)){c++;continue;}
  if(target&&inside(u,target[0])&&inside(v,target[1])){h++;continue;}
  if(k>=56)throw Error('uncovered double-contact phase: '+JSON.stringify([i,u.map(String),v.map(String)]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d,c,h];
}
const G3_OUT=[[275125,126409],[166602,-252818],[275125,-126409],
 [550251,0],[358426,-417500],[825376,126409],
 [716853,-252818],[633552,-291091],[633552,291091]
].map(p=>p.map(x=>shrink(ratI(x,1000000),E)));
function refs(w,reverse=false){
 const {z,pp,qq}=w;
 const L=[[K(0),K(0)],...z.ref,pp,qq];
 return reverse?L.map(([x,y])=>[x,neg(y)]):L;
}
function sevenPool({ref,all:pal},OUT){
 const FR=ref.map((p,i)=>ref.map(q=>ds(p,q)));
 const bands=pal.map(r=>shrink(r,ratI(1,250)));
 if(bands.some((u,i)=>bands.slice(i+1).some(v=>meets(u,v)))||bands.some(u=>u[0]<=E2[1]))throw "palette separation";
 const fpos=ratI(1,1000),fnear=ratI(1,1000);
 if(pal.some(a=>a[0]<=fpos[1]))throw 'tiny measured label';
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++){
  if(FR[i][j][0]<=fnear[1])throw "small support gap";
  let b=FR[i][j];
  if(!bands.some(v=>inside(shrink(b,times(E,2)),v)))throw ["support band",i,j,num(b)];
 }
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)for(let k=j+1;k<7;k++){
  const a=sq(area(minus(ref[j],ref[i]),minus(ref[k],ref[i])));
  if(a[0]<=max(...[FR[i][j],FR[j][k],FR[i][k]].map(r=>mul(r,E2)[1])))throw "reference altitude";
 }
 const emit=[0,0,0],hit=OUT.map(()=>0),nears=ref.map(()=>0);
 for(let i=0;i<OUT.length;i++){
  const M=OUT[i];
  const size2=M.reduce((s,a)=>s+(a[1]-a[0])**2n,0n);
  if(size2>=fpos[0]*S)throw "wide cluster";
  // At most one candidate per cluster: all references genuinely far from it.
  const dm=ref.map(r=>ds(M,r));
  if(dm.some(r=>r[0]<=fpos[1]))throw "cluster near reference";
  // Two candidate distances squared to any fixed reference differ by at most twice their separation.
  // The square of that bound is <=4*size2/S^2.
  for(let i=0;i<pal.length;i++)for(let j=i+1;j<pal.length;j++){
   const gap=abs(sub(pal[i],pal[j]));
   if(gap[0]**2n<=4n*size2)throw "cluster cannot resolve measured levels";
  }
 }
 function test(p){
  emit[0]++;
  const d=ref.map(q=>ds(p,q));
  if(d.some(r=>r[0]>S))return;
  const fresh=d.filter(r=>pal.every(v=>!meets(r,v)));
  for(let i=0;i<fresh.length;i++)for(let j=i+1;j<fresh.length;j++)
   if(!meets(fresh[i],fresh[j]))return;
  const n=d.findIndex(r=>r[1]<E2[0]);
  if(n>=0){emit[1]++;nears[n]++;return;}
  const k=OUT.findIndex(M=>p.every((x,i)=>inside(x,M[i])));
  if(k<0)throw ["unresolved outside",p.map(num),d.map(num)];
  emit[2]++;hit[k]++;
 }
 for(let i=1;i<=4;i++)for(let j=i+1;j<=4;j++){
  const l=bis(ref[i],ref[j]);
  for(const a of pal)for(const b of pal)for(const p of lc([l[0],add(l[1],sub(a,b))],ref[i],a))test(p);
 }
 return {emit,nears,hit,maxExtra:OUT.length};
}


const X727=[359314,-404706].map(x=>shrink(ratI(x,1000000),E));
function fullPool22(w,allow){
 const pal=w.pal, ref=refs(w);let n=0,k=0;
 if(pal.some(a=>a[0]<=ratI(1,1000)[1]))throw Error("unexpected tiny measured label");
 if(allow&&X727.reduce((s,a)=>s+(a[1]-a[0])**2n,0n)>=S*S/1000n)throw Error("wide output box");
 for(let i=1;i<=4;i++)for(let j=i+1;j<=4;j++){
  const l=bis(ref[i],ref[j]);
  for(const a of pal)for(const b of pal)for(const p of lc([l[0],add(l[1],sub(a,b))],ref[i],a)){
   n++;
   if(ref.some(Q=>{const r=ds(p,Q);return r[0]>S||pal.every(a=>!meets(a,r));}))continue;
   if(!allow||!p.every((x,i)=>inside(x,X727[i])))throw Error("unresolved fully measured double-contact candidate "+JSON.stringify(p.map(num)));
   k++;
  }
 }
 return [n,k,allow?1:0];
}
function pool22(i,row){
 const H=H22[i],w=d4reduce(row,...H);
 if(!w||w===3)throw Error("missing two+two hull");
 if(i!==1267&&i!==1509)return ["all eight",fullPool22(w,i===727)];
 const pal=w.pal.filter((v,j)=>j!==5);
 return ["stable seven",sevenPool({ref:refs(w),all:pal},G3_OUT)];
}

function receipt(){
 const rows=check(3).out;
 const sel=rows.map((r,i)=>[i,r]).filter(([i,r])=>[5,6,7].filter(t=>r.P.includes(t)&&r.Q.includes(t)).length===1&&
   r.P.filter(t=>t>=5).length===2&&r.Q.filter(t=>t>=5).length===2&&r.P[3]===4&&r.Q[3]===4);
 if(sel.length!==56)throw Error("wrong 2+2 sector size");
 const out=[],sum=[0,0,0,0,0];
 for(const [i,r] of sel){
  const [n,d,c,h]=cover22(i,r);
  const k=[i,n,d,c,h];if(h){sum[4]++;k.push(pool22(i,r));}out.push(k);
  sum[0]+=n;sum[1]=Math.max(sum[1],d);sum[2]+=c;sum[3]+=h;
 }
 out.push(["totals",sel.length,...sum]);return out;
}
const expected=[[659,313,14,0,0],[726,603,16,0,0],[727,2987,49,0,5,["all eight",[502,6,1]]],[729,457,15,0,0],[731,429,15,0,0],[750,229,13,0,0],[751,489,17,0,0],[993,267,13,0,0],[994,269,13,0,0],[995,381,14,0,0],[996,359,14,0,0],[1000,321,14,0,0],[1251,405,15,0,0],[1252,237,11,0,0],[1254,263,13,0,0],[1255,801,19,0,0],[1257,399,14,0,0],[1258,281,17,0,0],[1260,369,15,0,0],[1261,185,11,0,0],[1263,335,13,0,0],[1264,295,11,0,0],[1266,241,11,0,0],[1267,2825,49,0,4,["stable seven",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1269,379,14,0,0],[1273,453,14,0,0],[1274,303,13,0,0],[1276,273,12,0,0],[1278,381,15,0,0],[1364,233,12,0,0],[1365,343,15,0,0],[1367,265,11,0,0],[1368,229,12,0,0],[1370,227,13,0,0],[1371,321,13,0,0],[1372,731,16,0,0],[1503,841,15,34,0],[1506,739,15,0,0],[1507,353,11,0,0],[1509,3207,49,0,6,["stable seven",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1510,735,15,0,0],[1511,5735,51,0,15,["all eight",[520,0,0]]],[1513,245,11,0,0],[1514,195,11,0,0],[1515,245,11,0,0],[1516,245,11,0,0],[1517,645,15,0,0],[1609,383,12,0,0],[1611,501,17,0,0],[1612,377,12,0,0],[1614,265,11,0,0],[1615,187,11,0,0],[1619,491,13,0,0],[1659,309,11,0,0],[1661,1533,48,0,3,["all eight",[464,0,0]]],[1662,691,17,0,0],["totals",56,35800,51,34,33,5]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
