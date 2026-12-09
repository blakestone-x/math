"use strict";
// Exact directed cover: long-middle reflected three-novel double contact.
const S=1n<<55n;
const Dn=(p,q)=>{if(q<0n)return Dn(-p,-q);return p>=0n?p/q:-((-p+q-1n)/q);},
 Up=(p,q)=>-Dn(-p,q);
const K=i=>[BigInt(i)*S,BigInt(i)*S], add=(a,b)=>[a[0]+b[0],a[1]+b[1]],neg=a=>[-a[1],-a[0]],sub=(a,b)=>add(a,neg(b));
const min=(...a)=>a.reduce((x,y)=>x<y?x:y), max=(...a)=>a.reduce((x,y)=>x>y?x:y);
const abs=a=>a[0]>=0n?a:a[1]<=0n?neg(a):[0n,max(-a[0],a[1])];
const mul=(a,b)=>{let q=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return [Dn(min(...q),S),Up(max(...q),S)];};
const times=(a,n)=>mul(a,K(n));
const sq=a=>{const b=abs(a);return [Dn(b[0]**2n,S),Up(b[1]**2n,S)];};
const div=(a,b)=>{if(b[0]<=0n&&b[1]>=0n)throw "zero division";
 const as=[a[0],a[1]],bs=[b[0],b[1]];
 return [min(...as.flatMap(x=>bs.map(y=>Dn(x*S,y)))),max(...as.flatMap(x=>bs.map(y=>Up(x*S,y))))];};
function isqrt(a){if(a<0n)throw "negative isqrt";if(a<=1n)return a;let x=1n<<BigInt((a.toString(2).length+1)>>1);
 while(true){let y=(x+a/x)>>1n;if(y>=x)return x;x=y;}}
const sqrt=a=>a[1]<0n?null:[isqrt(max(a[0],0n)*S),isqrt(a[1]*S)+1n];
const con=(a,b)=>[max(a[0],b[0]),min(a[1],b[1])], meets=(a,b)=>a[0]<=b[1]&&b[0]<=a[1], zero=a=>a[0]<=0n&&a[1]>=0n;
const ratI=(p,q)=>[Dn(BigInt(p)*S,BigInt(q)),Up(BigInt(p)*S,BigInt(q))];
const hull=(a,b)=>[min(a[0],b[0]),max(a[1],b[1])];
const inside=(a,b)=>a[0]>=b[0]&&a[1]<=b[1], pos=a=>a[1]>0n;
const ds=(P,Q)=>add(sq(sub(P[0],Q[0])),sq(sub(P[1],Q[1])));

const half=ratI(1,2), quarter=ratI(1,4);
const plus=(x,y)=>x.map((a,i)=>add(a,y[i])), vscale=(x,l)=>x.map(a=>mul(a,l)),
 area=(x,y)=>sub(mul(x[0],y[1]),mul(x[1],y[0]));
