"use strict";
const fs=require("node:fs"), path=require("node:path"), vm=require("node:vm"), crypto=require("node:crypto");
const primary=fs.readFileSync(path.join(__dirname,"../d4-symmetric-short-middle/verify.js"),"utf8");
if(crypto.createHash("sha256").update(primary).digest("hex")!=="02c0e01d1e3bcc3d70b018f5a908a6253505512f525f1b424753883414bbfa12")
 throw Error("wrong primary verifier snapshot");
const {check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,zero}=vm.runInNewContext(primary+"\n({check,S,ratI,sq,pos,sub,mul,K,times,SIN,COS,neg,ds,plus,minus,sqrt,dot,abs,div,vscale,add,area,meets,con,inside,num,shrink,bis,lc,max,band,hull,zero})",{console:{log(){}}});

const CM=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],
 cj=a=>[a[0],neg(a[1])];
const H0=div(sub(sqrt(K(5)),K(1)),K(4));
function trunk(T){
 const C=sqrt(sub(K(1),sq(T))),w=sqrt(sub(K(1),sq(add(ratI(1,2),T))));
 if(!C||!w)return 0;
 const h=sub(C,w),old=[times(sq(T),4),add(sq(h),ratI(1,4)),sub(K(1),times(T,2)),K(1)],theta=[C,T];
 const s=div(sqrt(old[1]),K(2)),c=sqrt(sub(K(1),sq(s))), half=[c,s];
 const F=[[K(0),K(0)],[C,T],[h,ratI(-1,2)],[h,ratI(1,2)],[C,neg(T)]];
 return {old,theta,half,gamma:CM(half,half),F};
}

function axialCase(T,j){
 const G=trunk(T),{old,theta,half,gamma,F}=G,L=[K(1),K(0)];
 if(j>=5)throw Error('unexpected omitted trajectory');
 const ds0=ds(L,F[1]), dl=ds(L,F[2]),base=old.concat([ds0,dl]);
 const ref=F.concat([L]);
 const eta0=j===0?theta:j===1?CM(theta,theta):j===2?CM(gamma,cj(theta)):j===3?CM(gamma,cj(CM(theta,theta))):half;
 const M=plus(F[1],CM(eta0,[neg(F[1][0]),neg(F[1][1])]));
 const R=minus(M,F[1]), e0=minus(F[0],F[1]),e1=minus(F[2],F[1]);
 if(!pos(area(e0,R))||!pos(area(R,e1)))return 0;
 const d=ref.map(Q=>ds(M,Q));d[1]=K(1);
 if(j===0)d[0]=ds0;else if(j===1)d[0]=old[0];else if(j===2)d[2]=ds0;else if(j===3)d[2]=old[0];
 if(d.some(x=>x[0]>S))return 0;
 const all=base.concat(d),sort=all.slice().sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);let n=0,e=-1n;
 for(const r of sort)if(r[0]>e){n++;e=r[1];}
 if(n>8)return 0;
 return {base,d,all,ref:ref.concat([M]),M,eta:CM(gamma,cj(CM(theta,theta)))};
}

const Xlo=ratI(1,1000),Xhi=ratI(308,1000),
 Hbands=[[ratI(262949,1000000)[0],ratI(272949,1000000)[1]],
         [ratI(995,1000)[0],ratI(1005,1000)[1]]];
function lowAx(T,j,w){
 if(T[1]>Xlo[0]||j>3)return false;
 const {base,d}=w;
 const smallNew=d[j<2?2:0];
 return [base[1],smallNew].every(r=>inside(r,Hbands[0]))&&
        [base[2],base[3],base[5]].every(r=>inside(r,Hbands[1]))&&
        smallNew[0]>base[0][1]&&smallNew[0]>base[4][1];
}
function knownNine(w){
 const fresh=w.d.filter(r=>r[1]<w.base[5][0]&&w.base.every(v=>!meets(r,v)));
 return fresh.some((u,i)=>fresh.slice(i+1).some(v=>!meets(u,v)));
}
function highAx(T,j,w){
 if(T[0]<Xhi[1])return false;
 const {base,d,eta}=w;
 if(j===0||j===2||j===4){
  // d[3]-Dstar<0 follows from the certified positive derivative and
  // the exact equality at the regular endpoint, outside this open sector.
  return d[3][0]>base[2][1];
 }
 if(j===1)return d[4][1]<base[5][0];
 return d[4][0]>base[5][1]&&eta[1][1]<ratI(1,100)[0];
}
function coverAx(j){
 const todo=[[[0n,H0[1]],0]];let n=0,d=0,l=0,h=0,z=0;
 while(todo.length){
  const [T,k]=todo.pop();n++;d=Math.max(d,k);
  const w=axialCase(T,j);
  if(!w)continue;
  if(knownNine(w)){z++;continue;}
  if(lowAx(T,j,w)){l++;continue;}
  if(highAx(T,j,w)){h++;continue;}
  if(k>=30)throw Error('uncovered axial minimum phase: '+JSON.stringify([j,T.map(String)]));
  const m=(T[0]+T[1])/2n;todo.push([[T[0],m],k+1],[[m,T[1]],k+1]);
 }
 return [n,d,l,h,z];
}

