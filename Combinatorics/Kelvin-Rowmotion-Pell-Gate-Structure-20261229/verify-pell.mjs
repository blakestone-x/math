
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

function marchPrefix(s,goal,a,b,d,D,initial=false){let count=0,events=0,zeros=0,log=[],hist=[Z,Z,Z,Z];while(!same(s,goal,D)||!events){if(events && ge(sub(hist[3],plus(k(C,24),111)),D))return {hist,count,events,zeros,log,threshold:true};if(events++>100)throw ['too long',s,goal];let [i,j,l]=s;if(!gt(i,Z,D)){if(!initial||events!==1||!same(s,[Z,Z,Z],D))throw ["early zero",s,goal];zeros++}if(!ge(sub(a,i),D)||!ge(sub(b,j),D)||!ge(sub(d,l),D)||!ge(sub(i,j),D)||!ge(sub(j,l),D)||!ge(l,D))throw ["invalid ideal",s]
let n=Number(gt(i,j,D))+Number(gt(j,l,D))+Number(gt(l,Z,D));
hist[n]=add(hist[n],One);if(n===1){count++;log.push(s)}
if(gt(i,j,D)&&gt(j,l,D)){
let m=min(min(sub(a,i),sub(b,j),D),sub(d,l),D);
if(gt(m,Z,D)){hist[3]=add(hist[3],plus(m,-1));s=s.map(x=>add(x,m));continue}
}
let p=gt(a,i,D)?plus(i,1):Z,q=gt(b,j,D)&&gt(i,j,D)?plus(j,1):Z,r=gt(d,l,D)&&gt(j,l,D)?plus(l,1):Z;
s=[max(max(p,q,D),r,D),max(q,r,D),r]
}return {hist,count,events,zeros,log}}

const domain={c0:100,L:[0,0],U:[0,0]};
const X=march([Z,Z,Z],[Z,Z,Z],plus(k(C,3),27),plus(k(C,2),21),C,domain,true);
const Y=marchPrefix([Z,Z,Z],[Z,Z,Z],plus(k(C,3),14),plus(k(C,2),21),plus(C,13),domain,true);
if(JSON.stringify(X.hist)!==JSON.stringify([v(0,0,1),v(0,0,6),v(0,0,57),v(24,0,110)])||!Y.threshold||!ge(sub(Y.hist[3],plus(X.hist[3],1)),domain))throw Error("affine dominance failed");
function E(a,b,c){let i=0,j=0,k=0,h=[0,0,0,0];do{h[(i>j)+(j>k)+(k>0)]++;let p=i<a?i+1:0,q=j<b&&i>j?j+1:0,r=k<c&&j>k?k+1:0;k=r;j=Math.max(q,r);i=Math.max(p,q,r)}while(i||j||k);return h}
for(let c=7;c<=99;c++)if(E(3*c+27,2*c+21,c).join(",")===E(3*c+14,2*c+21,c+13).join(","))throw Error("small equality");
function F(a,b,c){const N=a+b+c,Q=a*b-b*(b+1)/2,K=Q+c*(N-c)-c*(c+1),T6=c*(6*Q-3*a*(c+1)+(c+1)*(c+2));if(T6%6!==0)throw Error('nonintegral T');return [N,K,T6/6]}
let longest=0,pell=0;
for(let w=1;w<=99;w+=2)for(let n=w;n<=300;n++){if((w*w-1)%n!==0||6*n*(n-w)<w*w-1)continue;let a=(7*n-1)/2-(w*w-1)/(12*n);if(!Number.isInteger(a))continue;let b=(6*n-1+w)/2,c=(4*n-1-w)/2,b2=(6*n-1-w)/2,c2=(4*n-1+w)/2;if(F(a,b,c).join(",")!==F(a,b2,c2).join(","))throw Error("longest");longest++}
for(let [w,q] of [[1,1],[13,15],[181,209]])for(let sign of [-1,1])for(let c=w;c<=w+20;c++){let C=c+w/2,A=3*C+1,B=2*C+(1+sign*q)/2;if(B<C+w/2||A-w/2<B)continue;if(F(A+w/2,B,c).join(",")!==F(A-w/2,B,c+w).join(","))throw Error("Pell");pell++}
console.log(JSON.stringify({X:{hist:X.hist,events:X.events},Y:{hist:Y.hist,events:Y.events,threshold:Y.threshold},small_exact_comparisons:93,fixed_longest_pairs:longest,pell_pairs:pell},null,2));
