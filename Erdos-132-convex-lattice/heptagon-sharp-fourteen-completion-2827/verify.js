#!/usr/bin/env node
'use strict';
const Z=[0n,0n,0n],O=[1n,0n,0n],T=[0n,1n,0n];
const kz=a=>a.every(x=>x===0n);
const ka=(a,b)=>a.map((x,i)=>x+b[i]), kn=a=>a.map(x=>-x),ks=(a,b)=>ka(a,kn(b));
const kM=(a,v)=>a.map(x=>x*v);
function km(a,b){
 const q=Array(5).fill(0n);
 for(let i=0;i<3;i++)for(let j=0;j<3;j++)q[i+j]+=a[i]*b[j];
 q[1]-=q[4];q[2]+=2n*q[4];q[3]+=q[4];
 q[0]-=q[3];q[1]+=2n*q[3];q[2]+=q[3];
 return q.slice(0,3);
}
function trim(x){while(x.length&&kz(x.at(-1)))x.pop();return x;}
const pa=(a,b)=>trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>ka(a[i]||Z,b[i]||Z)));
const pn=a=>a.map(kn), ps=(a,b)=>pa(a,pn(b));
const pk=(a,b)=>trim(a.map(x=>km(x,b)));
const eq=(a,b)=>ps(a,b).length===0;
const mon=(a)=>kz(a)?[]:[a];
function pm(a,b){let z=[];for(let i=0;i<b.length;i++)z=pa(z,Array(i).fill(Z).concat(pk(a,b[i])));return z;}
const mulInt=(a,k)=>a.map(x=>kM(x,k));
const abs=x=>x<0n?-x:x;
function zg(a,b){a=abs(a);b=abs(b);while(b){[a,b]=[b,a%b];}return a;}
function normalize(a){if(!a.length)return a;let d=0n;for(const v of a)for(const x of v)d=zg(x,d); 
 if(a.at(-1).find(x=>x)<0n)d=-d;
 return d===1n?a:a.map(v=>v.map(x=>x/d));
}
function prem(a,b){
 if(!b.length)throw Error('zero divisor');
 if(b.length===1)return [];
 while(a.length>=b.length){
   const j=a.length-b.length;
   a=normalize(ps(pk(a,b.at(-1)),Array(j).fill(Z).concat(pk(b,a.at(-1)))));
 }
 return a;
}
function gcd(a,b){if(!a.length)return normalize(b);if(!b.length)return normalize(a);
 while(b.length){[a,b]=[b,prem(a,b)];}return normalize(a);}
const A=[Z,ka([2n,0n,0n],T),ks([4n,0n,0n],km(T,T)),ka(ks(km(T,T),T),O)];
const F=A.slice(1).map(mon).concat(A.slice(1).map(a=>[Z,Z,a]),A.map(a=>[O,ks(a,[2n,0n,0n]),O]));
const b=ks(km(T,T),[2n,0n,0n]), o=ka(O,b), g=kM(ks([2n,0n,0n],b),2n),e=ks([4n,0n,0n],km(b,b));
function dist(x,y,z){
 const d=ps(y,x),r=ps(ps(z,x),pk(d,b)),s=ps(pk(r,ks([2n,0n,0n],b)),pk(d,g));
 const h=ps(r,mon(g));
 return pa(pk(ps(pm(h,h),pk(x,km(g,g))),e),pm(s,s));
}
const key=a=>a.map(x=>x.join(',')).join(';');
const gens=[], leaves=new Map(), ext=new Set();
const E3=[[-2n,1n,0n],Z,[3n,-5n,2n]];
let gcdTests=0;
for(let i=0;i<10;i++)for(let j=0;j<10;j++)for(let k=0;k<10;k++){
 const R=[F[i],F[j],F[k]];for(let m=3;m<=5;m++)R.push(pa(pk(ps(R[m-1],R[m-2]),o),R[m-3]));
 const rad=dist(...R.slice(0,3));if(rad.length===1)continue;
 let G=[normalize(rad)];
 for(let m=3;m<=5&&G.length;m++){
   const U=F.map(B=>ps(R[m],B));if(U.some(z=>!z.length))continue;
   const N=new Map();for(const A of G)for(const B of U)if(B.length>1){
     gcdTests++;const d=gcd(A,B);if(d.length>1)N.set(key(d),d);
   }
   G=[...N.values()];
 }
 for(const u of G)if(u.length){leaves.set(key(u),u);if(gcd(u,E3).length>1)ext.add([i,j,k].join(','));}else gens.push([i,j,k]);
}
const L=[Z,O];
const E0=ps(F[2],F[3]),E1=ps(F[7],F[2]),E2=ps(F[9],F[3]), bad=pm(pm(pm(pm(pm(L,ps(L,[O])),E0),E1),E2),E3);

