"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,zero}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,zero})",{console:{log(){}}});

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
 if(all.every(l=>!meets(l,pr))&&all.every(l=>!meets(l,qr))&&!meets(pr,qr))return 0;
 return {z,pp,qq,pal:all,pr,qr};
}

function certifyThreeBands(){
 const bd=[12061n,46791n,100000n].map(x=>[x-100n,x+100n]);
 const mulP=(a,b)=>{const q=a.flatMap(x=>b.map(y=>x*y));return [q.reduce((x,y)=>x<y?x:y),q.reduce((x,y)=>x>y?x:y)];};
 const sqP=a=>{const q=abs(a);return [q[0]**2n,q[1]**2n];};
 const dbl=a=>a.map(x=>2n*x);
 const tri=(a,b,c,d,e,f)=>{
  const [x,y,z]=[a,b,c].map(dbl),u=sub(add(a,b),d),v=sub(add(a,c),e),w=sub(add(b,c),f);
  return sub(sub(sub(add(mulP(mulP(x,y),z),dbl(mulP(mulP(u,v),w))),mulP(x,sqP(w))),mulP(y,sqP(v))),mulP(z,sqP(u)));
 };
 const cube=(n)=>Array.from({length:3**n},(_,i)=>Array.from({length:n},(_,k)=>Math.floor(i/3**k)%3));
 const keep=new Set();
 for(const r of cube(6))if(zero(tri(...r.map(x=>bd[x]))))keep.add(r.join(""));
 const E=Array.from({length:6},()=>Array(6)), tot=[0,0,0,0,0,0,0];
 function dfs(k){
  if(k===6){tot[6]++;return;}
  for(const z of cube(k)){
   let pass=true;
   for(let i=0;i<k;i++)for(let j=i+1;j<k;j++)for(let l=j+1;l<k;l++)
    if(!keep.has([E[i][j],E[i][l],z[i],E[j][l],z[j],z[l]].join("")))pass=false;
   if(!pass)continue;
   for(let i=0;i<k;i++)E[i][k]=z[i];
   tot[k+1]++;
   dfs(k+1);
  }
 }
 for(let a=0;a<3;a++)for(let b=a;b<3;b++)for(let c=b;c<3;c++){
  E[0][1]=a;E[0][2]=b;E[1][2]=c;tot[3]++;dfs(3);
 }
 if(keep.size!==127||tot[6])throw Error("three-band Gram certificate failed");
 return [keep.size,tot.slice(3)];
}
const R3=[12061,46791,100000].map(m=>[ratI(m-100,100000)[0],ratI(m+100,100000)[1]]);
function boundaryThreeBand(row,z){
 const p=row.P;
 if(!(p[0]===0&&p[3]===6&&p.slice(1,3).includes(5)))return false;
 const {pal,s}=z;
 const ell=times(s,2);
 if(ell[1]>=ratI(1,10000)[0])return false;
 const r=times(ell,2);
 // PA0 = ell_b. PA1 or PA2 gives novel 1, PA3 gives novel 2.
 // These squares differ from the corresponding A0 chord squares by <=2 ell_b.
 if(!inside(shrink(pal[1],r),R3[0])||!inside(shrink(pal[2],r),R3[0])||
    !inside(shrink(pal[3],r),R3[1]))return false;
 if(sq(sub(K(1),ell))[0]<R3[2][0])return false;
 return true;
}
function coverAsymmetric(row){
 const [U,V]=PhaseRoot(row.P[3]===4||row.Q[3]===4);
 const todo=[[U,V,0]];let tests=0,maxDepth=0,gates=0;
 while(todo.length){
  const [u,v,k]=todo.pop();tests++;maxDepth=Math.max(maxDepth,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(w!==3&&boundaryThreeBand(row,w.z)){gates++;continue;}
  if(k>=56)throw Error("uncovered shared asymmetric phase cell: "+JSON.stringify([row,u.map(String),v.map(String),w===3]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [tests,maxDepth,gates];
}

function receipt(){
 const rows=check(2).out;
 const R=rows.map((r,i)=>[i,r]).filter(([i,r])=>[5,6].some(t=>r.P.includes(t)&&r.Q.includes(t))&&r.P.some((t,i)=>t!==r.Q[i]));
 if(R.length!==88)throw Error("shared asymmetric profile count");
 const O=[["Gram",certifyThreeBands()]], sums=[0,0,0];
 for(const [i,r] of R){
  const p=coverAsymmetric(r);
  O.push([i,...p]);sums[0]+=p[0];sums[1]=Math.max(sums[1],p[1]);sums[2]+=p[2];
 }
 O.push(["totals",R.length,...sums]);
 return O;
}
const expected=[["Gram",[127,[10,41,57,0]]],[1,45,6,0],[4,35,5,0],[6,31,5,0],[9,63,7,0],[17,143,10,0],[18,125,10,0],[20,15,4,0],[22,75,7,0],[25,29,5,0],[26,37,5,0],[29,61,7,0],[31,51,6,0],[35,213,9,0],[36,147,9,0],[37,149,9,0],[38,137,9,0],[41,269,13,0],[43,53,6,0],[44,29,5,0],[47,49,6,0],[48,51,7,0],[49,53,7,0],[51,61,7,0],[52,47,6,0],[53,53,6,0],[55,51,6,0],[56,53,6,0],[59,195,9,0],[60,211,9,0],[61,223,9,0],[62,341,10,0],[63,253,11,0],[64,271,10,0],[65,285,10,0],[66,2115,33,9],[67,1915,31,18],[69,183,9,0],[70,273,11,0],[71,2585,33,10],[72,969,31,7],[74,183,9,0],[75,137,9,0],[77,137,9,0],[78,217,10,0],[79,223,11,0],[80,373,13,0],[81,207,9,0],[83,165,9,0],[84,411,13,0],[85,205,14,0],[87,345,11,0],[88,235,10,0],[89,391,15,0],[91,317,14,0],[92,245,13,0],[94,345,13,0],[95,265,11,0],[96,331,13,0],[98,261,13,0],[101,245,9,0],[102,415,13,0],[103,287,11,0],[104,259,11,0],[105,303,11,0],[106,129,9,0],[107,315,13,0],[108,219,9,0],[110,287,11,0],[112,185,12,0],[114,217,9,0],[116,157,9,0],[117,189,11,0],[118,129,9,0],[119,291,11,0],[121,237,11,0],[123,393,14,0],[125,383,12,0],[126,877,16,0],[128,245,11,0],[130,171,9,0],[131,209,11,0],[133,1145,15,0],[134,565,15,0],[135,1127,14,0],[137,391,13,0],[138,261,11,0],[139,317,13,0],[140,269,11,0],["totals",88,27154,33,44]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))
 throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
