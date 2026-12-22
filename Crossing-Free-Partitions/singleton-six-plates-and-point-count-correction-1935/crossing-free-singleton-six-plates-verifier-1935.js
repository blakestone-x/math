// Exact rational checker: crossing-free isolated partition in dimension 2k-3.
"use strict";
const abs=x=>x<0n?-x:x;
function gcd(a,b){a=abs(a);b=abs(b);while(b)[a,b]=[b,a%b];return a||1n;}
function F(n,d=1n){n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero denominator");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return[n/g,d/g]}
const zero=F(0),one=F(1),add=(a,b)=>F(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>F(a[0]*b[0],a[1]*b[1]),div=(a,b)=>F(a[0]*b[1],a[1]*b[0]),ab=a=>[abs(a[0]),a[1]],eq=(a,b)=>a[0]===b[0]&&a[1]===b[1],lt=(a,b)=>a[0]*b[1]<b[0]*a[1],sum=a=>a.reduce(add,zero),max=a=>a.reduce((x,y)=>lt(x,y)?y:x,zero),min=a=>a.reduce((x,y)=>lt(x,y)?x:y),V=(x,n)=>Array(n).fill(x),norm=a=>max(a.map(ab)),scale=(a,x)=>a.map(y=>mul(y,x)),plus=(a,b)=>a.map((x,i)=>add(x,b[i])),minus=(a,b)=>a.map((x,i)=>sub(x,b[i])),ceil=a=>F((a[0]+a[1]-1n)/a[1]),require=(ok,msg)=>{if(!ok)throw Error(msg)};
function solve(A,b){let n=A.length,M=A.map((a,i)=>[...a,b[i]]);for(let j=0;j<n;j++){let h=M.findIndex((a,i)=>i>=j&&a[j][0]!==0n);require(h>=0,"singular");[M[j],M[h]]=[M[h],M[j]];let q=M[j][j];M[j]=M[j].map(x=>div(x,q));for(let h=0;h<n;h++)if(h!==j){let q=M[h][j];M[h]=M[h].map((x,i)=>sub(x,mul(q,M[j][i])));}}return M.map(a=>a[n]);}

// Six cube-face triangular plates with singleton points.
const C=[[1,0,0],[-1,0,0],[0,0,1],[0,0,-1],[0,1,0],[0,-1,0]].map(x=>x.map(v=>F(v)));
const U=[[0,1,2],[0,1,-2],[1,2,0],[1,-2,0],[2,0,1],[-2,0,1]].map(x=>x.map(v=>F(v)));
const w=F(3,4),L=F(100);
function point(i,t,v){let s=i%2===0?one:neg(one);return i<2?[s,t,add(mul(F(2),mul(s,t)),v)]:i<4?[t,add(mul(F(2),mul(s,t)),v),s]:[add(mul(F(2),mul(s,t)),v),s,t]}
function par(i,p){let s=i%2===0?one:neg(one);return i<2?[p[1],sub(p[2],mul(F(2),mul(s,p[1])))]:i<4?[p[0],sub(p[1],mul(F(2),mul(s,p[0])))]:[p[2],sub(p[0],mul(F(2),mul(s,p[2])))]}
const P=Array.from({length:6},(_,i)=>[point(i,neg(L),neg(w)),point(i,L,neg(w)),point(i,L,mul(F(3),w))]);
function bary(i,p){let [t,v]=par(i,p),a=div(sub(one,div(t,L)),F(2)),c=div(add(v,w),mul(F(4),w)),b=sub(sub(one,a),c);return[a,b,c]}
function inside(i,p){let a=bary(i,p);return a.every(x=>x[0]>0n)}
function eqv(a,b){return a.every((x,i)=>eq(x,b[i]))}
function checkBary(i,p){let a=bary(i,p);require(a.every(x=>x[0]>0n),"bary signs");require(eq(sum(a),one),"bary sum");let r=V(zero,3);P[i].forEach((x,j)=>r=plus(r,scale(x,a[j])));require(eqv(r,p),"bary point");return a}
let count=0,minBary=one,maxAlpha=zero,wit=[];
for(let i=0;i<6;i++)for(let h=0;h<3;h++)for(let j=0;j<6;j++)if(j!==i){let p=P[i][h],found=false;for(let m=0;m<6;m++)if(m!==i&&m!==j){let a=minus(p,C[j]),b=U[j],c=scale(U[m],F(-1)),mat=Array.from({length:3},(_,d)=>[a[d],b[d],c[d]]),x;try{x=solve(mat,minus(C[m],C[j]))}catch{continue}let [alpha,H,Z]=x;if(!lt(zero,alpha)||!lt(alpha,one))continue;let q=plus(C[j],scale(U[j],div(H,sub(one,alpha)))),r=plus(C[m],scale(U[m],Z));if(!inside(j,q)||!inside(m,r))continue;require(eqv(plus(scale(p,alpha),scale(q,sub(one,alpha))),r),"crossing");let as=checkBary(j,q).concat(checkBary(m,r));for(let x of as)if(lt(x,minBary))minBary=x;if(lt(maxAlpha,alpha))maxAlpha=alpha;wit.push([i,h,j,m,alpha.map(String)]);found=true;count++;break}require(found,"donor move:"+[i,h,j])}
let single=0,smin=one,salpha=zero;
for(let i=0;i<6;i++)for(let h=0;h<3;h++){let p=P[i][h],ds=i<2?2:i<4?1:0,sign=p[ds][0]>0n?1:-1,m=ds===2?2+(sign<0?1:0):ds===1?4+(sign<0?1:0):(sign<0?1:0),alpha=div(F(sign),p[ds]),r=scale(p,alpha);require(m!==i&&lt(zero,alpha)&&lt(alpha,one),"singleton interval");for(let x of checkBary(m,r))if(lt(x,smin))smin=x;if(lt(salpha,alpha))salpha=alpha;single++}
console.log("PASS",count,single,"min donor bary",minBary.map(String),"max donor alpha",maxAlpha.map(String),"min singleton bary",smin.map(String),"max singleton alpha",salpha.map(String));
