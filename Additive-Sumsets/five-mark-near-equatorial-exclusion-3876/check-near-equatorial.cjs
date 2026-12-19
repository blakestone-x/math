"use strict";
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function Q(a,b=1){a=BigInt(a);b=BigInt(b);if(b<0){a=-a;b=-b}const d=gcd(a,b);return [a/d,b/d]}
const add=(a,b)=>Q(a[0]*b[1]+a[1]*b[0],a[1]*b[1]);
const neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b));
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]), sc=(a,n)=>Q(a[0]*BigInt(n),a[1]);
const abs=a=>a[0]<0n?neg(a):a, cmp=(a,b)=>a[0]*b[1]-a[1]*b[0];
const mx=(...q)=>q.reduce((a,b)=>cmp(a,b)>=0?a:b), mn=(...q)=>q.reduce((a,b)=>cmp(a,b)<=0?a:b);
const one=Q(1),zero=Q(0),half=Q(1,2),two=Q(2),R=h=>sub(one,mul(half,abs(h)));
function norm(s,[u,v,y]){
 const h=abs(y);
 return mx(h,add(abs(u),mul(half,h)),add(abs(v),mul(half,h)),
   mul(half,add(abs(add(u,v)),mul(add(one,s),h))),
   mul(half,add(abs(sub(u,v)),mul(sub(two,s),h))));
}
const minus=(a,b)=>a.map((z,i)=>sub(z,b[i]));
const height=(a,h)=>[a[0],a[1],h];
const wedge=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0]));
const eq=(a,b)=>cmp(a,b)===0n;
let contacts=0, scalarBounds=0, cover=0, interior=0,strip=0,sameSignStrip=0;
for(let si=0;si<=12;si++){
 const s=Q(si,24);
 const hs=mn(Q(2,3),Q(36,60-si));
 for(const i of [-11,-3,-1,0,1,3,11])for(const j of [-11,-3,-1,0,1,3,11]){
   const y1=Q(i,530), y2=Q(j,530), e=mx(abs(y1),abs(y2)), rd=R(sub(y1,y2)), m=mx(e,abs(sub(y1,y2)));
   for(const a of [Q(1,4),Q(1,2),Q(3,5)])for(const mode of [0,1,2]){
     let b1,b2,f1,f2,ax;
     if(mode===0){
       const b=sub(a,rd),delta=sub(one,rd),up=mn(delta,sub(one,a));
       b1=[R(y1),a,y1];b2=[R(y2),b,y2];
       f1=[one,add(a,up),zero];f2=[one,sub(b,sub(delta,up)),zero];ax=1;
     }else if(mode===1){
       b1=[R(y1),a,y1];b2=[sub(R(y1),rd),R(y2),y2];f1=[one,a,zero];f2=[zero,one,zero];ax=1;
     }else{
       b1=[R(y1),sub(R(y2),rd),y1];b2=[a,R(y2),y2];f1=[one,zero,zero];f2=[a,one,zero];ax=0;
     }
     if(![b1,b2,minus(b1,b2),f1,f2,minus(f1,f2)].every(b=>eq(norm(s,b),one)))throw Error("fixture contact");
     const err1=norm(s,minus(b1,f1)),err2=norm(s,minus(b2,f2));
     if(cmp(mx(err1,err2),add(e,m))>0n||cmp(add(err1,err2),add(sc(e,3),m))>0n)throw Error("flatten");
     const ar=abs(wedge(b1,b2));
     if(cmp(ar,sub(one,add(sc(e,2),m)))<0n||cmp(ar,one)>0n)throw Error("pair area");
     contacts++;
     for(const h of [Q(2,5),Q(1,2),Q(11,20),Q(17,30),Q(57,100),Q(3,5),Q(13,20)]){
       const r=R(h),P=sub(two,mul(add(one,s),h)),Qv=sub(two,mul(sub(two,s),h));
       const low=mx(neg(r),sub(r,Qv)), up=mn(r,sub(P,r));
       for(const v of [low,mul(add(low,up),half),up]){
          const w=[r,v,h];
          if(!eq(norm(s,w),one))throw Error("third contact");
          const det=abs(add(mul(h,wedge(b1,b2)),add(mul(y1,wedge(b2,w)),mul(y2,wedge(w,b1)))));
          if(cmp(det,add(h,sc(e,4)))>0n ||
             cmp(det,sub(mul(h,sub(one,m)),sc(e,4)))<0n)throw Error("height and determinant");
          scalarBounds++;
          let found=false;
          OUT:for(let k=-2;k<=2;k++)for(let l=-2;l<=2;l++)if(Math.abs(k)+Math.abs(l)<=3){
             const t=height(w.map((z,c)=>add(z,add(sc(f1[c],k),sc(f2[c],l)))),hs);
             if(cmp(abs(t[1-ax]),half)>0n||cmp(norm(s,t),one)>0n)continue;
             found=true;cover++;
             if(cmp(h,sub(hs,add(sc(e,8),sc(m,4))))<0n){
                const w0=w.map((z,c)=>add(z,add(sc(b1[c],k),sc(b2[c],l))));
                if(cmp(norm(s,w0),one)>=0n)throw Error("strict interior");
                interior++;
                if(cmp(e,Q(1,530))<=0n&&cmp(det,Q(14,25))<=0n)strip++;
                if(eq(m,e)&&cmp(e,Q(1,415))<=0n&&cmp(det,Q(14,25))<=0n)sameSignStrip++;
             }
             break OUT;
          }
          if(!found)throw Error("layer cover");
       }
     }
   }
 }
}
console.log({contacts,scalarBounds,cover,interior,strip,sameSignStrip});