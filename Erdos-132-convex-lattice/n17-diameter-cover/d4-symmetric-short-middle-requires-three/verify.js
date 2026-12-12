"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,E2,GAP,QBOX,zero,ll}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,E,E2,GAP,QBOX,zero,ll})",{console:{log(){}}});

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

function reflectContact(z,row){
 const {ref,pal,T,C}=z;
 const a=ratI(1,2);
 const f=row.P[3]===4?sqrt(sub(K(1),sq(add(a,T)))):sqrt(sub(pal[row.P[0]],sq(sub(a,T))));if(!f)return null;
 const h=sub(C,f);if(h[1]<=0n)return null;
 const P=[h,ratI(-1,2)],Q=[h,ratI(1,2)],rho=dot(P,P);
 if(rho[0]>=S)return null;
 const all=pal.slice(),L=ref.map(A=>ds(P,A));
 for(let i=0;i<4;i++)if(row.P[i]<5&&!meets(L[i],pal[row.P[i]]))return null;
 else if(row.P[i]>=5)all[row.P[i]]=L[i];
 if(row.order.some((t,i)=>i&&all[t][1]<=all[row.order[i-1]][0]))return null;
 return {ref:[[K(0),K(0)],...ref,P,Q],all,h,rho};
}
function leavesTest(z,row){
 const w=reflectContact(z,row);if(!w)return 0;
 const {ref,all,rho}=w, U=ref[1], left=[];
 function good(x,j,t){
  if(!pos(x[0])||!pos(x[1])||x[1][0]>=S/2n)return false;
  const D=ref.map(r=>ds(x,r));D[1]=K(1);D[j]=all[t];
  // Angle outside beyond A3, radius less than one, and no second unit anchor contact.
  if(!pos(area(ref[4],x))||D[0][0]>=S||D.some(v=>v[0]>S))return false;
  const inner=[row.Q[1],row.Q[2]];
  if(row.P[3]===4&&z.pal[2][1]<S/4n&&!meets(D[2],D[6])&&
     [D[2],D[3]].every(d=>all.every((a,i)=>inner.includes(i)||!meets(a,d)))&&
     all.every((a,i)=>i===0||!meets(a,D[6])))return false;
  if(all.every(a=>!meets(a,rho))&&[D[0],D[5],D[6]].some(d=>all.every(a=>!meets(a,d))))return false;
  if(D.slice(1,5).filter(d=>all.every(a=>!meets(a,d))).length>=2)return false;
  const F=[rho,...D].filter(d=>all.every(a=>!meets(a,d)));
  for(let i=0;i<F.length;i++)for(let k=i+1;k<F.length;k++)if(!meets(F[i],F[k]))return false;
  return D;
 }
 for(let j=2;j<=4;j++){
  const V=minus(ref[j],U), m=z.pal[j-1]; // A0 A_j is indexed by angle a,g,d.
  if(m[0]<=0n)return 3;
  for(const t of row.order.slice(0,-1)){
   if(row.order.indexOf(t)<=row.order.indexOf(row.Q[4-j]))continue;
   let a=div(sub(add(K(1),m),all[t]),times(m,2)),b=sqrt(sub(div(K(1),m),sq(a)));
   if(!b)continue;
   const x=plus(plus(U,vscale(V,a)),vscale([neg(V[1]),V[0]],b));
   const D=good(x,j,t);
   if(D)left.push([j,t,x,D]);
  }
 }
 return left.length?{left,w}:0;
}

