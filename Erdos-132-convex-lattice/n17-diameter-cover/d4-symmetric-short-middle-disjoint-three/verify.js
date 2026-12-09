"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,E2,zero}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,E2,zero})",{console:{log(){}}});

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

const B3=[12061,46791,100000].map(m=>[ratI(m-100,100000)[0],ratI(m+100,100000)[1]]);
function collapse3(row,w){
 const p=row.P,q=row.Q, f=w.pal;
 if(f[0][1]>=ratI(1,100000000)[0])return false;
 if(![1,2].every(j=>inside(f[j],B3[0]))||!inside(f[3],B3[1]))return false;
 if(p[0]===0){
  if(![5,6,7].every(j=>inside(f[j],B3[0])||inside(f[j],B3[1])))return false;
  return true;
 }
 if(p.join(",")==="5,2,6,3"&&q.join(",")==="2,7,3,4"){
  if(f[5][1]>=ratI(1,1000000)[0]||!inside(f[6],B3[0])||!inside(f[7],B3[1]))return false;
  // This equal-radius profile's near square has ell_n1>2 ell_b analytically,
  // using sin(a)>1/3, positive t=3a/2+b/2<pi/6 from the far-unit relation.
  const sinA2=mul(f[1],sub(K(1),div(f[1],K(4))));
  if(sinA2[0]<=ratI(1,9)[1])return false;
  return true;
 }
 return false;
}
function coverK3(row,maxdep, target=null){
 const [U,V]=PhaseRoot(row.P[3]===4||row.Q[3]===4);
 const todo=[[U,V,0]];let n=0,d=0,c=0,hit=0;
 while(todo.length){
  const [u,v,k]=todo.pop();n++;d=Math.max(d,k);
  const w=d4reduce(row,u,v);
  if(!w)continue;
  if(w!==3&&collapse3(row,w)){c++;continue;}
  if(target&&inside(u,target[0])&&inside(v,target[1])){hit++;continue;}
  if(k>=maxdep)throw Error('uncovered disjoint three-reveal phase: '+JSON.stringify([row.P,row.Q,u.map(String),v.map(String)]));
  if(u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [n,d,c,hit];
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


const G3=[730,1268,1272,1277,1499,1502,1508,1555,1587,1606];
const G3_B=band(21873780n,6345891n,14n);
const G3_H={
 1618:band(19573569n,2412338n,4n),
 1656:band(20632241n,6519457n,4n),
 1658:band(18704563n,1207986n,4n)
};
const G3_OUT=[[275125,126409],[166602,-252818],[275125,-126409],
 [550251,0],[358426,-417500],[825376,126409],
 [716853,-252818],[633552,-291091],[633552,291091]
].map(p=>p.map(x=>shrink(ratI(x,1000000),E)));
function refs(w,reverse=false){
 const {z,pp,qq}=w;
 const L=[[K(0),K(0)],...z.ref,pp,qq];
 return reverse?L.map(([x,y])=>[x,neg(y)]):L;
}
function eightThree(w){
 const pal=w.pal, ref=refs(w);let n=0;
 for(let i=1;i<=4;i++)for(let j=i+1;j<=4;j++){
  const l=bis(ref[i],ref[j]);
  for(const a of pal)for(const b of pal)for(const p of lc([l[0],add(l[1],sub(a,b))],ref[i],a)){
   n++;
   if(ref.some(Q=>{const r=ds(p,Q);return r[0]>S||pal.every(a=>!meets(a,r));}))continue;
   throw Error("unresolved fully measured candidate "+JSON.stringify(p.map(num)));
  }
 }
 return n;
}
function k3Pool(i,row,H){
 const w=d4reduce(row,...H);
 if(!w||w===3)throw Error("missing octacolor completion hull");
 if(!G3.includes(i))return ["eight observed, no extra generators",eightThree(w)];
 const skip=[1499,1555,1587,1606].includes(i)?7:5;
 const pal=w.pal.filter((v,j)=>j!==skip);
 return ["seven retained, at most nine extras",sevenPool({ref:refs(w,i===1587),all:pal},G3_OUT)];
}

function receipt(){
 const rows=check(3).out;
 const sel=rows.map((r,i)=>[i,r]).filter(([i,r])=>![5,6,7].some(t=>r.P.includes(t)&&r.Q.includes(t)));
 if(sel.length!==270)throw Error("k3 disjoint profile count");
 const ct=[0,0,0];
 for(const [i,r] of sel)ct[+(r.P[3]===4)+ +(r.Q[3]===4)]++;
 const all=[["by contacts",ct],["three bands",certifyThreeBands()]], sums=[0,0,0,0];let pools=0;
 for(const [i,r] of sel){
  const B=G3.includes(i)?G3_B:G3_H[i], [n,d,c,h]=coverK3(r,57,B);
  const a=[i,n,d,c,h];if(h){pools++;a.push(k3Pool(i,r,B));}
  all.push(a);sums[0]+=n;sums[1]=Math.max(sums[1],d);sums[2]+=c;sums[3]+=h;
 }
 all.push(["totals",sel.length,...sums,pools]);return all;
}
const expected=[["by contacts",[110,134,26]],["three bands",[127,[10,41,57,0]]],[15,45,6,0,0],[17,45,6,0,0],[19,45,6,0,0],[33,43,6,0,0],[47,27,5,0,0],[54,43,6,0,0],[71,75,7,0,0],[75,41,5,0,0],[79,49,6,0,0],[80,43,5,0,0],[81,47,6,0,0],[82,145,9,0,0],[83,153,10,0,0],[84,171,9,0,0],[101,21,4,0,0],[105,31,5,0,0],[108,21,4,0,0],[111,31,5,0,0],[113,25,4,0,0],[126,21,4,0,0],[138,31,5,0,0],[143,35,5,0,0],[144,31,5,0,0],[145,41,5,0,0],[150,75,7,0,0],[157,35,5,0,0],[159,29,4,0,0],[160,31,5,0,0],[164,59,6,0,0],[166,63,6,0,0],[167,69,6,0,0],[175,67,6,0,0],[176,57,6,0,0],[177,45,6,0,0],[181,149,9,0,0],[183,157,10,0,0],[184,177,9,0,0],[193,45,6,0,0],[199,45,6,0,0],[202,63,6,0,0],[203,31,5,0,0],[204,39,5,0,0],[211,31,5,0,0],[230,115,8,0,0],[235,101,9,0,0],[238,113,9,0,0],[242,65,6,0,0],[243,55,6,0,0],[244,51,6,0,0],[245,55,6,0,0],[246,55,6,0,0],[247,67,6,0,0],[249,55,6,0,0],[250,59,6,0,0],[251,57,6,0,0],[252,59,6,0,0],[254,45,6,0,0],[270,55,6,0,0],[275,59,6,0,0],[278,65,6,0,0],[298,69,7,0,0],[303,75,7,0,0],[306,85,7,0,0],[341,91,8,0,0],[342,55,6,0,0],[343,55,6,0,0],[344,63,6,0,0],[345,65,6,0,0],[346,59,6,0,0],[348,143,10,0,0],[351,125,10,0,0],[354,135,10,0,0],[357,143,10,0,0],[360,125,10,0,0],[363,91,8,0,0],[364,79,7,0,0],[365,69,7,0,0],[366,67,6,0,0],[369,71,7,0,0],[379,15,4,0,0],[388,15,4,0,0],[405,15,4,0,0],[426,37,5,0,0],[429,37,5,0,0],[439,33,5,0,0],[442,19,4,0,0],[443,19,4,0,0],[448,53,7,0,0],[451,53,6,0,0],[452,59,6,0,0],[462,61,7,0,0],[463,51,6,0,0],[467,61,7,0,0],[468,51,6,0,0],[473,149,9,0,0],[476,159,10,0,0],[477,179,9,0,0],[486,29,5,0,0],[491,31,5,0,0],[499,29,5,0,0],[526,67,7,0,0],[532,79,7,0,0],[535,85,7,0,0],[536,57,6,0,0],[537,49,6,0,0],[538,51,7,0,0],[542,53,7,0,0],[543,53,7,0,0],[544,61,7,0,0],[545,47,6,0,0],[547,53,6,0,0],[548,51,6,0,0],[549,55,6,0,0],[568,53,7,0,0],[574,53,6,0,0],[577,59,6,0,0],[596,61,7,0,0],[598,51,6,0,0],[614,71,7,0,0],[620,79,7,0,0],[623,89,7,0,0],[662,83,7,0,0],[663,53,7,0,0],[664,55,7,0,0],[666,55,6,0,0],[667,59,6,0,0],[668,55,6,0,0],[673,147,9,0,0],[678,137,9,0,0],[681,561,29,5,0],[687,153,9,0,0],[692,137,9,0,0],[708,535,28,6,0],[711,135,9,0,0],[718,467,15,0,0],[720,433,14,0,0],[728,263,13,0,0],[730,961,43,0,3,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[736,83,7,0,0],[737,73,7,0,0],[738,63,7,0,0],[739,61,6,0,0],[752,63,7,0,0],[766,29,5,0,0],[772,29,5,0,0],[795,103,9,0,0],[804,121,9,0,0],[810,135,9,0,0],[812,49,6,0,0],[813,51,7,0,0],[815,53,7,0,0],[816,53,7,0,0],[819,61,7,0,0],[820,47,6,0,0],[821,53,6,0,0],[823,51,6,0,0],[824,55,6,0,0],[838,49,6,0,0],[839,51,7,0,0],[840,53,7,0,0],[841,53,7,0,0],[844,61,7,0,0],[845,47,6,0,0],[846,53,6,0,0],[848,51,6,0,0],[849,53,6,0,0],[866,53,7,0,0],[872,53,6,0,0],[878,59,6,0,0],[921,61,7,0,0],[928,65,7,0,0],[934,77,7,0,0],[1003,83,7,0,0],[1004,53,7,0,0],[1007,55,7,0,0],[1008,55,6,0,0],[1010,59,6,0,0],[1011,55,6,0,0],[1018,243,9,0,0],[1026,285,10,0,0],[1032,763,29,5,0],[1039,297,11,0,0],[1047,293,10,0,0],[1053,763,29,5,0],[1056,189,9,0,0],[1061,281,11,0,0],[1067,683,29,5,0],[1070,253,11,0,0],[1076,299,11,0,0],[1082,683,29,5,0],[1101,283,11,0,0],[1107,393,13,0,0],[1113,555,28,5,0],[1120,187,9,0,0],[1123,137,9,0,0],[1129,223,11,0,0],[1135,215,9,0,0],[1137,137,9,0,0],[1144,223,11,0,0],[1150,215,9,0,0],[1172,313,13,0,0],[1178,247,11,0,0],[1183,171,9,0,0],[1192,449,14,0,0],[1194,379,14,0,0],[1196,395,13,0,0],[1197,213,14,0,0],[1219,323,13,0,0],[1224,247,10,0,0],[1228,277,10,0,0],[1231,139,9,0,0],[1250,301,12,0,0],[1256,241,12,0,0],[1259,341,17,0,0],[1265,283,11,0,0],[1268,2347,47,0,4,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1271,323,13,0,0],[1272,1177,43,0,4,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1275,255,13,0,0],[1277,957,43,0,3,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1284,83,7,0,0],[1287,73,7,0,0],[1289,63,7,0,0],[1290,59,6,0,0],[1374,61,7,0,0],[1385,261,11,0,0],[1399,345,11,0,0],[1404,129,9,0,0],[1406,353,13,0,0],[1407,241,11,0,0],[1409,343,11,0,0],[1415,275,11,0,0],[1420,129,9,0,0],[1422,315,13,0,0],[1423,229,9,0,0],[1425,365,13,0,0],[1427,211,12,0,0],[1442,255,12,0,0],[1447,221,9,0,0],[1466,215,11,0,0],[1470,155,12,0,0],[1474,187,11,0,0],[1477,129,9,0,0],[1480,155,9,0,0],[1496,247,11,0,0],[1498,235,11,0,0],[1499,1059,43,0,3,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1501,373,14,0,0],[1502,1207,43,0,4,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1504,377,12,0,0],[1508,2499,47,0,6,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1531,449,11,0,0],[1533,285,11,0,0],[1535,329,13,0,0],[1542,475,14,0,0],[1547,245,11,0,0],[1549,173,9,0,0],[1551,329,13,0,0],[1555,1033,43,0,3,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1587,1269,43,0,4,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1591,403,13,0,0],[1603,241,11,0,0],[1605,223,12,0,0],[1606,1039,43,0,3,["seven retained, at most nine extras",{"emit":[428,30,28],"nears":[6,3,3,3,3,6,6],"hit":[3,3,3,1,6,3,3,3,3],"maxExtra":9}]],[1608,233,12,0,0],[1617,269,11,0,0],[1618,1641,49,0,6,["eight observed, no extra generators",480]],[1624,273,11,0,0],[1656,1383,47,0,6,["eight observed, no extra generators",532]],[1658,1417,49,0,4,["eight observed, no extra generators",452]],["totals",270,54012,49,36,53,13]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
