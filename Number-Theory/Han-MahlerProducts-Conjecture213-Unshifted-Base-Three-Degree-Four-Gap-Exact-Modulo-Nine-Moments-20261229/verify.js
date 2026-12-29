#!/usr/bin/env node
'use strict';
const assert=require('node:assert/strict');
// All-word proof uses only exact Z/9Z arithmetic and closure; finite det test optional sanity.

function verifyCF(){
 const m=x=>(x%3+3)%3;
 function trim(a){a=a.map(m);while(a.length&&!a.at(-1))a.pop();return a}
 function plus(a,b,s=1){return trim(Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0)+s*(b[i]??0)))}
 function times(a,b){if(!a.length||!b.length)return [];let c=Array(a.length+b.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return trim(c)}
 function div(a,b){a=trim(a);let q=[];while(a.length>=b.length){let d=a.length-b.length,v=m(a.at(-1)*b.at(-1));q[d]=v;a=plus(a,Array(d).fill(0).concat(b.map(c=>v*c)),-1);}return[trim(Array.from({length:q.length},(_,i)=>q[i]??0)),a]}
 const P=[2,0,2,1,0,1],D=[0,0,0,...P],sqrt=[1,1,2,0,1];
 assert(plus(D,times(sqrt,sqrt),-1).length<=4);
 let a=[],q=P,seen=new Map(),digits=[],pre,period;
 for(let i=0;i<50;i++){let k=JSON.stringify([a,q]);if(seen.has(k)){pre=seen.get(k);period=i-pre;break}seen.set(k,i);let digit=div(plus(a,sqrt),q)[0];digits.push(digit);let an=plus(times(digit,q),a,-1),[qn,rem]=div(plus(D,times(an,an),-1),q);assert.equal(rem.length,0);a=an;q=qn;}
 assert.deepEqual([pre,period],[2,6]);
 assert.deepEqual(digits,[[],[0,1],[2,2],[2,1],[1,1,2,0,1],[2,1],[2,2],[0,2]]);
 const ds=digits.slice(1);
 const MM=(A,B)=>A.map(row=>[0,1].map(j=>plus(times(row[0],B[0][j]),times(row[1],B[1][j]))));
 let M=[[[1],[]],[[],[1]]];for(let j=3;j<9;j++){let a=ds[1+(j-1)%6];M=MM([[a,[1]],[[1],[]]],M)}
 assert.deepEqual(plus(M[0][0],M[1][1]),[2,0,0,2,0,0,1,0,0,2]);
 assert.deepEqual(plus(times(M[0][0],M[1][1]),times(M[0][1],M[1][0]),-1),[1]);
 let q0=[],q1=[1],out=[];for(let i=0;i<9;i++){let a=ds[i===0?0:1+(i-1)%6],t=plus(times(a,q1),q0);q0=q1;q1=t;if(i===2||i===8)out.push(t)}
 assert.deepEqual(out,[[2,0,0,2],[0,0,0,1,0,0,0,0,0,0,0,0,1]]);
 console.log('CF preperiod 2, period 6, normal degree gaps 4,5,6 mod9; q3, q12 and period trace checked');
}
verifyCF();

