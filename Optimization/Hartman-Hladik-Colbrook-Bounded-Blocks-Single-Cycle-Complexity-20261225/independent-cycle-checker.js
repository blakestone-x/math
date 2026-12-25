'use strict';const assert=require('node:assert/strict');
const bgcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a;};
function Q(n,d=1n){const g=bgcd(n,d);if(d<0n){n=-n;d=-d;}return[n/g,d/g];}
const mul=(a,b)=>Q(a[0]*b[0],a[1]*b[1]),add=(a,b)=>Q(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],div=(a,b)=>Q(a[0]*b[1],a[1]*b[0]),sub=(a,b)=>add(a,neg(b));
const sg=x=>x[0]>0n?1:x[0]<0n?-1:0;
const eq=(x,y)=>assert.deepEqual(x,y);
const one=Q(1n),zero=Q(0n);
function det(A){A=A.map(r=>r.slice());let p=one;for(let k=0;k<A.length;k++){
 let j=A.findIndex((r,i)=>i>=k&&sg(r[k])!==0);if(j<0)return zero;
 if(j!==k){[A[k],A[j]]=[A[j],A[k]];p=neg(p);}
 let pivot=A[k][k];p=mul(p,pivot);
 for(let i=k+1;i<A.length;i++){if(sg(A[i][k])===0)continue;let v=div(A[i][k],pivot);for(let j=k;j<A.length;j++)A[i][j]=sub(A[i][j],mul(v,A[k][j]));}
 }return p;}
let seed=91823;function rnd(m){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%m;}
let trials=0,ends=0;
for(let it=0;it<100;it++){
 let m=2+rnd(4),w=Array.from({length:m},()=>BigInt(1+rnd(15))),W=w.reduce((a,b)=>a+b,0n),d=Q(1n,10n*W*W),tau=sub(one,div(mul(d,d),Q(2n)));
 let yes=false,pos=false;for(let mask=0;mask<2**(m-1);mask++){
 let qs=Array.from({length:m-1},(_,i)=>Q(mask>>i&1?1n:-1n));
 let sig=1n,sum=w[m-1];for(let i=m-2;i>=0;i--){sig*=-qs[i][0];sum+=sig*w[i];}if(sum===0n)yes=true;
 let steps=[];let cur=one,prev=zero;
 for(let i=0;i<m;i++){let x=mul(d,Q(w[i])),xx=mul(x,x),c=div(sub(one,xx),add(one,xx)),s=div(mul(Q(2n),x),add(one,xx));
 steps.push([s,neg(c)],[div(neg(s),c),div(Q(-1n),c)]);if(i<m-1)steps.push([zero,qs[i]],[zero,Q(-1n)]);}
 let n=steps.length;for(let [a,b] of steps){[cur,prev]=[sub(mul(a,cur),mul(b,prev)),cur];}
 let A=Array.from({length:n},()=>Array(n).fill(zero));for(let i=0;i<n;i++){A[i][i]=steps[i][0];if(i+1<n)A[i][i+1]=one;if(i>0)A[i][i-1]=steps[i][1];}
 if(mask===0)eq(det(A),cur);A[n-1][0]=tau;eq(det(A),sub(cur,tau));if(sg(sub(cur,tau))>0)pos=true;ends++;
 }assert.equal(pos,yes);trials++;
}
console.log('PASS',trials,'integer PARTITION instances',ends,'exact rational cycle vertices');
