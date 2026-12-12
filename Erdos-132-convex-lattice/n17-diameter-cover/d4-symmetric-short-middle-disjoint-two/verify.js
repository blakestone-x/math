"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull})",{console:{log(){}}});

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
 for(let i=0;i<4;i++){
  if(P0[i]>=5)all[P0[i]]=P.lp[i];
  if(Q0[i]>=5){if(all[Q0[i]]&&!meets(all[Q0[i]],Q.lp[i]))return 0;all[Q0[i]]=all[Q0[i]]?con(all[Q0[i]],Q.lp[i]):Q.lp[i];}
 }
 if(row.order.some((t,i)=>i&&all[t][1]<=all[row.order[i-1]][0]))return 0;
 if(all.every(l=>!meets(l,pr))&&all.every(l=>!meets(l,qr))&&!meets(pr,qr))return 0;
 return {z,pp,qq,pal:all,pr,qr};
}
function d4row(row,dep,target=null){
 const [U,V]=PhaseRoot(row.P[3]===4||row.Q[3]===4);
 const todo=[[U,V,0]], left=[];let tests=0,maxDepth=0;
 while(todo.length){
  const [u,v,k]=todo.pop();tests++;maxDepth=Math.max(maxDepth,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(target&&inside(u,target[0])&&inside(v,target[1])){left.push([u,v,w===3]);continue;}
  if(k>=dep)throw ["no cover",row,k,num(u),num(v),w===3];
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [tests,left,maxDepth];
}

const LP=1000000;
const Eh=ratI(1,1000), Eh2=sq(Eh);
const EGEN=[
 [275125,126409],[166602,-252818],[275125,-126409],
 [550251,0],[358426,-417500],[825376,126409],
 [716853,-252818],[633552,-291091],[633552,291091]
].map(p=>p.map(x=>shrink(ratI(x,LP),Eh)));
function twoRevealPool(row,R){
 const w=d4reduce(row,...R);
 if(!w||w===3)throw Error("surviving hull invalid");
 const {z,pp,qq,pal}=w, ref=[[K(0),K(0)],...z.ref,pp,qq];
 const FR=ref.map((p,i)=>ref.map(q=>ds(p,q)));
 const bands=pal.map(r=>shrink(r,ratI(1,250)));
 if(bands.some((u,i)=>bands.slice(i+1).some(v=>meets(u,v)))||bands.some(u=>u[0]<=Eh2[1]))throw "palette separation";
 const fpos=ratI(1,1000),fnear=ratI(1,100);
 if(pal.some(a=>a[0]<=fpos[1]))throw "tiny measured label";
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++){
  if(FR[i][j][0]<=fnear[1])throw "small support gap";
  let b=FR[i][j];
  if(!bands.some(v=>inside(shrink(b,times(Eh,2)),v)))throw ["support band",i,j,num(b)];
 }
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)for(let k=j+1;k<7;k++){
  const a=sq(area(minus(ref[j],ref[i]),minus(ref[k],ref[i])));
  if(a[0]<=max(...[FR[i][j],FR[j][k],FR[i][k]].map(r=>mul(r,Eh2)[1])))throw "reference altitude";
 }
 const emit=[0,0,0],hit=EGEN.map(()=>0),nears=ref.map(()=>0);
 for(let i=0;i<EGEN.length;i++){
  const M=EGEN[i];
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
  const n=d.findIndex(r=>r[1]<Eh2[0]);
  if(n>=0){emit[1]++;nears[n]++;return;}
  const k=EGEN.findIndex(M=>p.every((x,i)=>inside(x,M[i])));
  if(k<0)throw ["unresolved outside",p.map(num),d.map(num)];
  emit[2]++;hit[k]++;
 }
 for(let i=1;i<=4;i++)for(let j=i+1;j<=4;j++){
  const l=bis(ref[i],ref[j]);
  for(const a of pal)for(const b of pal)for(const p of lc([l[0],add(l[1],sub(a,b))],ref[i],a))test(p);
 }
 return {emit,nears,hit,maxExtra:EGEN.length};
}

function receipt(){
 const out=[];
 const rows=check(2).out;
 const selected=rows.map((r,i)=>[i,r]).filter(([i,r])=>![5,6].some(t=>r.P.includes(t)&&r.Q.includes(t)));
 if(selected.length!==14)throw Error("disjoint-profile count");
 const target=band(21873780n,6345891n,14n);
 const rct=Array.from({length:3},()=>[0,0,0]);
 for(const r of rows){
  const symmetric=r.P.every((v,i)=>v===r.Q[i]);
  if(symmetric&&[1,2,3].some(i=>r.order.indexOf(r.P[i])<=r.order.indexOf(i)))continue;
  const nc=+(r.P[3]===4)+ +(r.Q[3]===4), shared=[5,6].filter(t=>r.P.includes(t)&&r.Q.includes(t)).length;
  rct[nc][shared]++;
 }
 out.push(["rows by contacts and number of shared novel labels, after reflected guard",rct]);
 for(const [i,r] of selected){
  const [tests,L,depth]=d4row(r,58,i===122?target:null);
  out.push(["phase",i,r.P,r.Q,tests,L.length,depth]);
  if(i===122){
   if(!L.length||L.some(E=>E[2]))throw Error("missing or unresolved target hull");
   const H=L.reduce((H,E)=>H?[hull(H[0],E[0]),hull(H[1],E[1])]:[E[0],E[1]],null);
   out.push(["sole branch hull at scale 2^55",H.map(x=>x.map(String))]);
   out.push(["seven-reference extension",twoRevealPool(r,H)]);
  }else if(L.length)throw Error("unexpected retained phase");
 }
 return out;
}
const expected=[["rows by contacts and number of shared novel labels, after reflected guard",[[4,17,13],[8,31,13],[2,12,15]]],["phase",10,[5,0,1,2],[0,1,6,2],31,0,5],["phase",13,[5,0,1,2],[1,2,6,3],55,0,6],["phase",14,[5,0,1,2],[1,2,6,4],59,0,6],["phase",15,[5,0,1,2],[2,6,3,4],65,0,6],["phase",30,[0,5,1,2],[1,2,6,3],53,0,7],["phase",32,[0,5,1,2],[1,2,6,4],53,0,6],["phase",33,[0,5,1,2],[2,6,3,4],59,0,6],["phase",50,[0,1,5,2],[1,2,6,3],53,0,7],["phase",54,[0,1,5,2],[1,2,6,4],53,0,6],["phase",57,[0,1,5,2],[2,6,3,4],59,0,6],["phase",109,[1,2,5,3],[2,6,3,4],205,0,9],["phase",111,[1,2,6,3],[2,5,3,4],151,0,9],["phase",120,[1,2,5,4],[2,6,3,4],281,0,11],["phase",122,[1,2,6,4],[2,5,3,4],1491,4,43],["sole branch hull at scale 2^55",[["7880855892525056","7880863945588736"],["2286344235646976","2286352825581568"]]],["seven-reference extension",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))
 throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