const Jk=x=>[x,K(0)], Ja=(x,y)=>[add(x[0],y[0]),add(x[1],y[1])],
 Jn=x=>[neg(x[0]),neg(x[1])], Js=(x,y)=>Ja(x,Jn(y)),
 Jm=(x,y)=>[mul(x[0],y[0]),add(mul(x[1],y[0]),mul(x[0],y[1]))];
const Jq=x=>Jm(x,x);
function Jr(x){const u=sqrt(x[0]);if(!u||u[0]<=0n)throw Error("AD sqrt enclosure touches zero");return [u,div(x[1],times(u,2))];}
const Jcm=(x,y)=>[Js(Jm(x[0],y[0]),Jm(x[1],y[1])),Ja(Jm(x[0],y[1]),Jm(x[1],y[0]))];
function diffDerivative(T,j){
 const one=Jk(K(1)),half=Jk(ratI(1,2)),quarter=Jk(ratI(1,4)),t=[T,K(1)];
 const C=Jr(Js(one,Jq(t))),w=Jr(Js(one,Jq(Ja(half,t)))),h=Js(C,w),Dm=Ja(Jq(h),quarter),
 sm=Jm(half,Jr(Dm)),cm=Jr(Js(one,Jq(sm))),G=[cm,sm],g=Jcm(G,G),a=[C,t];
 const eta=j===0?a:j===2?Jcm(g,[C,Jn(t)]):G;
 const d=Jcm(eta,[Jn(C),Jn(t)]),M=[Ja(C,d[0]),Ja(t,d[1])],m3=Ja(Jq(Js(M[0],h)),Jq(Js(M[1],half))),star=Ja(Jq(Js(one,h)),quarter);
 return Js(m3,star)[1];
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

function receipt(){
 const H=[Xhi[0],H0[1]],D=[];
 for(const j of [0,2,4]){
  const r=diffDerivative(H,j);if(r[0]<=0n)throw Error("uncertified strict derivative on regular collar");
  D.push([j,r.map(String)]);
 }
 const out=[["two-band Gram",certifyTwoBands()],["two-short polynomial factors",twoShort()],["positive derivative intervals at scale 2^55",D]],
       c=[0,0,0,0,0,0];
 for(let j=0;j<5;j++){
  const [n,d,l,h,z]=coverAx(j);
  out.push([j,n,d,l,h,z]);c[0]++;c[1]+=n;c[2]=Math.max(c[2],d);c[3]+=l;c[4]+=h;c[5]+=z;
 }
 out.push(["total",...c]);return out;
}
const expected=[["two-band Gram",[28,[4,13,1,0]]],["two-short polynomial factors",[[[-2,1],3,[4,1,0,0]],[[-3,1],10,[4,6,6,0]],[[1,-3,1],12,[4,4,4,0]],[[1,-4,1],24,[4,12,0,0]]]],["positive derivative intervals at scale 2^55",[[0,["89363396690004538","90274207518375696"]],[2,["36129702893181440","38459043047770524"]],[4,["63051651873638972","64075545910694278"]]]],[0,75,10,1,1,0],[1,127,11,1,2,9],[2,295,13,3,2,92],[3,165,11,2,2,25],[4,95,10,0,2,1],["total",5,757,13,7,9,127]];
const actual=receipt();
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error("receipt mismatch: "+JSON.stringify(actual));
for(const r of actual)console.log(JSON.stringify(r));
