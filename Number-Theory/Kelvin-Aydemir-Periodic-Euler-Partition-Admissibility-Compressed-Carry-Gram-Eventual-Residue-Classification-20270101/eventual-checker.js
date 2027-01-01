
// Exact BigInt carry/Gram transfer and independent small direct-series check.
"use strict";
const assert=(c,m)=>{if(!c)throw Error(m)};
const trim=(a)=>{while(a.length>1&&a.at(-1)===0n)a.pop();return a};
const add=(a,i,v)=>{a[i]=(a[i]??0n)+v};
const mul=(a,b)=>{let s=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)if(a[i])for(let j=0;j<b.length;j++)if(b[j])s[i+j]+=a[i]*b[j];return trim(s)};
const div=(a,b)=>{a=a.slice();let n=a.length-b.length+1;assert(n>=1&&b[0]===1n,"division domain");let u=Array(n).fill(0n);for(let i=0;i<n;i++){u[i]=a[i];if(u[i])for(let j=0;j<b.length;j++)a[i+j]-=u[i]*b[j]}assert(a.every(z=>z===0n),"division remainder");return trim(u)};
const sub1=(n)=>{let p=Array(n+1).fill(0n);p[0]=1n;p[n]=-1n;return p};
const divisors=n=>Array.from({length:n},(_,i)=>i+1).filter(i=>n%i===0);
function mob(n){let s=1;for(let p=2;p*p<=n;p++)if(n%p===0){n/=p;s=-s;if(n%p===0)return 0;while(n%p===0)n/=p}if(n>1)s=-s;return s}
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
const abs=x=>x<0n?-x:x;
const mod=(a,b)=>((a%b)+b)%b;
function bin(n,k){if(n<BigInt(k)||k<0)return 0n;if(!k)return 1n;let b=1n;for(let l=1;l<=k;l++)b=b*(n-BigInt(l-1))/BigInt(l);return b}
function polys(R){let D=divisors(R),P={};for(let d of D){let x=sub1(d);for(let r of D)if(r<d&&d%r===0)x=div(x,P[r]);P[d]=x}return P}
function table(R,q,ell,e){
 let ds=divisors(R),L=ell+1,b=ds.map(d=>Array.from({length:L},(_,j)=>ds.reduce((s,a,i)=>s+(d%a?0:mob(d/a)*(e[i][j]-(j?e[i][j-1]:0))),0)));
 let eps=e.at(-1).at(-1), ar=ds.map(r=>Array.from({length:L},(_,h)=>eps-ds.reduce((s,d,i)=>s+(d%r?0:b[i].slice(h).reduce((z,x)=>z+x,0)),0)));
 return {eps,b,ar,ds,L};
}
function sumTerm(ts,q,R,B){
 let Rb=BigInt(R),lo=0n,r0=mod(ts[0].lo,Rb),wt=1n;
 for(let t of ts){if(mod(t.lo,Rb)!==r0)return 0n; if(t.lo>lo)lo=t.lo;wt*=t.w}
 let r=lo+mod(r0-lo,Rb);if(r>=q)return 0n;let N=(q-1n-r)/Rb+1n,deg=ts.length*(B-1);
 let vals=Array.from({length:deg+1},(_,v)=>ts.reduce((z,t)=>z*bin((r-t.lo)/Rb+BigInt(v+B-1),B-1),1n));
 let ans=0n;for(let k=0;k<=deg;k++){ans+=vals[0]*bin(N,k+1);vals=vals.slice(1).map((x,i)=>x-vals[i])}return wt*ans;
}
let stats={fixtures:0,poleRejected:0,poleFiniteWitness:0,accepted:0,grammarChecks:0,firstChecks:0,transitionChecks:0,membershipChecks:0,largeFixtures:0};
function powPoly(a,n){let p=[1n];for(let i=0;i<n;i++)p=mul(p,a);return p}
function factorData(R,q,ell,e){
 let z=table(R,q,ell,e);
 if(z.ar.flat().some(v=>v<0))return {...z,pole:true};
 let B=Math.max(1,...z.ar.flat()),C=B*R,P=polys(R);
 let D=[1n];for(let i=0;i<z.ds.length;i++)D=mul(D,powPoly(P[z.ds[i]],z.ar[i][0]));
 let layers=[];
 for(let j=0;j<ell;j++){
  let U=[1n];for(let i=0;i<z.ds.length;i++)U=mul(U,powPoly(P[z.ds[i]],z.ar[i][j+1]));
  let V=div(powPoly(sub1(R),B),U);if(j===0)V=mul(D,V);
  let deg=BigInt(U.length-1)*(q-1n)+BigInt(j===0?D.length-1:0);
  let terms=[];for(let i=0;i<U.length;i++)if(U[i])for(let h=0;h<V.length;h++)if(V[h])terms.push({x:q*BigInt(i)+BigInt(h),w:U[i]*V[h]});
  layers.push({deg,terms});
 }
 return {...z,B,C,layers,pole:false}
}
function locCoeff(terms,u,R,B){let x=0n;for(let t of terms){let a=u-t.x;if(a>=0n&&a%BigInt(R)===0n)x+=t.w*bin(a/BigInt(R)+BigInt(B-1),B-1)}return x}
function solve(R,q,ell,e,checkSmall){
 let z=factorData(R,q,ell,e);if(z.pole)return {ok:false,...z};
 let {B,C,layers,eps}=z,N=C+1,s=Array(N).fill(0n),A=Array.from({length:N},()=>Array(N).fill(0n));s[0]=1n;A[0][0]=1n;
 for(let {terms,deg} of layers){
  let ts=Array.from({length:N},(_,c)=>{let L=[];for(let d=0;d<N;d++){
    if(q*BigInt(d)+q-1n<BigInt(c)||q*BigInt(d)-BigInt(c)>deg)continue;
    let lt=terms.map(t=>({lo:t.x+BigInt(c)-q*BigInt(d),w:t.w})).filter(t=>t.lo<q);
    let w=lt.reduce((v,t)=>v+sumTerm([t],q,R,B),0n);
    if(checkSmall){
      let ex=0n;for(let r=0n;r<q;r++)ex+=locCoeff(terms,q*BigInt(d)+r-BigInt(c),R,B);
      assert(ex===w,"T transition");stats.transitionChecks++;
    }
    L.push([d,lt,w]);
   }return L});
  let ss=Array(N).fill(0n),AA=Array.from({length:N},()=>Array(N).fill(0n));
  for(let c=0;c<N;c++)if(s[c])for(let [d,lt,w] of ts[c])ss[d]+=s[c]*w;
  for(let c=0;c<N;c++)for(let d=0;d<N;d++)if(A[c][d]){
   for(let [i,lt] of ts[c])for(let [j,rt] of ts[d]){
    let w=0n;for(let t of lt)for(let u of rt)w+=sumTerm([t,u],q,R,B);
    if(checkSmall){
      let ex=0n;for(let r=0n;r<q;r++)ex+=locCoeff(terms,q*BigInt(i)+r-BigInt(c),R,B)*locCoeff(terms,q*BigInt(j)+r-BigInt(d),R,B);
      assert(ex===w,"W transition");stats.transitionChecks++;
    }
    AA[i][j]+=A[c][d]*w;
   }
  }
  s=ss;A=AA;
 }
 let ok=true;
 for(let a=0;a<(eps?C+R:C+1);a++){
  let I=Array.from({length:N},(_,i)=>i).filter(i=>eps?(i<=a&&(a-i)%R===0):i===a);
  let en=I.reduce((v,i)=>v-s[i]+I.reduce((w,j)=>w+A[i][j],0n),0n);assert(en>=0n,"energy negative");if(en)ok=false;
 }
 return {...z,ok,s,A};
}
function member(z,R,q,ell,n){
 if(z.pole)throw Error("pole");let {B,C,layers,eps}=z,N=C+1,s=Array(N).fill(0n);s[0]=1n;
 let a=n;for(let {terms,deg} of layers){let r=a%q;a/=q;let ss=Array(N).fill(0n);for(let c=0;c<N;c++)if(s[c])for(let d=0;d<N;d++)ss[d]+=s[c]*locCoeff(terms,q*BigInt(d)+r-BigInt(c),R,B);s=ss}
 return s.reduce((v,x,i)=>v+((eps?BigInt(i)<=a&&(a-BigInt(i))%BigInt(R)===0n:BigInt(i)===a)?x:0n),0n)
}
function direct(R,q,ell,z,H,clear){
 let p=Array(H+1).fill(0n);p[0]=1n;
 for(let i=0;i<z.ds.length;i++)for(let j=0;j<=ell;j++){let d=z.ds[i]*q**j,w=z.b[i][j];
  if(w>0)for(let l=0;l<w;l++)for(let s=d;s<=H;s++)p[s]+=p[s-d];
  if(w<0)for(let l=0;l< -w;l++)for(let s=H;s>=d;s--)p[s]-=p[s-d];
 }
 if(clear&&z.eps){let M=R*q**ell;for(let s=H;s>=M;s--)p[s]-=p[s-M]}
 return p;
}
let seed=0x83716e5b;function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return(seed>>>24)&1}
function fixture(R,q,ell,e){
 stats.fixtures++;let z=solve(R,BigInt(q),ell,e,true),m=q**ell;
 if(z.pole){stats.poleRejected++;let f=direct(R,q,ell,z,6*R*m,false);if(f.some(v=>v!==0n&&v!==1n))stats.poleFiniteWitness++;return}
 let H=(z.C+R)*m-1,k=direct(R,q,ell,z,H,true),f=direct(R,q,ell,z,H,false);
 assert(z.ok===f.every(v=>v===0n||v===1n),"direct admissibility");
 if(z.ok)stats.accepted++;
 for(let a=0;a<=z.C;a++){
  let sa=0n;for(let r=0;r<m;r++)sa+=k[a*m+r];assert(sa===z.s[a],"direct first");stats.firstChecks++;
  for(let b=0;b<=z.C;b++){let v=0n;for(let r=0;r<m;r++)v+=k[a*m+r]*k[b*m+r];assert(v===z.A[a][b],"direct gram");stats.grammarChecks++}
 }
 for(let n of [0,1,H,Math.floor(H/2)]){assert(member(z,R,BigInt(q),ell,BigInt(n))===f[n],"direct random access");stats.membershipChecks++}
}

