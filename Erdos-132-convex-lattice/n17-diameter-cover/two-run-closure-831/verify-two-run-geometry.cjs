'use strict';
const assert=require('node:assert/strict');
const BITS=80n,SIG=1n<<BITS,MAX=(a,b)=>a>b?a:b,MIN=(a,b)=>a<b?a:b;
const floor=(a,b)=>{assert(b>0n);let q=a/b;return a<0n&&a%b?q-1n:q},ceil=(a,b)=>-floor(-a,b);
function cv(x){if(typeof x==='bigint')return x;let n=x*4;assert(Number.isSafeInteger(n));return BigInt(n)*(SIG/4n);}
const I=x=>[cv(x),cv(x)], K0=I(0),K1=I(1),plus=(a,b)=>[a[0]+b[0],a[1]+b[1]],minus=(a,b)=>[a[0]-b[1],a[1]-b[0]],times=(a,b)=>{let p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];return[floor(p.reduce(MIN),SIG),ceil(p.reduce(MAX),SIG)]},scale=(a,c)=>times(a,I(c)),sq=a=>{let x=a[0]**2n,y=a[1]**2n;return[a[0]<=0n&&a[1]>=0n?0n:floor(MIN(x,y),SIG),ceil(MAX(x,y),SIG)]},over=(a,b)=>{assert(b[0]>0n);return times(a,[floor(SIG**2n,b[1]),ceil(SIG**2n,b[0])]);},cut=(a,l,h)=>[MAX(a[0],cv(l)),MIN(a[1],cv(h))],ok=a=>a[0]<=a[1],ov=(a,b)=>MAX(a[0],b[0])<=MIN(a[1],b[1]);
function isqrt(x){assert(x>=0n);if(x<2n)return x;let a=1n<<BigInt((x.toString(2).length+1)>>1);for(;;){let b=(a+x/a)>>1n;if(b>=a)return a;a=b;}}
function root(a){assert(ok(a)&&a[1]>=0n);let lo=isqrt(MAX(a[0],0n)*SIG),r=isqrt(a[1]*SIG);return[lo,r*r==a[1]*SIG?r:r+1n];}
const pc=n=>Array.from({length:n},(_,i)=>i),plusP=(p,q)=>[plus(p[0],q[0]),plus(p[1],q[1])],minusP=(p,q)=>[minus(p[0],q[0]),minus(p[1],q[1])],scaleP=(p,t)=>p.map(x=>times(x,t)),multP=(p,q)=>[minus(times(p[0],q[0]),times(p[1],q[1])),plus(times(p[0],q[1]),times(p[1],q[0]))],dist=(p,q)=>{let v=minusP(p,q);return plus(sq(v[0]),sq(v[1]));};
function nlabels(L){let H=L.slice().sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0),prev,n=0;for(let a of H){if(a[1]<(SIG>>44n))return 9;if(prev!==undefined&&a[0]<=prev)continue;prev=a[1];if(++n>8)return n;}return n;}
const longBranches=[['eq'],...[[1,2],[1,3],[2,1],[2,3]].map(ab=>['rat', ...ab]),...[0,1,2,3,4].flatMap(t=>[-1,1].map(s=>['odd',t,s]))];
function longS(H,br){
 const h2=sq(H),z=over(scale(minus(K1,h2),2),plus(K1,h2)),sp=over(scale(H,2),plus(K1,h2)),c=scale(z,.5),C=[I(2),z],U=[I(1),z,minus(sq(z),K1)];for(let j=2;j<=6;j++)C[j]=minus(times(z,C[j-1]),C[j-2]);let w=I(.5);
 if(br[0]=='rat'){let a=U[br[1]-1],b=U[br[2]-1];w=over(a,plus(a,b));}
 if(br[0]=='odd'){let i=br[1],s=br[2],k=i<3?i+1:i-2,A=minus(K1,C[2*k]),B=C[5],disc=plus(sq(B),scale(A,4));if(disc[1]<0)return;let den=plus(minus(I(2),B),scale(root(disc),s));if(den[1]<2n*SIG)return;w=over(I(2),[MAX(den[0],2n*SIG),den[1]]);if(i>=3)w=minus(K1,w);}
 w=cut(w,0,1);if(!ok(w))return;const w1=cut(minus(K1,w),0,1),den=minus(K1,times(minus(I(2),z),times(w,w1)));if(den[0]<=0)throw 'norm';let v=over(scale(sp,2),root(den)),a=times(w,v),b=times(w1,v),K=times(z,times(a,b)),d2=cut(minus(K1,K),64n*SIG/81n,1);if(!ok(d2)||K[1]<(SIG>>22n)||a[1]<(SIG>>22n)||b[1]<(SIG>>22n))return;
 const A=times(z,a),B=times(z,b),E=times(minus(sq(z),K1),a),t2=minus(K1,times(minus(sq(z),K1),K));if([a,b,A,B,E].some(x=>sq(x)[0]>d2[1]))return;
 const hull=[sq(a),sq(b),sq(A),sq(B),sq(E),t2,d2,K1],tiny=times(sq(K),[SIG/4n,ceil(4n*SIG,9n)]);if(nlabels([...hull,tiny])>8)return;
 return {a,b,A,B,z,E,K,d2,t2,tiny,hull};
}
function shortS(g,k,sw){
 let {a,b,A,B,K,d2}=g,c,v,mu,t;
 if(k===5){mu=plus(K1,root(d2));c=t=root(over(K,mu));}
 else{[c,v]=[[a,B],[b,A],[A,b],[B,a],[root(K),root(K)]][k];let m=minus(minus(I(4),sq(c)),K),det=minus(sq(m),scale(sq(v),4));if(det[1]<0)return;let mu2=scale(plus(m,root(det)),.5);mu2=cut(mu2,2,4);if(!ok(mu2))return;mu=root(mu2);t=over(v,mu);}
 if(sw)[c,t]=[t,c];const X=times(mu,c),Y=times(mu,t),f2=minus(K1,times(minus(sq(mu),K1),K));if([c,t,X,Y].some(x=>sq(x)[0]>d2[1]))return;
 if(nlabels([...g.hull,g.tiny,sq(c),sq(t),sq(X),sq(Y),f2])>8)return;return {c,t,mu};
}
function chain(n,a,b,sg){
 function rot(x){let u=minus(K1,scale(sq(x),.5)),h=minus(K1,scale(sq(x),.25));return [u,scale(times(x,root(h)),sg)];}
 let ra=rot(a),rb=rot(b),step=[K1,K0],P=[[K0,K0]];for(let i=0;i<n;i++){P.push(plusP(P.at(-1),step));step=scaleP(multP(step,i%2?rb:ra),I(-1));}return P;
}
function makeP(g,sh,m,sg){
 const P=Array(15).fill(null),l=m?[13,5,12,4,11,3,10]:[12,5,13,6,14,7,0],s=m?[13,5,14,6,0,7]:[5,12,4,11,3,10],L=chain(6,g.a,g.b,1),B=chain(5,sh.c,sh.t,sg);
 for(let i=0;i<l.length;i++)P[l[i]]=L[i];for(let i=2;i<s.length;i++)P[s[i]]=m?B[i]:minusP([K1,K0],B[i]);return {P,l,s};
}
function caseLab(g,sh,m,sg,deep=2){
 let {P,l,s}=makeP(g,sh,m,sg);let tips=pc(15).filter(i=>P[i]),unit=[],isb=(i,j)=>unit.some(e=>e.includes(i)&&e.includes(j));for(let group of [l,s])for(let i=1;i<group.length;i++)if(!isb(group[i-1],group[i]))unit.push([group[i-1],group[i]]);
 let H=[...g.hull,g.tiny],D={};for(let [ix,i] of tips.entries())for(let j of tips.slice(ix+1)){if(isb(i,j))continue;let x=dist(P[i],P[j]);D[i+','+j]=x;if(x[0]>g.d2[1])return false;H.push(x);}
 if(!ov(D['0,10'],g.d2)&&!ov(D['3,7'],g.d2))return false;
 if(nlabels(H)>8)return false;if(!deep)return true;
 let zs=[];for(let p of tips){let N=unit.filter(e=>e.includes(p)).map(e=>e[0]+e[1]-p);for(let k=0;k<N.length;k++)for(let j=0;j<k;j++){let a=N[k],b=N[j],l2q=scale(dist(P[a],P[b]),.25),hh=root(cut(minus(K1,l2q),.5,1)),gg=root(cut(minus(g.d2,l2q),.5,1)),gain=over(g.K,times(hh,plus(hh,gg))),mid=scaleP(plusP(P[a],P[b]),I(.5)),Z=plusP(P[p],scaleP(minusP(mid,P[p]),gain)),Zdist=tips.map(i=>dist(Z,P[i]));if(Zdist.some(x=>x[0]>g.d2[1])||nlabels([...H,...Zdist])>8)continue;zs.push({Z,p,Zdist});}}
 for(let i=0;i<zs.length;i++)for(let j=0;j<i;j++)if(zs[i].p!=zs[j].p&&nlabels([...H,...zs[i].Zdist,...zs[j].Zdist,dist(zs[i].Z,zs[j].Z)])<=8)return true;return false;
}function exercise(m,b){let total=0,high=0,unknown=0;function go(x,y,k){if(x>=ceil(SIG,3n))return;y=MIN(y,ceil(SIG,3n));++total;high=Math.max(high,k);let g=longS([x,y],b);if(!g)return;
let cont=false;out:for(let a=0;a<6;a++)for(let sw=0;sw<(a===5?1:2);sw++){let sh=shortS(g,a,sw);if(!sh)continue;for(let sg of [-1,1])if(caseLab(g,sh,m,sg)){cont=true;break out;}}
if(!cont)return;if(k>=40){unknown++;return;}let h=(x+y)>>1n;assert(x<h&&h<y);go(x,h,k+1);go(h,y,k+1);}
for(let i=0;i<86;i++)go(BigInt(i)*SIG/256n,BigInt(i+1)*SIG/256n,8);
assert.equal(unknown,0);console.log(m,b.join(':'),total,high,unknown);}
for(let m of [0,5])for(let b of longBranches)exercise(m,b);