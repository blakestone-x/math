"use strict";
const assert=require("node:assert/strict");
const gcd=(a,b)=>{if(a<0n)a=-a;for(;b;)[a,b]=[b,a%b];return a;};
const R=(a,b=1)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b;}const g=gcd(a,b);return[a/g,b/g];};
const A=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]);
const N=a=>[-a[0],a[1]], S=(a,b)=>A(a,N(b));
const M=(a,b)=>R(a[0]*b[0],a[1]*b[1]), D=(a,b)=>R(a[0]*b[1],a[1]*b[0]);
const P=(a,j)=>R(a[0]**BigInt(j),a[1]**BigInt(j));
const cmp=(a,b)=>a[0]*b[1]-b[0]*a[1];
const zero=R(0),one=R(1),two=R(2),grid=10n**24n;
function atanhScaled(x){
 const [a,b]=D(S(x,one),A(x,one));let u=a,v=b,lo=0n;const n=70;
 for(let j=0;j<n;j++){lo+=2n*grid*u/(v*BigInt(2*j+1));u*=a*a;v*=b*b;}
 assert(2n*grid*u*b*b<v*BigInt(2*n+1)*(b*b-a*a));
 return [lo,lo+BigInt(n)+1n];
}
const log2=atanhScaled(two),logCache=new Map();
function log(x){
 const key=x.join("/");if(logCache.has(key))return logCache.get(key);
 assert(cmp(x,zero)>0n);let z=x,j=0;
 while(cmp(z,one)<0n){z=M(z,two);j--;}
 while(cmp(z,two)>0n){z=D(z,two);j++;}
 const [l,h]=atanhScaled(z),k=BigInt(j);
 const out=j<0?[R(l+k*log2[1],grid),R(h+k*log2[0],grid)]:[R(l+k*log2[0],grid),R(h+k*log2[1],grid)];
 logCache.set(key,out);return out;
}
const wlog=(w,x)=>M(w,log(x)[cmp(w,zero)<0n?1:0]);
const sum=(...a)=>a.reduce(A,zero);
const rows=[[55,444,349,415,424],[60,462,415,440,444],[66,482,440,460,465],[72,487,460,480,483]];
let intervals=0,sharedCases=0;
const V=[0,1,2,3,4],choose=(n,k)=>k===0?1:n*choose(n-1,k-1)/k;
function* scenarios(){
 const masks=(1<<5)-1;
 function pop(x){let y=0;for(;x;x&=x-1)y++;return y;}
 const V=[0,1,2,3,4],all=Array.from({length:masks},(_,j)=>j+1).filter(j=>pop(j)>=2&&pop(j)<=3);
 const P5=[];(function perm(a){if(a.length===5)P5.push(a);else for(const i of V)if(!a.includes(i))perm(a.concat(i));})([]);
 function* go(A,two,three,start){
  const key=A.reduce((s,x)=>32*s+x,0);
  const can=P5.every(P=>A.map(x=>V.reduce((s,i)=>s+((x>>i&1)<<P[i]),0)).sort((x,y)=>x-y).reduce((s,x)=>32*s+x,0)>=key);
  if(can)yield A.map(a=>V.filter(i=>a>>i&1));
  for(let j=start;j<all.length;j++){const a=all[j],h=+(pop(a)===3),x=two+1-h,y=three+h;
   const B=A.concat(a);
   if(V.some(i=>B.filter(b=>b>>i&1).length>4))continue;
   if(V.some(i=>V.some(k=>i<k&&B.filter(b=>(b>>i&1)&&(b>>k&1)).length>2)))continue;
   if((y===0&&x<=10)||(y===1&&x<=8)||(y===2&&x<=7)||(y===3&&x<=5)||(y===4&&x<=4)||(y===5&&x<=2)||(y===6&&x<=1))yield* go(B,x,y,j);
  }
 }
 yield* go([],0,0,0);
}
for(const [pn,mn,lo,hi,floor] of rows){
 const p=R(pn,100),mu=R(mn,1000),m=R(floor,1000),ell=A(p,R(1,150)),q=S(one,p);
 const nb=BigInt(pn),wb=100n-nb,den=100n;
 const PW=(b,e)=>b**BigInt(e);
 const chooseB=(n,k)=>BigInt(choose(n,k));
 const weight=(n,k)=>chooseB(n,k)*PW(nb,n-k)*PW(wb,k);
 const notGuard=Array.from({length:6},(_,a)=>PW(den,5-a)-PW(nb,5-a)),denRep=PW(den,12);
 for(const E of scenarios()){
  let F=0n;
  for(let w=0;w<5;w++){
   const port=Array.from({length:5},(_,i)=>E.map((e,j)=>e.includes(i)?j:-1).filter(j=>j>=0));
   const active=[0,1,2,3,4].filter(i=>i!==w),N=E.length+active.reduce((s,i)=>s+4-port[i].length,0);
   assert(N<=20);
   const extra=PW(den,20-N);
   for(let mask=0;mask<1<<E.length;mask++){
    const h=E.reduce((s,e,j)=>s+((mask>>j)&1),0);
    const rs=active.map(i=>{const d=port[i].length,priv=4-d;
      const some=port[i].reduce((s,j)=>s+((mask>>j)&1),0), arr=[];
      for(let z=0;z<=priv;z++){
       if(some+z===0)continue;
       let b=0n;
       if(some+z===1){
        let exponent=4*(priv-z);b=PW(notGuard[1],priv-z);
        for(const j of port[i])if(!(mask>>j&1)){if(!E[j].includes(w)){b*=notGuard[E[j].length];exponent+=5-E[j].length;}}
        assert(exponent<=12);b*=PW(den,12-exponent);
       }
       arr.push([weight(priv,z),b]);
      }return arr;
    });
    function walk(i,W,b){
     if(i===rs.length){F+=W*(2n*denRep-b);return;}
     for(const [v,c] of rs[i])walk(i+1,W*v,c>b?c:b);
    }
    walk(0,PW(nb,E.length-h)*PW(wb,h)*extra,0n);
   }
  }
  const debit=R(F,2n*PW(den,32));
  assert(cmp(S(S(p,P(p,6)),M(M(P(p,5),q),debit)),mu)>0n,'profile '+[pn,JSON.stringify(E)]);sharedCases++;
 }
 if(pn===72)continue;
 assert(cmp(M(R(4400),P(S(mu,m),2)),M(p,q))>=0n);
 assert(cmp(M(two,R(lo,1000)),ell)>0n && cmp(m,R(hi,1000))>0n);
 assert(cmp(D(ell,S(ell,R(hi,1000))),R(4))<0n);
 for(let j=lo;j<hi;j++){
  const x=R(j,1000),y=R(j+1,1000),x2=S(one,M(two,x)),x1=S(one,x),my=S(m,y),ex=S(ell,x);
  const lb=sum(wlog(x2,x2),wlog(M(R(-2),x1),x1),wlog(N(y),D(y,m)),wlog(N(my),D(my,m)),wlog(x,D(x,ell)),wlog(ex,D(ex,ell)));
  assert(cmp(lb,R(17,1000))>0n,"rational log interval "+j);intervals++;
 }
}