const clip=(a,b)=>con(a,b);
const less=(a,b)=>a[0]<b[1], obst=(d,C)=>!C.some(q=>meets(q,d));
function angle(T,s){
 const C=sqrt(sub(K(1),sq(T))),c=sqrt(sub(K(1),sq(s)));
 if(!pos(sub(sub(times(s,3),times(mul(s,sq(s)),4)),T))||!pos(sub(T,s)))return;
 const w=sqrt(sub(K(1),sq(add(half,T))));
 if(!w)return;
 const h=sub(C,w); if(!pos(h))return;
 const r=add(sq(h),quarter); if(!less(r,K(1)))return;
 const cs=sub(c,C), b=times(sq(s),4),a=add(sq(cs),sq(sub(T,s))),
       g=add(sq(cs),sq(add(T,s))),d=times(sq(T),4);
 const n1=sub(K(1),times(T,2)),
       n2=add(sq(sub(c,h)),sq(sub(half,s))),
       n3=add(sq(sub(c,h)),sq(add(half,s)));
 const old=[b,a,g,d], arc=[n1,n2,n3], palette=old.concat(arc);
 if(!less(n1,n2)||!less(n2,n3)||!less(n3,K(1))||obst(r,T[0]>ratI(49,100)[1]?palette.filter((_,i)=>i!==3):palette))return;
 const Z=[[K(0),K(0)],[C,neg(T)],[c,neg(s)],[c,s],[C,T],[h,neg(half)],[h,half]];
 return {h,r,old,palette,n1,n2,n3,Z};
}
function leaf(A){
 const {h,r,old,palette,n1,n2,n3,Z}=A;
 const V=[sub(Z[2][0],Z[1][0]),sub(Z[2][1],Z[1][1])],
       m=add(sq(V[0]),sq(V[1]));
 if(zero(m))return true;
 for(const tag of old){
  if(!less(n3,tag))continue;
  const a=div(sub(add(K(1),m),tag),times(m,2)),
        root=sqrt(sub(div(K(1),m),sq(a)));
  if(!root)continue;
  const R=plus(plus(Z[1],vscale(V,a)),vscale([neg(V[1]),V[0]],root));
  if(!pos(R[0])||!less(R[0],h)||!pos(R[1])||!less(R[1],half))continue;
  const [x,y]=[clip(R[0],[0n,h[1]]),clip(R[1],[0n,half[1]])];
  if(!pos(area(Z[4],[x,y])))continue;
  const rr=ds([x,y],Z[0]), q=ds([x,y],Z[6]), p=ds([x,y],Z[5]);
  if(!less(rr,r)||!less(q,r)||!less(r,p))continue;
  if(obst(rr,palette)||obst(q,palette)||obst(p,palette))continue;
  const u=ds([x,y],Z[3]),v=ds([x,y],Z[4]);
  if(!less(n2,u)||!less(n1,v)||!less(v,u)||!less(u,tag))continue;
  if(obst(u,palette.filter(w=>less(n2,w)&&less(w,tag)))||
     obst(v,palette.filter(w=>less(n1,w)&&less(w,tag)&&less(w,u))))continue;
  return true;
 }
 return false;
}
function bandsGram(B){
 let local=new Set(),n=B.length;
 for(let idx=0;idx<n**6;idx++){
  let t=idx,l=[];for(let i=0;i<6;i++){l.push(B[t%n]);t=Math.floor(t/n);}
  let [a,b,c,d,e,f]=l;
  const M=times(a,2),N=times(b,2),P=times(c,2),U=sub(add(a,b),d),V=sub(add(a,c),e),W=sub(add(b,c),f);
  const det=add(sub(mul(M,sub(mul(N,P),sq(W))),mul(U,sub(mul(U,P),mul(V,W)))),mul(V,sub(mul(U,W),mul(N,V))));
  if(zero(det))local.add(idx);
 }
 const comp=(G,i,j)=>i<j?G[i][j]:G[j][i];
 function extend(Bs,k){
  let Z=Array.from({length:k},()=>[]);const choices=Array(k).fill(0),ret=[];
  for(let G of Bs){
   for(let i=0;i<k;i++)Z[i]=G[i].slice();
   function rec(j){
    if(j===k){ret.push(Z.map(x=>x.slice()).concat([[]]));return;}
    for(let x=0;x<n;x++){
     Z[j][k]=x;
     let ok=true;for(let i=0;i<j;i++)for(let h=i+1;h<j;h++){
       let index=comp(Z,i,h)+n*comp(Z,i,j)+n**2*comp(Z,i,k)+n**3*comp(Z,h,j)+n**4*comp(Z,h,k)+n**5*x;
       if(!local.has(index))ok=false;
     }
     if(ok)rec(j+1);
    }
   }
   rec(0);
  }
  return ret;
 }
 let L=[];for(let a=0;a<n;a++)for(let b=a;b<n;b++)for(let c=b;c<n;c++)L.push([[null,a,b],[null,null,c],[]]);
 const counts=[L.length];for(let k=3;k<=5;k++){L=extend(L,k);counts.push(L.length);}
 console.log("three-band quadruples/prefixes",local.size,counts.join(","));
 if(L.length)throw Error("six points in three bands");
}

const bandsReg=[ratI(372,1000)[0],ratI(392,1000)[1]], bandHi=[ratI(990,1000)[0],ratI(1010,1000)[1]];
let done=false;
function regular(A){
 const palette=A.palette;
 if(palette[1][1]>=ratI(1,100)[0])return false;
 if(!palette.every((v,i)=>i===1||[bandsReg,bandHi].some(B=>inside(v,B))))return false;
 if(!done){bandsGram([bandsReg,bandHi]);done=true;}
 return true;
}

function run(){
 const lo=ratI(3,10)[0],hi=ratI(1,2)[1];
 let tests=0,depth=0,phase=0,leafs=0,aperture=0,pent=0;
 const todo=[[[lo,hi],[0n,ratI(1,2)[1]],0]];
 while(todo.length){
  const [T,s,d]=todo.pop();tests++;depth=Math.max(depth,d);
  if(T[0]>ratI(499,1000)[1]&&T[1]-s[0]<ratI(6,100)[0]){aperture++;continue;}
  const a=angle(T,s);
  if(!a){phase++;continue;}
  if(regular(a)){pent++;continue;}
  if(!leaf(a)){leafs++;continue;}
  if(d>=60||tests>200000)throw Error("unresolved cell "+T.map(x=>Number(x)/Number(S)).join(",")+" / "+s.map(x=>Number(x)/Number(S)).join(","));
  if(T[1]-T[0]>s[1]-s[0]){const m=(T[0]+T[1])/2n;todo.push([[T[0],m],s,d+1],[[m,T[1]],s,d+1]);}
  else {const m=(s[0]+s[1])/2n;todo.push([T,[s[0],m],d+1],[T,[m,s[1]],d+1]);}
 }
 console.log("directed visits "+tests+" maximum depth "+depth);
 console.log("phase rejects "+phase+" contact-leaf rejects "+leafs+" saturated "+aperture+" pentagon "+pent+" unresolved 0");
}
run();