const TWO=[
 [ratI(262949,1000000)[0],ratI(272949,1000000)[1]],
 [ratI(995,1000)[0],ratI(1005,1000)[1]]
];
function nearAperture(row,z,w){
 if(![40,90].includes(row[0]))return false;
 if(z.T[0]<=ratI(499999,1000000)[1])return false;
 const {all,rho}=w;
 if(!inside(rho,TWO[1]))return false;
 if(row[0]===40){
  if(![1,2,6].every(j=>inside(all[j],TWO[0]))||!inside(all[3],TWO[1]))return false;
  if(max(all[0][1],all[5][1])>=ratI(1,10000)[0])return false;
 }else{
  if(![1,2,5,6].every(j=>inside(all[j],TWO[0]))||!inside(all[3],TWO[1]))return false;
  if(all[0][1]>=ratI(1,10000)[0])return false;
 }
 // Analytically rho<delta square for eta=1/2-T<10^-6, so the radial square
 // is the last label; no interval strict separation at the collapsed boundary is required.
 return true;
}
function inspectGiven(j,{ref,pal},QB=QBOX[j]){
 const F=ref.map((p,i)=>ref.map((q,k)=>i===k?K(0):ds(p,q)));
 const bands=pal.map(r=>shrink(r,GAP));
 if(bands.some((u,i)=>bands.slice(i+1).some(v=>meets(u,v)))||bands.some(u=>u[0]<=E2[1]))throw "overlapping palette bands";
 for(let i=0;i<7;i++){
  const B=F[i].map(r=>bands.findIndex(v=>inside(r,v))).filter(l=>l>=0);
  if(B.length!==6||bands.some((v,k)=>B.filter(l=>l===k).length>4))throw "reference band degree";
 }
 // Upper interval widths small enough that perturbing a point by E leaves every long reference incidence in its original band
 for(let i=0;i<7;i++)for(let k=i+1;k<7;k++){
  const z=F[i][k],I=BAND(z);
  if(!inside(shrink(z,times(E,2)),I))throw "near band margin";
 }
 function BAND(z){return bands.find(v=>inside(z,v));}
 let alt=0;
 for(let i=0;i<7;i++)for(let k=i+1;k<7;k++)for(let l=k+1;l<7;l++){
  const ar=sq(area(minus(ref[k],ref[i]),minus(ref[l],ref[i])));
  if(ar[0]<=max(...[F[i][k],F[i][l],F[k][l]].map(q=>mul(q,E2)[1])))throw "small reference altitude";
  alt++;
 }
 const ret=[0,0,0],cnt=[0,0,0], hits=QB.map(()=>0), refhits=Array(7).fill(0);
 function packing(x){
  x.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);let n=0,right=-1n;
  for(const a of x)if(a[0]>right){right=a[1];n++;}return n;
 }
 function test(p,c){
  cnt[c]++;
  const d=ref.map(q=>ds(p,q));
  if(d.some(r=>r[0]>S))return;
  const fresh=d.filter(r=>pal.every(v=>!meets(v,r)));
  if(packing(fresh.slice())>=3)return;
  ret[c]++;
  const u=d.findIndex(r=>r[1]<E2[0]);
  if(u>=0){refhits[u]++;return;}
  const k=QB.findIndex(M=>p.every((x,i)=>inside(x,M[i])));
  if(k<0||packing(fresh.filter(r=>r[0]>S/1000n))<2)throw ["unresolved pool",j,c,p.map(num),d.map(num),k];
  hits[k]++;
 }
 if(pal.some(r=>r[0]<S/1000n))throw "ordinary label too small";
 // Every accepted nonreference box has squared diameter < 1/1000 and forces both unknown labels above 1/1000.
 if(QB.some(R=>R.reduce((s,a)=>s+(a[1]-a[0])**2n,0n)>=S*S/1000n))throw "oversized output box";
 for(let i=0;i<7;i++)for(let k=i+1;k<7;k++){
  const l=bis(ref[i],ref[k]);
  for(const r of pal)for(const s of pal)for(const p of lc([l[0],add(l[1],sub(r,s))],ref[i],r))test(p,0);
  for(let m=0;m<7;m++)if(m!==i&&m!==k)for(const r of pal)for(const p of lc(l,ref[m],r))test(p,1);
  for(let m=k+1;m<7;m++)test(ll(l,bis(ref[i],ref[m])),2);
 }
 return {j,alt,cnt,ret,hits,refhits,maxExtra:QB.length};
}

