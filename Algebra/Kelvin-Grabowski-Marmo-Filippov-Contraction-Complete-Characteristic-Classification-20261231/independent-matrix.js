"use strict";
function* sets(m,k,s=0,mask=0){if(k===0){yield mask;return;}for(let i=s;i<=m-k;i++)yield* sets(m,k-1,i+1,mask|(1<<i));}
const mod=(x,p)=>(x%p+p)%p;
function inv(x,p){let y=1;while(x*y%p!==1)y++;return y}
function rankTest(n,p){let k=n-1,e=k%2?-1:1,V=[...sets(2*n-1,k)],N=V.length;
 let a=V.map((x,i)=>Uint8Array.from(V.map((y,j)=>mod((i===j?1:0)-(! (x&y)?e:0),p)).concat(1)));let row=0;
 for(let j=0;j<N;j++){let i=row;while(i<N&&!a[i][j])i++;if(i===N)continue;[a[i],a[row]]=[a[row],a[i]];let d=inv(a[row][j],p);for(let t=j;t<=N;t++)a[row][t]=a[row][t]*d%p;for(let s=row+1;s<N;s++)if(a[s][j]){let f=a[s][j];for(let t=j;t<=N;t++)a[s][t]=mod(a[s][t]-f*a[row][t],p)}row++;}
 const solvable=!a.slice(row).some(x=>x[N]);return {n,p,N,rank:row,solvable};}
let small=[];for(let n=3;n<=6;n++)for(let p of [2,3,5,7]){const x=rankTest(n,p),expect=!(n%2&&p%2&&(n-1)%p===0);if(x.solvable!==expect)throw Error("matrix classification");small.push(x)}
let tests=0;for(let p of [3,5,7,11,13,17,19,23,29,31]){let bin=[1];for(let j=0;j<=256;j++){
 let a=i=>i===0?1:mod((1-i)*inv(2,p),p),z=0;for(let i=0;i<=j;i++)z=mod(z+(i%2?-1:1)*bin[i]*a(i),p);
 if(mod((1-j)*z,p)!==a(j))throw Error("lambda");
 tests++;bin=[1,...Array.from({length:j},(_,i)=>(bin[i]+bin[i+1])%p),1];
}}
console.log({small,lambdaRecurrenceTests:tests,pass:true});