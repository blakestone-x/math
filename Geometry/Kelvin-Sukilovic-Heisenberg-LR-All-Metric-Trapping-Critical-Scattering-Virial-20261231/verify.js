
'use strict';
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){let t=a%b;a=b;b=t}return a};
const Q=(n,d=1n)=>{n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero divisor");if(d<0n){n=-n;d=-d}let g=gcd(n,d);return [n/g,d/g]};
const A=(x,y)=>Q(x[0]*y[1]+x[1]*y[0],x[1]*y[1]),N=x=>Q(-x[0],x[1]),S=(x,y)=>A(x,N(y)),M=(x,y)=>Q(x[0]*y[0],x[1]*y[1]),D=(x,y)=>Q(x[0]*y[1],x[1]*y[0]);
const eq=(x,y,msg)=>{if(x[0]!==y[0]||x[1]!==y[1])throw Error(msg+' '+x+' != '+y)};
const one=Q(1),zero=Q(0),two=Q(2),four=Q(4),sum=a=>a.reduce(A,zero),sq=x=>M(x,x);
const cA=(x,y)=>[A(x[0],y[0]),A(x[1],y[1])],cS=(x,y)=>[S(x[0],y[0]),S(x[1],y[1])],cScale=(x,a)=>x.map(v=>M(v,a)),cI=x=>[N(x[1]),x[0]];
const re=(x,y)=>A(M(x[0],y[0]),M(x[1],y[1])),im=(x,y)=>S(M(x[0],y[1]),M(x[1],y[0])),norm=x=>re(x,x);
let rng=1327;function rv(){rng=(Math.imul(rng,1664525)+1013904223)>>>0;return rng}
const rand=(m)=>rv()%m;
let cases=0,checks=0;
for(let n=1;n<=7;n++)for(let trial=0;trial<200;trial++){
 let sig=Array.from({length:n},()=>Q(1+rand(8),1+rand(9))),tau=Q(1+rand(8),1+rand(9)),C=Q(rand(13)-6,1+rand(7));
 let z=Array.from({length:n},()=>[Q(rand(17)-8,1+rand(5)),Q(rand(17)-8,1+rand(5))]),u=Array.from({length:n},()=>[Q(rand(17)-8,1+rand(5)),Q(rand(17)-8,1+rand(5))]);
 let p=u.map((v,j)=>cS(v,cScale(cI(z[j]),D(C,two))));
 let R=sum(z.map((v,j)=>D(norm(v),sig[j]))),I=sum(z.map((v,j)=>D(im(v,u[j]),sig[j]))),W=A(one,M(tau,R)),d=A(D(C,two),M(tau,I)),a=D(d,W);
 let U=sum(u.map((v,j)=>D(norm(v),sig[j]))),P=sum(p.map((v,j)=>D(norm(v),sig[j]))),L=sum(z.map((v,j)=>D(im(v,p[j]),sig[j])));
 let H2=S(P,D(M(tau,sq(L)),W)),delta=S(H2,D(sq(C),M(four,tau))),K=A(U,D(M(sq(d),R),W));
 eq(K,A(H2,A(M(C,I),M(tau,sq(I)))),"K H identity");eq(K,A(delta,D(sq(d),tau)),"delta K identity");checks+=2;
 let zd=z.map((v,j)=>cScale(cS(u[j],cScale(cI(v),a)),D(one,sig[j]))),ud=zd.map(v=>cScale(cI(v),N(a)));
 for(let j=0;j<n;j++){eq(A(im(zd[j],u[j]),im(z[j],ud[j])),zero,"I_j derivative");checks++}
 let Sd=M(two,sum(z.map((v,j)=>M(sig[j],re(v,zd[j])))));
 eq(Sd,M(two,sum(z.map((v,j)=>re(v,u[j])))),"first virial");checks++;
 let Sdd=M(two,sum(z.map((v,j)=>A(re(zd[j],u[j]),re(v,ud[j])))));
 eq(Sdd,M(two,A(delta,D(sq(a),tau))),"second virial");checks++;
 let Ud=M(two,sum(u.map((v,j)=>D(re(v,ud[j]),sig[j])))),Rd=M(two,sum(z.map((v,j)=>D(re(v,zd[j]),sig[j]))));
 let Kd=A(Ud,D(M(sq(d),Rd),sq(W)));
 eq(Kd,zero,"K derivative");checks++;cases++;
}
console.log({cases,checks,status:'PASS'});

