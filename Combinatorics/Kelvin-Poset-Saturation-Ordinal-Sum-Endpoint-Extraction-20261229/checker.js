"use strict";
let seed=0x13579bdf;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function rel(n,edges){let A=Array.from({length:n},()=>Array(n).fill(false));for(let [i,j] of edges)A[i][j]=true;for(let k=0;k<n;k++)for(let i=0;i<n;i++)for(let j=0;j<n;j++)A[i][j] ||= A[i][k]&&A[k][j];return A}
function key(A){let n=A.length,best=Infinity,used=Array(n).fill(false),p=[];function go(){if(p.length===n){let v=0,k=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)v|=Number(A[p[i]][p[j]])<<k++;best=Math.min(best,v);return}for(let x=0;x<n;x++)if(!used[x]&&A.every((r,y)=>!r[x]||used[y])){p.push(x);used[x]=true;go();used[x]=false;p.pop()}}go();return n+":"+best}
function types(max){let d=new Map;for(let n=1;n<=max;n++){let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);for(let x=0;x<(1<<pairs.length);x++){let A=rel(n,pairs.filter((_,j)=>x>>j&1));d.set(key(A),A)}}return [...d.values()]}
function sum(P,Q){let m=P.length,n=Q.length;return Array.from({length:m+n},(_,i)=>Array.from({length:m+n},(_,j)=>i<m?(j<m?P[i][j]:true):(j<m?false:Q[i-m][j-m])))}
function max(A){return A.findIndex((_,j)=>A.every((r,i)=>i===j||r[j]))}
function min(A){return A.findIndex((r,i)=>r.every((x,j)=>i===j||x))}
function idx(mask,n){let a=[];for(let i=0;i<n;i++)if(mask>>i&1)a.push(i);return a}
let Pset=types(3),pairs=[];for(let P of Pset)for(let Q of Pset){let R=sum(P,Q),D=sum(P,[[false]]);pairs.push({p:key(P),q:key(Q),r:key(R),dot:key(D),pm:max(P)>=0,qm:min(Q)>=0})}
let hosts=[];for(let n=2;n<=8;n++){hosts.push(rel(n,Array.from({length:n-1},(_,i)=>[i,i+1])));hosts.push(rel(n,[]))}
hosts.push(Array.from({length:8},(_,i)=>Array.from({length:8},(_,j)=>i!==j&&(i&j)===i)));
for(let h=0;h<260;h++){let n=3+rnd(6),es=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rnd(5)<2)es.push([i,j]);hosts.push(rel(n,es))}
let cases=0,sats=0,ext1=0,ext2=0,removed1=0,removed2=0,out1=0,out2=0;
for(let A of hosts){let n=A.length,all=(1<<n)-1,map=new Map;for(let b=1;b<=all;b++){let ix=idx(b,n);if(ix.length>6)continue;let k=key(ix.map(i=>ix.map(j=>A[i][j])));if(!map.has(k))map.set(k,[]);map.get(k).push(b)}
const has=(b,k)=>(map.get(k)||[]).some(m=>(m&b)===m), sat=(b,k)=>!has(b,k)&&idx(all^b,n).every(i=>has(b|(1<<i),k));
for(let {p,q,r,dot,pm,qm} of pairs){if(!pm&&!qm)continue;for(let f=0;f<=all;f++){cases++;if(!sat(f,r))continue;sats++;
 if(pm){let g=f;for(let i of idx(f,n))if((map.get(p)||[]).some(m=>(m&f)===m&&(m>>i&1)&&idx(m,n).every(j=>j===i||A[j][i])))g&=~(1<<i);if(!sat(g,p))throw Error("max extraction");ext1++;removed1+=idx(f^g,n).length;out1+=idx(all^f,n).length;}
 if(qm){let g=f;for(let i of idx(f,n))if((map.get(p)||[]).some(m=>(m&f)===m&&idx(m,n).every(j=>A[j][i])))g&=~(1<<i);if(!sat(g,dot))throw Error("min extraction");ext2++;removed2+=idx(f^g,n).length;out2+=idx(all^f,n).length;}
}}
}
console.log(JSON.stringify({types:Pset.length,pairs:pairs.length,hosts:hosts.length,cases,sats,ext1,ext2,removed1,removed2,out1,out2}));
