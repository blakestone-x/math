"use strict";
const A=(x,m)=>{if(!x)throw Error(m)};let seed=10942;const rnd=n=>(seed=(Math.imul(seed,1664525)+1013904223)>>>0)%n;
const stats={fixtures:0,bruteLifts:0,bVectors:0,feasible:0,balancedVertices:0,triangleChecks:0};
function perms(k){if(k===0)return [[]];return perms(k-1).flatMap(a=>Array.from({length:k},(_,i)=>[...a.slice(0,i),k-1,...a.slice(i)]))}
function check(F,n,k,a,l,u){const deg=Array(n).fill(0);for(const [v,w] of F){deg[v]++;deg[w]++}
const test=cnt=>{for(let v=0;v<n;v++)for(let i=0;i<k;i++){let s=+(i<a[v]);if(cnt[v][i]<l[v][s]||cnt[v][i]>u[v][s])return false}return true};
let choices=perms(k), brute=false;
function rec(i,cnt){if(i===F.length){stats.bruteLifts++;if(test(cnt))brute=true;return}const [v,w]=F[i];for(const p of choices){for(let j=0;j<k;j++){cnt[v][j]+=+(p[j]<a[w]);cnt[w][p[j]]+=+(j<a[v])}rec(i+1,cnt);for(let j=0;j<k;j++){cnt[v][j]-=+(p[j]<a[w]);cnt[w][p[j]]-=+(j<a[v])}}}rec(0,Array.from({length:n},()=>Array(k).fill(0)));
let B=[],sums=Array(n).fill(0),r=Array(n).fill(0);for(const [v,w] of F){r[v]+=a[w];r[w]+=a[v]}let win=null;
function go(i){if(i===F.length){stats.bVectors++;for(let v=0;v<n;v++)if(sums[v]<l[v][1]*a[v]||sums[v]>u[v][1]*a[v]||r[v]-sums[v]<l[v][0]*(k-a[v])||r[v]-sums[v]>u[v][0]*(k-a[v]))return;win=B.slice();return}
let [v,w]=F[i];for(let b=Math.max(0,a[v]+a[w]-k);b<=Math.min(a[v],a[w]);b++){B[i]=b;sums[v]+=b;sums[w]+=b;go(i+1);sums[v]-=b;sums[w]-=b}}go(0);
A(brute===!!win,"profile criterion");stats.fixtures++;
if(win){stats.feasible++;let S=F.map(e=>e.map(()=>null)),cnt=Array.from({length:n},()=>Array(k).fill(0));for(let v=0;v<n;v++){let c=[0,0];for(let j=0;j<F.length;j++)if(F[j].includes(v)){let h=F[j].indexOf(v),w=F[j][1-h],D=[[],[]];for(let s=0;s<=1;s++){let m=s?a[v]:k-a[v],off=s?0:a[v],q=s?win[j]:a[w]-win[j];A(q<=m,"cell capacity");for(let r=0;r<q;r++)D[s].push(off+(c[s]+r)%m);c[s]+=q}S[j][h]=D}}
for(let j=0;j<F.length;j++){let[v,w]=F[j],D=S[j][0],E=S[j][1],groups=(D,a)=>[D[1],Array.from({length:a},(_,i)=>i).filter(i=>!D[1].includes(i)),D[0],Array.from({length:k-a},(_,i)=>i+a).filter(i=>!D[0].includes(i))],X=groups(D,a[v]),Y=groups(E,a[w]);for(let [p,q] of [[0,0],[1,2],[2,1],[3,3]]){A(X[p].length===Y[q].length,"contingency");for(let i=0;i<X[p].length;i++){let x=X[p][i],y=Y[q][i];cnt[v][x]+=+(y<a[w]);cnt[w][y]+=+(x<a[v])}}}
A(test(cnt),"balanced construction");stats.balancedVertices+=n*k}}
for(let n=2;n<=4;n++)for(let k=1;k<=3;k++)for(let j=0;j<40;j++){let F=[];for(let v=0;v<n;v++)for(let w=v+1;w<n;w++)if(rnd(2)&&F.length<4)F.push([v,w]);let a=Array.from({length:n},()=>rnd(k+1)),l=[],u=[];for(let v=0;v<n;v++){let d=F.filter(e=>e.includes(v)).length;l[v]=[rnd(d+1),rnd(d+1)];u[v]=l[v].map(x=>x+rnd(d-x+1))}check(F,n,k,a,l,u)}
for(let k of [2,4]){check([[0,1],[1,2],[0,2]],3,k,[k/2,k/2,k/2],[[1,1],[1,1],[1,1]],[[1,1],[1,1],[1,1]]);stats.triangleChecks++}
console.log(JSON.stringify(stats));