const mod=x=>(x%9+9)%9;
const W=22,MIN=-3,MAX=18,U=9,N=(U+1)*W;
const key=(u,w)=>u+','+w, dec=k=>k.split(',').map(Number);
function poly(a){let m=new Map;for(const [u,w,c]of a){let k=key(u,w);m.set(k,mod((m.get(k)||0)+c))}return clean(m)}
function clean(m){return new Map([...m].filter(([k,c])=>c))}
function add(A,B,s=1){let C=new Map(A);for(const[k,c]of B) C.set(k,mod((C.get(k)||0)+s*c));return clean(C)}
function mul(A,B){let C=new Map;for(const[k,c]of A){let [u,w]=dec(k);for(const[l,d]of B){let [v,t]=dec(l),j=key(u+v,w+t);C.set(j,mod((C.get(j)||0)+c*d))}}return clean(C)}
function pow(A,n){let C=poly([[0,0,1]]);while(n--)C=mul(C,A);return C}
const T=poly([[0,0,-1],[0,1,-1],[0,2,1],[0,3,-1]]);
const A=add(mul(T,T),poly([[0,0,1]]),-1),shift=(P,u,w)=>poly([...P].map(([k,c])=>{let [i,j]=dec(k);return[i+u,j+w,c]}));
const D=add(add(add(poly([[0,0,1]]),shift(A,1,0),-1),shift(A,2,0)),poly([[3,0,-1]]));
const Q0=poly([[0,0,-1],[0,1,-1]]),Q1=poly([[0,1,1],[0,4,1]]),Q2=add(mul(T,Q1),Q0,-1),S0=mul(Q0,Q0),S1=mul(Q1,Q1),S2=mul(Q2,Q2);
const num=add(add(S0,shift(add(S1,mul(A,S0),-1),1,0)),shift(add(add(S2,mul(A,S1),-1),mul(A,S0)),2,0));
const rho=poly([[0,0,1],[0,-2,-2],[0,-3,2],[0,-5,2]]);
const kernel=mul(pow(D,6),rho),init=mul(num,pow(D,2));
const ix=(u,w)=>u*W+w-MIN;
const edges=Array.from({length:3},()=>Array.from({length:N},()=>[]));
for(let u=0;u<=U;u++)for(let w=MIN;w<=MAX;w++)for(const[k,c]of kernel){let[i,j]=dec(k),a=u+i,b=w+j;if(b%3)continue;let d=a%3,ou=(a-d)/3,ow=b/3;if(ou>U||ow<MIN||ow>MAX)throw Error("bounds");edges[d][ix(u,w)].push([ix(ou,ow),c]);}
function initvec(a){let x=new Uint8Array(N+1);for(const[k,c]of mul(init,poly([[0,0,a],[0,-1,2]]))){let[u,w]=dec(k);if(u>U||w<MIN||w>MAX)throw Error("init bounds");x[ix(u,w)]=c;}x[N]=1;return x;}
const g=[1];for(let j=1;j<=MAX;j++){let i=Math.floor(j/3);g[j]=mod(j%3===0?g[i]+2*(g[i-1]??0):j%3===1?0:-2*g[i]+2*(g[i-1]??0))}
const val=[3,6,3,6],next=[[2,1,3],[3,1,2],[2,2,2],[3,3,3]];
function output(x,s){let z=-val[s]*x[N];for(let w=0;w<=MAX;w++)z+=x[ix(0,w)]*g[w];return mod(z)}
function trans(x,d){let y=new Uint8Array(N+1);y[N]=x[N];for(let i=0;i<N;i++)if(x[i])for(const[j,c]of edges[d][i])y[j]=mod(y[j]+x[i]*c);return y}
const B=Array.from({length:4},()=>Array(N+1)),Q=[],counts=[0,0,0,0],swaps=0;let sw=0,ann=0;const inv=a=>[0,1,5,0,7,2,0,4,8][a];
function insert(x,s){for(let i=0;i<x.length;i++)if(x[i]){let a=x[i],old=B[s][i];if(old&&(old.x[i]===1||a%3===0)){let c=old.x[i]===1?a:a/3;for(const j of old.idx)x[j]=mod(x[j]-c*old.x[j]);continue}let f=a%3?inv(a):a===6?2:1,idx=[];for(let j=i;j<x.length;j++)if(x[j]){x[j]=mod(x[j]*f);if(x[j])idx.push(j)}let row={x,idx};B[s][i]=row;Q.push([row,s]);counts[s]++;if(output(x,s)!==0)throw Error('nonzero output s='+s+' count='+counts+' output='+output(x,s));if(old){sw++;insert(old.x.slice(),s)}if(x[i]===3){ann++;insert(x.map(z=>mod(3*z)),s)}return}}
insert(initvec(1),0);insert(initvec(-2),1);
for(let at=0;at<Q.length;at++){let[row,s]=Q[at];for(let d=0;d<3;d++)insert(trans(row.x,d),next[s][d]);}
assert.deepEqual(counts,[1,3,13,13]); assert.equal(Q.length,30); assert.equal(sw,0); assert.equal(ann,26); console.log('all-word certificate:',{N,counts,total:Q.length,sw,ann,transitions:3*Q.length});

function directDetTests(Nmax=120){
 const m=x=>(x%27+27)%27,inv=a=>{for(let b=1;b<27;b++)if(m(a*b)===1)return b;throw Error('unit')};
 let g=[1];for(let j=1;j<=2*Nmax;j++){let i=Math.floor(j/3);g[j]=m(j%3===0?g[i]+2*(g[i-1]??0):j%3===1?0:-2*g[i]+2*(g[i-1]??0))}
 function det(n){let a=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>g[i+j])),s=1;
 for(let k=0;k<n;k++){let p=-1,q=-1;outer:for(let i=k;i<n;i++)for(let j=k;j<n;j++)if(a[i][j]%3){p=i;q=j;break outer}
 if(p<0){let d=n-k;if(d>=3)return 0;if(d===1)return m(s*a[k][k]);return m(s*(a[k][k]*a[k+1][k+1]-a[k][k+1]*a[k+1][k]));}
 if(p!==k){[a[p],a[k]]=[a[k],a[p]];s=m(-s)}if(q!==k){for(let i=0;i<n;i++)[a[i][q],a[i][k]]=[a[i][k],a[i][q]];s=m(-s)}
 let pivot=a[k][k],v=inv(pivot);s=m(s*pivot);for(let i=k+1;i<n;i++){let r=m(a[i][k]*v);for(let j=k+1;j<n;j++)a[i][j]=m(a[i][j]-r*a[k][j]);a[i][k]=0;}
 }return s;}
 for(let n=1;n<=Nmax;n++){let d=det(n),v=d%3?0:d%9?1:d%27?2:3,r=n%9;assert.equal(v,r===4||r===6?1:r===5?2:0);}
 console.log('independent direct determinant sanity n=1..'+Nmax+' passed (not all-n proof)');
}
directDetTests();