console.log({sharedCases,intervals});const ph=R(72,100),muh=R(487,1000);
for(const [L,n0,n1] of [[R(54,100),460,470],[R(53,100),470,487]])for(const r of [R(n0,1000),R(n1,1000)]){const m1=S(muh,r),l1=S(L,r);assert(cmp(sum(wlog(muh,muh),cmp(m1,zero)===0n?zero:wlog(N(m1),m1),wlog(N(L),L),wlog(l1,l1),wlog(N(r),ph)),zero)>0n);}
function ceilRoot(a){let s=Math.floor(Math.sqrt(a));while(s*s<a)s++;while((s-1)*(s-1)>=a&&s>0)s--;return s;}
let hits=[0,0];
for(let n=6;n<1100;n++)for(let k=Math.floor(409*n/1000)+1;1000*k<=460*n;k++){
 let hit=0;
 for(const [pn,mn] of rows.slice(0,3)){
  const M=mn,B=ceilRoot(25*n*pn*(100-pn)),u=M*n-B,L=Math.ceil(pn*n/100);
  if(u>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(u-1000*i)*BigInt(n-i);y*=1000n*BigInt(L-i)*BigInt(n-k-i);}
   if(x>=y){hit=1;break;}
  }
  if(M*n>=1000*(k-1)){
   let x=1n,y=1n;for(let i=0;i<k;i++){x*=BigInt(M*n-1000*i);y*=BigInt(10*pn*(n-k-i));}
   if(x>=y){hit=2;break;}
  }
 }
 assert(hit,"finite rooted "+n+","+k);hits[hit-1]++;
}
console.log(JSON.stringify({hits}));