let fstats={tables:0,pole:0,progressions:0,interpolationEvaluations:0,zeroPolynomials:0,nonzeroPolynomials:0,nonzeroValues:0};
function energy(z,R){
 let {C,eps,s,A}=z,N=C+1,out=0n;
 for(let a=0;a<(eps?C+R:C+1);a++){
  let I=Array.from({length:N},(_,i)=>i).filter(i=>eps?(i<=a&&(a-i)%R===0):i===a);
  out+=I.reduce((v,i)=>v-s[i]+I.reduce((w,j)=>w+A[i][j],0n),0n);
 }
 return out;
}
for(let [R,ell,count] of [[1,3,6],[2,2,10],[3,2,10],[4,2,8],[2,3,8]]){
 let ds=divisors(R);
 for(let h=0;h<count;h++){
  let e=ds.map((_,i)=>Array.from({length:ell+1},(_,j)=>h===0?(j%2===0?1:0):h===1?1:rand()));
  let z=table(R,0,ell,e);fstats.tables++;
  if(z.ar.flat().some(x=>x<0)){fstats.pole++;continue}
  let B=Math.max(1,...z.ar.flat()),C=B*R,D=ell*(2*B-1);
  for(let r=0;r<R;r++)if(gcd(r,R)===1){
   let q0=4*C+1;while(q0%R!==r)q0++;
   let values=[];
   for(let j=0;j<D+3;j++){
    let q=BigInt(q0+R*j),z2=solve(R,q,ell,e,false);assert(!z2.pole,"q-independent pole");
    let x=energy(z2,R);assert((x===0n)===z2.ok,"energy equivalence");values.push(x);fstats.interpolationEvaluations++;if(x)fstats.nonzeroValues++;
   }
   if(values.slice(0,D+1).every(x=>x===0n))fstats.zeroPolynomials++;else fstats.nonzeroPolynomials++;
   for(let j=0;j<=D;j++)values=values.slice(1).map((x,i)=>x-values[i]);
   assert(values.every(x=>x===0n),"large q energy polynomial degree");fstats.progressions++;
  }
 }
}
console.log(JSON.stringify({...fstats,status:"PASS"}));