const PENT_T=div(sub(sqrt(K(5)),K(1)),K(4));
const PENT_U=div(PENT_T,add(K(1),sqrt(sub(K(1),sq(PENT_T)))));
const PENT_V=band(15838444n,3556409n,4n)[1];
const PENT_E2=sq(E);
const PENT_OUT=[[185839,334754],[185839,-334754]].map(p=>p.map(x=>shrink(ratI(x,1000000),E)));
function pentagonPool({ref,all:pal},OUT=PENT_OUT){
 const FR=ref.map((p,i)=>ref.map(q=>ds(p,q)));
 const bands=pal.map(r=>shrink(r,ratI(1,250)));
 if(bands.some((u,i)=>bands.slice(i+1).some(v=>meets(u,v)))||bands.some(u=>u[0]<=PENT_E2[1]))throw "palette separation";
 const fpos=ratI(1,1000),fnear=ratI(1,1000);
 if(pal.some(a=>a[0]<=fpos[1]))throw 'tiny measured label';
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++){
  if(FR[i][j][0]<=fnear[1])throw "small support gap";
  let b=FR[i][j];
  if(!bands.some(v=>inside(shrink(b,times(E,2)),v)))throw ["support band",i,j,num(b)];
 }
 for(let i=0;i<7;i++)for(let j=i+1;j<7;j++)for(let k=j+1;k<7;k++){
  const a=sq(area(minus(ref[j],ref[i]),minus(ref[k],ref[i])));
  if(a[0]<=max(...[FR[i][j],FR[j][k],FR[i][k]].map(r=>mul(r,PENT_E2)[1])))throw "reference altitude";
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
  const n=d.findIndex(r=>r[1]<PENT_E2[0]);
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

const ZERO_H=band(18445369n,5584217n,4n);
const ZERO_OUT=[[267611,388663],[267611,-388663],[535222,0]].map(p=>p.map(x=>shrink(ratI(x,1000000),E)));

const N3=[[307321,48394],[614642,0],[710252,296052],[710252,-296052],[506161,0],[307321,-48394]].map(p=>p.map(x=>shrink(ratI(x,1000000),E)));
const CONTACTS_LOCAL={
 40:[[1,6]],90:[[3,0]],93:[[1,6],[3,0]],97:[[1,6]],99:[[2,6]],
 124:[[1,6]],127:[[2,5]],129:[[2,6]],132:[[1,5]],136:[[2,5]],141:[[2,5]],142:[],143:[]
};
const HD=[null,band(23376483n,6054170n,6n),band(20325834n,3578818n,6n),band(23866493n,7825323n,6n)];
function reflectLocal(row){
 return CONTACTS_LOCAL[row[0]].map(([n,t])=>{
  const R=HD[n],w=reflectContact(d4state(...R),row[1]);
  if(!w)throw Error("missing anchor-collision hull: "+row[0]);
  if(n<3)return [n,R,inspectGiven(n,{ref:w.ref,pal:w.all.slice(0,5).concat([w.all[t]])})];
  return [n,R,inspectGiven(n,{ref:w.ref,pal:w.all.slice(1)},N3)];
 });
}
function coverSome(row){
 const L=reflectLocal(row), [U0,V]=PhaseRoot(row[1].P[3]===4), U=row[0]===143?PENT_U:U0;
 if(row[0]===143){const w=reflectContact(d4state(U,PENT_V),row[1]);if(!w)throw Error("no pentagon root hull");L.push([4,[U,PENT_V],pentagonPool(w)]);}
 if(row[0]===132){const w=reflectContact(d4state(...ZERO_H),row[1]);if(!w)throw Error("no zero-contact hull");L.push([5,ZERO_H,pentagonPool(w,ZERO_OUT)]);}
 const todo=[[U,V,0]], guard=[0,0,0,0,0,0];let tests=0,depth=0; 
 while(todo.length){
  const [u,v,k]=todo.pop();tests++;depth=Math.max(depth,k);
  const z=d4state(u,v);
  if(!z)continue;
  const w=leavesTest(z,row[1]);
  if(!w)continue;
  if(w!==3&&nearAperture(row,z,w.w)){guard[0]++;continue;}
  const n=L.findIndex(([n,R])=>inside(u,R[0])&&inside(v,R[1]));
  if(n>=0){guard[L[n][0]]++;continue;}
  if(k>=58)throw Error('uncovered reflected phase cell: '+JSON.stringify([row[0],u.map(String),v.map(String)]));
  if(row[0]!==143&&u[1]-u[0]>v[1]-v[0]){const m=(u[0]+u[1])/2n;todo.push([[u[0],m],v,k+1],[[m,u[1]],v,k+1]);}
  else {const m=(v[0]+v[1])/2n;todo.push([u,[v[0],m],k+1],[u,[m,v[1]],k+1]);}
 }
 return [row[0],tests,depth,guard,L.map(l=>[l[0],l[2]])];
}

function certifyTwoBands(){
 const bd=[267949n,1000000n].map(x=>[x-5000n,x+5000n]);
 const m=bd.length;
 const mulP=(a,b)=>{const q=a.flatMap(x=>b.map(y=>x*y));return [q.reduce((x,y)=>x<y?x:y),q.reduce((x,y)=>x>y?x:y)];};
 const sqP=a=>{const q=abs(a);return [q[0]**2n,q[1]**2n];};
 const dbl=a=>a.map(x=>2n*x);
 const tri=(a,b,c,d,e,f)=>{
  const [x,y,z]=[a,b,c].map(dbl),u=sub(add(a,b),d),v=sub(add(a,c),e),w=sub(add(b,c),f);
  return sub(sub(sub(add(mulP(mulP(x,y),z),dbl(mulP(mulP(u,v),w))),mulP(x,sqP(w))),mulP(y,sqP(v))),mulP(z,sqP(u)));
 };
 const cube=(n)=>Array.from({length:m**n},(_,i)=>Array.from({length:n},(_,k)=>Math.floor(i/m**k)%m));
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
 for(let a=0;a<m;a++)for(let b=a;b<m;b++)for(let c=b;c<m;c++){
  E[0][1]=a;E[0][2]=b;E[1][2]=c;tot[3]++;dfs(3);
 }
 if(tot[6])throw Error("two-band Gram certificate failed");
 return [keep.size,tot.slice(3)];
}

function receipt(){
 const R=check(2).out.map((r,i)=>[i,r]).filter(([i,r])=>r.P.every((t,i)=>t===r.Q[i])&&
               ![1,2,3].some(i=>r.order.indexOf(r.P[i])<=r.order.indexOf(i)));
 if(R.length!==13)throw Error("reflected profile count");
 const out=[["two band",certifyTwoBands()]];
 let tests=0,maxdep=0,st=[0,0,0,0,0,0];
 for(const r of R){
  const y=coverSome(r); tests+=y[1]; maxdep=Math.max(maxdep,y[2]);
  st=y[3].map((x,i)=>x+st[i]);
  out.push(y);
 }
 out.push(["total",R.length,tests,maxdep,st]);return out;
}
const expected=[["two band",[28,[4,13,1,0]]],[40,2415,44,[175,3,0,0,0,0],[[1,{"j":1,"alt":35,"cnt":[1104,1000,35],"ret":[111,76,14],"hits":[10,14],"refhits":[47,23,19,19,23,23,23],"maxExtra":2}]]],[90,6989,44,[645,0,0,4,0,0],[[3,{"j":3,"alt":35,"cnt":[1284,1116,35],"ret":[132,99,14],"hits":[10,10,13,13,10,10],"refhits":[47,23,19,19,23,24,24],"maxExtra":6}]]],[93,919,47,[0,3,0,0,0,0],[[1,{"j":1,"alt":35,"cnt":[1104,1000,35],"ret":[111,76,14],"hits":[10,14],"refhits":[47,23,19,19,23,23,23],"maxExtra":2}],[3,{"j":3,"alt":35,"cnt":[1284,1116,35],"ret":[132,99,14],"hits":[10,10,13,13,10,10],"refhits":[47,23,19,19,23,24,24],"maxExtra":6}]]],[97,207,14,[0,0,0,0,0,0],[[1,{"j":1,"alt":35,"cnt":[1104,1000,35],"ret":[111,76,14],"hits":[10,14],"refhits":[47,23,19,19,23,23,23],"maxExtra":2}]]],[99,179,13,[0,0,0,0,0,0],[[2,{"j":2,"alt":35,"cnt":[1018,948,35],"ret":[125,60,14],"hits":[10,10,10],"refhits":[47,23,15,15,23,23,23],"maxExtra":3}]]],[124,639,16,[0,0,0,0,0,0],[[1,{"j":1,"alt":35,"cnt":[1104,1000,35],"ret":[111,76,14],"hits":[10,14],"refhits":[47,23,19,19,23,23,23],"maxExtra":2}]]],[127,995,48,[0,0,3,0,0,0],[[2,{"j":2,"alt":35,"cnt":[1018,948,35],"ret":[125,60,14],"hits":[10,10,10],"refhits":[47,23,15,15,23,23,23],"maxExtra":3}]]],[129,135,13,[0,0,0,0,0,0],[[2,{"j":2,"alt":35,"cnt":[1018,948,35],"ret":[125,60,14],"hits":[10,10,10],"refhits":[47,23,15,15,23,23,23],"maxExtra":3}]]],[132,1725,46,[0,4,0,0,0,5],[[1,{"j":1,"alt":35,"cnt":[1104,1000,35],"ret":[111,76,14],"hits":[10,14],"refhits":[47,23,19,19,23,23,23],"maxExtra":2}],[5,{"emit":[364,30,7],"nears":[6,3,3,3,3,6,6],"hit":[3,3,1],"maxExtra":3}]]],[136,1123,45,[0,0,2,0,0,0],[[2,{"j":2,"alt":35,"cnt":[1018,948,35],"ret":[125,60,14],"hits":[10,10,10],"refhits":[47,23,15,15,23,23,23],"maxExtra":3}]]],[141,235,14,[0,0,0,0,0,0],[[2,{"j":2,"alt":35,"cnt":[1018,948,35],"ret":[125,60,14],"hits":[10,10,10],"refhits":[47,23,15,15,23,23,23],"maxExtra":3}]]],[142,185,13,[0,0,0,0,0,0],[]],[143,141,23,[0,0,0,0,1,0],[[4,{"emit":[316,30,6],"nears":[6,3,3,3,3,6,6],"hit":[3,3],"maxExtra":2}]]],["total",13,15887,48,[820,10,5,4,1,5]]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
