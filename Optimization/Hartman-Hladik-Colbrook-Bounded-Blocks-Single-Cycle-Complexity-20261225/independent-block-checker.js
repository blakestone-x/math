'use strict';const assert=require('node:assert/strict');
const sign=x=>x>0n?1:x<0n?-1:0;
const cross=(a,b)=>a[0]*b[1]-a[1]*b[0],dot=(a,b)=>a[0]*b[0]+a[1]*b[1],zero=a=>a[0]==0n&&a[1]==0n;
function contains(S,w){
 if(zero(w)){
  if(S.some(zero))return true;
  for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++)if(!zero(S[i])&&!zero(S[j])&&cross(S[i],S[j])===0n&&dot(S[i],S[j])<0n)return true;
  for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++)for(let k=j+1;k<S.length;k++){
   let a=cross(S[j],S[k]),b=cross(S[k],S[i]),c=cross(S[i],S[j]);
   if((a>=0n&&b>=0n&&c>=0n&&a+b+c>0n)||(a<=0n&&b<=0n&&c<=0n&&a+b+c<0n))return true;
  }return false;
 }
 for(const v of S)if(!zero(v)&&cross(v,w)===0n&&dot(v,w)>0n)return true;
 for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++){
  let d=cross(S[i],S[j]);if(d!==0n&&d*cross(w,S[j])>=0n&&d*cross(S[i],w)>=0n)return true;
 }return false;
}
function compress(V){let S=[];for(let w of V){if(contains(S,w))continue;S.push(w);if(S.length>4){let i=S.findIndex((v,j)=>contains(S.filter((_,k)=>k!==j),v));assert(i>=0);S.splice(i,1);}}for(let w of V)assert(contains(S,w));return S;}
function det(A){let n=A.length;if(!n)return 1n;let D=0n;for(let j=0;j<n;j++)if(A[0][j]!==0n)D+=(j%2?-1n:1n)*A[0][j]*det(A.slice(1).map(r=>r.filter((_,k)=>k!==j)));return D;}
let seed=4001;function rnd(m){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%m;}
function makeTree(){let n=1,children=[];for(let i=0;i<7;i++)children.push([]);while(n<7&&(n===1||rnd(4)!==0)){let v=rnd(n),k=1+rnd(Math.min(3,7-n));const ids=[v];for(let i=0;i<k;i++)ids.push(n++);children[v].push(ids);}
 const A=Array.from({length:n},()=>Array.from({length:n},()=>[0n]));for(let i=0;i<n;i++){A[i][i]=[BigInt(rnd(7)-3)];if(rnd(2))A[i][i].push(BigInt(rnd(7)-3));}
 for(let v=0;v<n;v++)for(const ids of children[v])for(let i of ids)for(let j of ids)if(i!==j){A[i][j]=[BigInt(rnd(7)-3)];if(rnd(6)===0)A[i][j].push(BigInt(rnd(7)-3));}
 return{A,children,n};}
function cart(L,fn){function f(i,st){if(i===L.length)fn(st);else for(const v of L[i])f(i+1,[...st,v]);}f(0,[]);}
function dp(A,C,v,useComp=true){
 const comp=V=>useComp?compress(V):V;let V=[[1n,0n]];
 for(const ids of C[v]){
  const ch=ids.slice(1).map(u=>dp(A,C,u,useComp)),off=[];for(let i=0;i<ids.length;i++)for(let j=0;j<ids.length;j++)if(i!==j)off.push([i,j]);
  let B=[];cart([...ch,...off.map(([i,j])=>A[ids[i]][ids[j]])],choice=>{
   let k=ids.length,cp=choice.slice(0,k-1),m=Array.from({length:k},()=>Array(k).fill(0n));for(let h=0;h<off.length;h++){let [i,j]=off[h];m[i][j]=choice[k-1+h]*(i===0?1n:cp[i-1][1]);}
   for(let i=1;i<k;i++)m[i][i]=cp[i-1][0];
   m[0][0]=0n;let R=-det(m);m[0][0]=1n;let P=det(m)+R;B.push([P,R]);
  });B=comp(B);let next=[];for(let [p,r] of V)for(let [q,s] of B)next.push([p*q,r*q+p*s]);V=comp(next);
 }return comp(V.flatMap(([p,r])=>A[v][v].map(a=>[a*p-r,p])));
}
let checked=0,ends=0;
for(let t=0;t<200;t++){const {A,children,n}=makeTree(),flat=A.flat();let C=dp(A,children,0),sg=new Set(),brute=[];cart(flat,vals=>{let mat=Array.from({length:n},(_,i)=>vals.slice(i*n,(i+1)*n));sg.add(sign(det(mat)));ends++;});
 let reduced=new Set(C.map(w=>sign(w[0])));let reg=S=>S.size===1&&!S.has(0);assert.equal(reg(sg),reg(reduced));checked++;}
console.log('PASS',checked,'random bounded-block instances',ends,'matrix endpoints');
