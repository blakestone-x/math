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
 const mirror=row.P.filter(t=>t>=5).length===3;
 const P0=mirror?row.Q:row.P,Q0=mirror?row.P:row.Q;
 const bb=AT(v), delta=sub(AT(u),bb), iw=delta[0]>0n?div(times(bb,2),delta):[0n,S];
 const symmetrical=P0.every((t,i)=>t===Q0[i]);
 if(symmetrical&&[1,2,3].some(i=>row.order.indexOf(P0[i])<=row.order.indexOf(i)))return 0;
 const bs=row.Bs.map(([sg,A])=>[mirror?-sg:sg,A]).filter(([sg,range])=>{const a=range.match(/-?\d+\/\d+/g).map(x=>ratI(...x.split("/").map(Number)));return a.length===1?meets(iw,a[0]):(iw[1]>=a[0][0]&&iw[0]<=a[1][1]);});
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
 const P=rec(P0);if(!P)return 0;if(P===3)return 3;
 const pp=P.p, V=minus(pp,ref[0]), M=vscale(plus(pp,ref[0]),ratI(1,2)),
       m=ds(pp,ref[0]);
 if(m[0]<=0n)return 3;
 // The upper root has the -V^perp sign since V_x=P_x-C<0 and the contact
 // circle centers (P,A0) both have negative ordinate.
 const w=sqrt(sub(div(K(1),m),ratI(1,4)));if(!w)return 0;
 const qq=minus(M,vscale([neg(V[1]),V[0]],w));
 if(qq[0][1]<=0n||qq[1][1]<=0n||area(ref[3],qq)[1]<=0n)return 0;
 const qqRef=[qq[0],neg(qq[1])],lp=ref.map(X=>ds(qqRef,X));
 if(lp.some((r,k)=>r[0]>S||Q0[k]<5&&!meets(r,pal[Q0[k]])))return 0;
 if(lp.some((r,i)=>i&&r[1]<=lp[i-1][0]))return 0;
 const Q={p:qqRef,lp};
 const pr=dot(pp,pp),qr=dot(qq,qq);if(qr[0]>=S)return 0;
 if(!bs.some(([sg,range])=>sg?pos(times(sub(pr,qr),sg)):meets(pr,qr)))return 0;
 const all=pal.slice();
 for(const [L,d] of [[P0,P.lp],[Q0,Q.lp]])for(let i=0;i<4;i++)if(L[i]>=5){
  const j=L[i];if(all[j]&&!meets(all[j],d[i]))return 0;all[j]=all[j]?con(all[j],d[i]):d[i];
 }
 if(row.order.some((t,i)=>i&&all[t][1]<=all[row.order[i-1]][0]))return 0;
 if([pr,qr].some(r=>all.every(l=>!meets(l,r))))return 0;
 return {z,pp,qq,pal:all,pr,qr};
}
function cover(row){
 const [U,V]=PhaseRoot(row.P[3]===4||row.Q[3]===4);
 const todo=[[U,V,0]];let n=0,d=0;
 while(todo.length){
  const [u,v,k]=todo.pop();n++;d=Math.max(d,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(k>=44)throw Error('uncovered one-plus-three phase cell: '+JSON.stringify([row.P,row.Q,u.map(String),v.map(String)]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d];
}

function receipt(){
 const rows=check(3).out;
 const sel=rows.map((r,i)=>[i,r]).filter(([i,r])=>[5,6,7].filter(t=>r.P.includes(t)&&r.Q.includes(t)).length===1&&
   Math.min(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===1&&
   Math.max(r.P.filter(t=>t>=5).length,r.Q.filter(t=>t>=5).length)===3&&r.P[3]===4&&r.Q[3]===4);
 if(sel.length!==14)throw Error("wrong one-plus-three sector size");
 const out=[];let n=0,d=0;
 for(const [i,r] of sel){
  const [a,b]=cover(r);
  out.push([i,r.P,r.Q,a,b]);n+=a;d=Math.max(d,b);
 }
 out.push(["totals",sel.length,n,d]);return out;
}
const expected=[[340,[5,6,7,4],[2,7,3,4],375,14],[658,[5,6,7,4],[2,7,3,4],497,13],[733,[5,6,7,4],[2,7,3,4],645,13],[999,[5,6,7,4],[2,7,3,4],537,13],[1270,[1,2,6,4],[5,6,7,4],839,17],[1280,[5,6,7,4],[2,7,3,4],929,13],[1369,[1,2,6,4],[5,6,7,4],789,17],[1497,[1,2,5,4],[5,6,7,4],667,15],[1500,[1,2,6,4],[5,6,7,4],1085,17],[1604,[1,2,5,4],[5,6,7,4],809,17],[1607,[1,2,6,4],[5,6,7,4],1109,17],[1616,[2,5,3,4],[5,6,7,4],673,14],[1655,[1,2,5,4],[5,6,7,4],1153,21],[1657,[2,5,3,4],[5,6,7,4],1075,17],["totals",14,11182,21]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
