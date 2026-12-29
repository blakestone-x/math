
const v=(c=0,t=0,z=0)=>[c,t,z], C=v(1),T=v(0,1),Z=v(),One=v(0,0,1);
const add=(a,b)=>a.map((x,i)=>x+b[i]), neg=a=>a.map(x=>-x), sub=(a,b)=>add(a,neg(b)), k=(a,n)=>a.map(x=>x*n), plus=(a,n)=>add(a,v(0,0,n));
const ev=(a,c,t)=>a[0]*c+a[1]*t+a[2];
const ge=(a,D)=>{for(let l of [D.L,D.U]){if(ev(a,D.c0,l[0]*D.c0+l[1])<0||a[0]+a[1]*l[0]<0)return false}return true};
const eq=(a,b,D)=>ge(sub(a,b),D)&&ge(sub(b,a),D);
const gt=(a,b,D)=>{let x=sub(a,b);if(ge(plus(x,-1),D))return true;if(ge(neg(x),D))return false;throw ['mixed gt',a,b,D]};
const min=(a,b,D)=>{if(ge(sub(b,a),D))return a;if(ge(sub(a,b),D))return b;throw ['mixed min',a,b,D]};
const max=(a,b,D)=>neg(min(neg(a),neg(b),D));
const same=(s,t,D)=>s.every((x,i)=>eq(x,t[i],D));
function march(s,goal,a,b,d,D,initial=false){let count=0,events=0,zeros=0,log=[],hist=[Z,Z,Z,Z];while(!same(s,goal,D)||!events){if(events++>100)throw ['too long',s,goal];let [i,j,l]=s;if(!gt(i,Z,D)){if(!initial||events!==1||!same(s,[Z,Z,Z],D))throw ["early zero",s,goal];zeros++}if(!ge(sub(a,i),D)||!ge(sub(b,j),D)||!ge(sub(d,l),D)||!ge(sub(i,j),D)||!ge(sub(j,l),D)||!ge(l,D))throw ["invalid ideal",s]
let n=Number(gt(i,j,D))+Number(gt(j,l,D))+Number(gt(l,Z,D));
hist[n]=add(hist[n],One);if(n===1){count++;log.push(s)}
if(gt(i,j,D)&&gt(j,l,D)){
let m=min(min(sub(a,i),sub(b,j),D),sub(d,l),D);
if(gt(m,Z,D)){hist[3]=add(hist[3],plus(m,-1));s=s.map(x=>add(x,m));continue}
}
let p=gt(a,i,D)?plus(i,1):Z,q=gt(b,j,D)&&gt(i,j,D)?plus(j,1):Z,r=gt(d,l,D)&&gt(j,l,D)?plus(l,1):Z;
s=[max(max(p,q,D),r,D),max(q,r,D),r]
}return {hist,count,events,zeros,log}}
function go(w,d){let a=plus(k(C,3),-1+w),b=plus(k(C,2),-1+d),c=plus(C,-w),D={c0:10,L:[0,0],U:[0,0]},P,Q,st,en,dir;
// state anchors w0d0: t=5..c−2; w1d0 same; w0d1: t=c−1..5; w1d1: t=c..4
if(!d){P=plus(C,3);st=v(0,0,5);en=plus(C,-1);dir=1}
else {P=plus(C,2);st=plus(C,w?0:-1);en=v(0,0,w?3:4);dir=-1}
let goal=[P,st,Z],pre=march([Z,Z,Z],goal,a,b,c,D,true),tail=march([P,en,Z],[Z,Z,Z],a,b,c,D);
let DL={c0:10,L:dir===1?[0,5]:[0,w?4:5],U:dir===1?[1,-2]:[1,w?0:-1]};
let hi=DL.U,lo=DL.L;let loop=[];for(let du of [{...DL,L:lo,U:lo},{...DL,L:[lo[0],lo[1]+1],U:[hi[0],hi[1]-1]},{...DL,L:hi,U:hi}])loop.push(march([P,T,Z],[P,plus(T,dir),Z],a,b,c,du));
return {w,d,pre,loop,tail}
}

for(let w=0;w<2;w++)for(let d=0;d<2;d++){
 const o=go(w,d);
 console.log(JSON.stringify({w,d,p:o.pre.hist,loops:o.loop.map(x=>x.hist),s:o.tail.hist,counts:[o.pre.events,...o.loop.map(x=>x.events),o.tail.events]}));
}
function E(c,w,d){let a=3*c-1+w,b=2*c-1+d,z=c-w,i=0,j=0,k=0,h=[0,0,0,0];do{h[(i>j)+(j>k)+(k>0)]++;let p=i<a?i+1:0,q=j<b&&i>j?j+1:0,r=k<z&&j>k?k+1:0;k=r;j=Math.max(q,r);i=Math.max(p,q,r)}while(i||j||k);return h}
for(let c=2;c<=9;c++)console.log(c,E(c,0,0),E(c,1,0),E(c,0,1),E(c,1,1))