const Q=1n<<50n;
const floor=(x,y)=>x<0n?-((-x+y-1n)/y):x/y, ceil=(x,y)=>-floor(-x,y);
const iv=(x,y=1n)=>[floor(x*Q,y),ceil(x*Q,y)];
const plus=(a,b)=>[a[0]+b[0],a[1]+b[1]];
function times(a,b){
 const z=a.flatMap(x=>b.map(y=>x*y));
 return [floor(z.reduce((x,y)=>x<y?x:y),Q),ceil(z.reduce((x,y)=>x>y?x:y),Q)];
}
const td=10000000000000n,t0=18019377358048n,t1=18019377358049n;
const cub=x=>x**3n-x*x*td-2n*x*td*td+td**3n;
if(!(cub(t0)<0n&&cub(t1)>0n))throw Error("cubic bracket");
const tr=[iv(t0,td)[0],iv(t1,td)[1]], coeff=v=>plus(iv(v[0]),times(tr,plus(iv(v[1]),times(tr,iv(v[2])))));
let rootVisits=0, rootDepth=0;
function mayRoot(f){
 const F=f.map(coeff), stack=[[[iv(59n,100n)[0],iv(87n,100n)[1]],0]];
 while(stack.length){
  const [x,j]=stack.pop();rootVisits++;rootDepth=Math.max(rootDepth,j);
  let z=iv(0n);for(let i=F.length-1;i>=0;i--)z=plus(times(z,x),F[i]);
  if(z[0]>0n||z[1]<0n)continue;
  if(j===28)return true;
  const a=(x[0]+x[1])/2n;stack.push([[x[0],a],j+1],[[a,x[1]],j+1]);
 }return false;
}
const open=[];let divisible=0;
for(const f of leaves.values()){
 let p=bad;
 for(let i=2;i<f.length;i++)p=prem(pm(p,bad),f);
 if(!prem(p,f).length){++divisible;continue;}
 if(mayRoot(f)){
  open.push(key(f));
 }
}
const heptDist=[6,8,9,7];
const genExpected=[[1,2,0]];for(let j=0;j<7;j++)genExpected.push([0,1,2].map(k=>heptDist[Math.min(Math.abs(j-k),7-Math.abs(j-k))]));
if(gens.map(x=>x.join(',')).sort().join(';')!==genExpected.map(x=>x.join(',')).sort().join(';'))throw Error("unexpected identity rows");
if(ext.size!==1||!ext.has("5,5,5")||open.length)throw Error("unaccounted generic candidates");
for(const p of F)if(gcd(E3,ps([Z,Z,O],p)).length!==1)throw Error("center may fit known palette");
console.log(JSON.stringify({gcdTests, gens, leaves:leaves.size, divisible, rootVisits,rootDepth, centerOnly:[...ext]}));
rootVisits=0;rootDepth=0;
const C0=[ks(O,T),O], C1=ps(F[7],F[2]), C2=ps(F[9],F[3]), lab=[C0,C1,C2];
const isColl=(i,j)=>(i===2&&j===3)||(i===2&&j===7)||(i===3&&j===9);
let noOther=0;
for(let i=0;i<F.length;i++)for(let j=i+1;j<F.length;j++)if(!isColl(i,j)){
 if(mayRoot(ps(F[i],F[j])))throw Error("unlocalized palette equality "+i+" "+j);
 noOther++;
}
for(let i=0;i<3;i++)for(let j=i+1;j<3;j++)if(gcd(lab[i],lab[j]).length!==1)throw Error("bad common exceptional root");
const fZ=[Z,1n],fO=[O,1n];
const fz=a=>kz(a[0]);
function fk(a,d=1n){
 if(d===0n)throw Error("fraction zero denominator");
 if(kz(a))return fZ;
 let g=d;for(const b of a)g=zg(g,b);
 if(d<0n)g=-g;
 return [a.map(c=>c/g),d/g];
}
const fc=a=>fk(a);
const fadd=(a,b)=>fk(ka(kM(a[0],b[1]),kM(b[0],a[1])),a[1]*b[1]);
const fneg=a=>[kn(a[0]),a[1]], fsub=(a,b)=>fadd(a,fneg(b));
const fmul=(a,b)=>fk(km(a[0],b[0]),a[1]*b[1]);
const fint=n=>fk([n,0n,0n]);
const tt=km(T,T);
function inverse(a){
 const M=[a[0],km(a[0],T),km(a[0],tt)];
 const x=[M[1][1]*M[2][2]-M[2][1]*M[1][2],M[2][1]*M[0][2]-M[0][1]*M[2][2],M[0][1]*M[1][2]-M[1][1]*M[0][2]];
 return fk(kM(x,a[1]),M[0][0]*x[0]+M[1][0]*x[1]+M[2][0]*x[2]);
}
function ltrim(a){while(a.length&&fz(a.at(-1)))a.pop();return a;}
const lneg=a=>a.map(fneg);
const ladd=(a,b)=>ltrim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>fadd(a[i]||fZ,b[i]||fZ)));
const lsub=(a,b)=>ladd(a,lneg(b));
const lf=(a,b)=>ltrim(a.map(x=>fmul(x,b)));
const lc=a=>fz(a)?[]:[a];
const lkey=a=>a.map(x=>x[0].join(',')+'/'+x[1]).join(';');
function Red(m){
 const n=m.length-1, b=inverse(fc(m.at(-1))), coeff=m.slice(0,n).map(a=>fmul(fc(a),b));
 function red(a){
   if(a.length<=n)return a;
   a=a.slice();
   for(let i=a.length-1;i>=n;i--)if(!fz(a[i]))for(let j=0;j<n;j++)a[i-n+j]=fsub(a[i-n+j],fmul(a[i],coeff[j]));
   return ltrim(a.slice(0,n));
 }
 function mul(a,b){let r=[];for(let j=0;j<b.length;j++)r=ladd(r,Array(j).fill(fZ).concat(lf(a,b[j])));return red(r);}
 return {red,mul};
}
const half=inverse(fint(2n)), co=[fO,fmul(fc(b),half)], sn=[fZ,fO];
const vx=fsub(fO,fmul(co[1],co[1])), ivx=inverse(vx);
for(let j=2;j<=6;j++){
 co.push(fsub(fmul(fc(b),co[j-1]),co[j-2]));
 sn.push(fsub(fmul(fc(b),sn[j-1]),sn[j-2]));
}
const core=[0,1,2,3,4,5,0,1,4,5];
const kw=[];
function norm(a){const q=km(a,T),r=km(a,tt);return a[0]*(q[1]*r[2]-q[2]*r[1])+q[0]*(r[1]*a[2]-r[2]*a[1])+r[0]*(a[1]*q[2]-a[2]*q[1]);}
if(norm([0n,-4n,5n])!==-91n||norm([6n,3n,0n])!==189n)throw Error('quadratic discriminant norms');
for(let i=0;i<3;i++){
 const {red,mul}=Red(lab[i]), lam=red([fZ,fO]), la2=mul(lam,lam), pal=new Map(F.map(r=>{const v=red(r.map(fc));return[lkey(v),v];}));
 if(pal.size!==9)throw Error("exception palette size");
 const P=[...pal.values()], seen=new Set(),groups=new Map(), matched=new Set();let fixed=0, same=0, wrong=0, checked=0;
 function Ds(N,x,y,j){return lsub(ladd(N,j<6?[fO]:la2),mul(j<6?[fO]:lam,lf(ladd(lf(x,co[core[j]]),lf(y,sn[core[j]])),fint(2n))));}
 for(let j=0;j<6;j++)for(let k=j+1;k<6;k++)for(let h=k+1;h<6;h++){
   const a=fsub(co[k],co[j]),b1=fsub(sn[k],sn[j]),c=fsub(co[h],co[j]),d=fsub(sn[h],sn[j]),G=inverse(fmul(fint(2n),fsub(fmul(a,d),fmul(b1,c))));
   const xcoef=[fmul(fsub(d,b1),G),fmul(fneg(d),G),fmul(b1,G)],
         ycoef=[fmul(fsub(a,c),G),fmul(c,G),fmul(fneg(a),G)];
   const X=P.map(r=>xcoef.map(q=>lf(r,q))),Y=P.map(r=>ycoef.map(q=>lf(r,q)));
   for(let v=0;v<P.length;v++)for(let w=0;w<P.length;w++)for(let z=0;z<P.length;z++){
    checked++;
    const x=ladd(ladd(X[v][0],X[w][1]),X[z][2]),y=ladd(ladd(Y[v][0],Y[w][1]),Y[z][2]);
    const N=ladd(mul(x,x),lf(mul(y,y),ivx));
    if(lsub(Ds(N,x,y,j),P[v]).length)continue;
    const fk=lkey(x)+'|'+lkey(y);if(seen.has(fk))continue;seen.add(fk);
    const miss=new Set();let zero=false;
    for(let q=0;q<core.length;q++){
      const r=Ds(N,x,y,q);
      if(!r.length){zero=true;break;}
      const k=lkey(r);if(!pal.has(k))miss.add(k);
    }
    if(zero){same++;continue;}
    if(!miss.size){fixed++;matched.add(fk);continue;}
    if(miss.size>1){wrong++;continue;}
    const e=[...miss][0];groups.set(e,(groups.get(e)||0)+1);
   }
 }
 const ms=[...groups.values()].sort((x,y)=>y-x);
 const want=[[6,[fO]],[2,lam],[3,lam],[6,lam]].map(([j,L])=>lkey(lf(L,co[j]))+'|'+lkey(lf(L,fmul(vx,sn[j]))));
 const centerMissing=new Set([lkey([fO]),lkey(la2)].filter(k=>!pal.has(k))).size;
 if(want.some(x=>!matched.has(x))||matched.size!==4||ms.length||centerMissing!==(i===0?1:2))throw Error("exception runs unexpected");
 kw.push({i,checked,seen:seen.size,same,wrong,fixed,groups:ms,centerMissing});
}
console.log(JSON.stringify({noOther,rootVisits,rootDepth,cases:kw}));

const {red:r0}=Red(C0);
const R=f=>r0(f.map(fc));
if(R(ps(F[2],F[3])).length||R(ps(F[8],[Z,Z,O])).length)throw Error("control identities");
function ctl(f){
 const a=R(f);if(a.length!==1)throw Error("nonconstant control coefficient");
 const x=coeff(a[0][0]), d=a[0][1];return [floor(x[0],d),ceil(x[1],d)];
}
const control=[F[6],F[4],F[8],F[1],[O],F[5],F[9],F[2],F[7],F[0]].map(ctl);
if(!control.every((a,i)=>i===0?a[0]>0n:control[i-1][1]<a[0]))throw Error("control label order");
if(ctl(ps(mulInt(F[6],169n),F[7]))[0]<=0n)throw Error("control displacement");
console.log("sharp forest control: fourteen sites, ten labels, q > 1/13");
