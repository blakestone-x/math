
"use strict";
const assert=(x,msg)=>{if(!x)throw Error(msg||'assertion failed')};
function graphs(n,maxm){
 let es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)es.push([i,j]);let out=[];
 for(let m=0;m<1<<es.length;m++){let E=es.filter((_,i)=>(m>>>i)&1);if(E.length<=maxm)out.push({n,E});}return out;
}
function comps(G,mask){
 const a=Array.from({length:G.n},(_,i)=>i);
 const f=x=>{while(a[x]!==x){x=a[x]}return x};
 for(let k=0;k<G.E.length;k++)if((mask>>>k)&1){let[u,v]=G.E[k];a[f(u)]=f(v);}
 return a.map((_,i)=>f(i));
}
function add(P,Q){let R=Array(Math.max(P.length,Q.length)).fill(0n);for(let i=0;i<P.length;i++)R[i]+=P[i];for(let i=0;i<Q.length;i++)R[i]+=Q[i];return R;}
function mul(P,Q){let R=Array(P.length+Q.length-1).fill(0n);for(let i=0;i<P.length;i++)for(let j=0;j<Q.length;j++)R[i+j]+=P[i]*Q[j];return R;}
function pow(P,n){let R=[1n];for(let i=0;i<n;i++)R=mul(R,P);return R;}
function monom(k){return [...Array(k).fill(0n),1n];}
function binom(n,k){let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-k+i)/BigInt(i);return x;}
function trimmed(P){while(P.length>1&&P[P.length-1]===0n)P.pop();return P.join(',')}
function direct(G){
 let P=Array(G.n+1).fill(0n);
 for(let mask=0;mask<1<<G.E.length;mask++){let C=comps(G,mask),ok=true;for(let k=0;k<G.E.length;k++){let[u,v]=G.E[k];if(!((mask>>>k)&1)&&C[u]===C[v]){ok=false;break}}if(ok)P[new Set(C).size]++;}
 return P;
}
function lift(G,l,t=1){
 let n=G.n,E=[];
 for(const[u,v] of G.E)for(let j=0;j<t;j++){let w=u;for(let k=1;k<l;k++){let z=n++;E.push([w,z]);w=z}E.push([w,v]);}
 return {n,E};
}
function formula(G,active,inside,outside){
 let P=[0n];
 for(let mask=0;mask<1<<G.E.length;mask++){let C=comps(G,mask),a=0,i=0,j=0;for(let k=0;k<G.E.length;k++){let[u,v]=G.E[k];if((mask>>>k)&1)a++;else if(C[u]===C[v])i++;else j++;}
 P=add(P,mul(monom(new Set(C).size),mul(pow(active,a),mul(pow(inside,i),pow(outside,j)))));}
 return P;
}
function val(P,x){let y=0n;for(let i=P.length-1;i>=0;i--)y=y*x+P[i];return y;}
function neg(x){return x%2?-1n:1n;}
let sub=0,thick=0,spec=0;
const gs=[...Array.from({length:5},(_,i)=>graphs(i,4)).flat(),{n:2,E:[[0,1],[0,1]]},{n:3,E:[[0,1],[0,1],[1,2],[0,2]]}];
for(const G of gs){
 for(const l of [2,3]){let X=Array.from({length:l},(_,i)=>binom(l,i+1)),Y=X.slice();Y[0]-=BigInt(l);
 let H=lift(G,l),P=direct(H),F=formula(G,[1n],Y,X);assert(trimmed(P)===trimmed(F),"subdivision");sub++;
 if(l===2&&G.n>0&&new Set(comps(G,(1<<G.E.length)-1)).size===1){
   let z=0n;for(let m=0;m<1<<G.E.length;m++)if(new Set(comps(G,m)).size===1){let a=0;for(let k=0;k<G.E.length;k++)a+=(m>>>k)&1;z+=(-2n)**BigInt(G.E.length-a);}
   assert(val(P,-2n)===-2n*z,"root of unity");spec++;
 }}
 for(const t of [1,2]){let A=pow([1n,1n],t);A[t]-=1n;let H=lift(G,2,t),P=direct(H),F=formula(G,A,monom(t),pow([2n,1n],t));
 assert(trimmed(P)===trimmed(F),"parallel paths");thick++;
 if(t===2){let z=0n;for(let m=0;m<1<<G.E.length;m++){let a=0;for(let k=0;k<G.E.length;k++)a+=(m>>>k)&1;z+=neg(a+new Set(comps(G,m)).size);}assert(val(P,-1n)===z,"minus-one");spec++;}
 }
}
console.log("PASS subdivision polynomial",sub,"parallel path polynomial",thick,"negative special identities",spec);
