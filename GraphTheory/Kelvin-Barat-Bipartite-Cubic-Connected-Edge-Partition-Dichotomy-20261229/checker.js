"use strict";
let seed=0xc88d96d3;function rng(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function ok(b,m){if(!b)throw Error(m)}
function initial(a,d){let A=Array.from({length:2*a},()=>new Set());for(let i=0;i<a;i++)for(let j=0;j<d;j++)link(A,i,a+(i+j)%a);return A}
function link(A,u,v){A[u].add(v);A[v].add(u)}function unlink(A,u,v){A[u].delete(v);A[v].delete(u)}
function bfs(A,r){let dist=Array(A.length).fill(-1),Q=[r];dist[r]=0;for(let u of Q)for(let v of A[u])if(dist[v]<0){dist[v]=dist[u]+1;Q.push(v)}return dist}
function conn(A){return bfs(A,0).every(x=>x>=0)}
let fixtures=0,cuts=0,matchings=0,residues=0,forbidden=0,switchFixtures=0,switches=0;
for(let d=2;d<=5;d++)for(let a=4;a<=12;a+=2){if(d>a)continue;for(let j=0;j<35;j++){let A=initial(a,d);for(let q=0;q<50;q++){let u=rng(a),x=rng(a);if(u===x)continue;let v=[...A[u]][rng(d)],y=[...A[x]][rng(d)];if(v===y||A[u].has(y)||A[x].has(v))continue;unlink(A,u,v);unlink(A,x,y);link(A,u,y);link(A,x,v);if(!conn(A)){unlink(A,u,y);unlink(A,x,v);link(A,u,v);link(A,x,y)}}ok(conn(A),"connected");let J=Array(a).fill(0);for(let u=0;u<a;u++)for(let v of A[u])for(let w of A[v])if(u!==w)J[u]|=1<<w;
let full=(1<<a)-1;function pop(z){let n=0;while(z){z&=z-1;n++}return n}
for(let S=1;S<full;S++){let remain=full^S,nc=0;while(remain){let front=remain&-remain;remain^=front;while(front){let bit=front&-front;front^=bit;let add=J[31-Math.clz32(bit)]&remain;remain^=add;front|=add;}nc++;}ok(nc<=pop(S),"tough");cuts++;}
function pm(S){if(!S)return true;let b=S&-S,rest=S^b,C=J[31-Math.clz32(b)]&rest;while(C){let c=C&-C;C^=c;if(pm(rest^c))return true}return false}
ok(pm(full),"perfect matching");matchings++;fixtures++;
}}
for(let s=4;s<=5000;s++){if(s===6)continue;let h=s%3?1:2,q=2*h-1,a=0;while((3*a+1+h)%s!==0)a++;ok(a<s,"residue");let seen=Array(s).fill(false);for(let i=0;i<s;i++)if(!seen[i]){let cut=false,x=i;do{seen[x]=true;if(x>=1&&x<=s-2*h-1){cut=true;forbidden++;}x=(x+q)%s;}while(!seen[x]);ok(cut,"every cycle broken");}residues++;}
function cycles(A,L){let count=0,first=null;for(let u=0;u<A.length;u++){function dfs(path){let x=path[path.length-1];if(path.length===L){if(A[x].has(u)&&path[1]<x){count++;if(!first)first=path.slice()}return}for(let y of A[x])if(y>u&&!path.includes(y))dfs([...path,y]);}dfs([u]);}return {count,first}}
for(let [a,g] of [[40,6],[70,6],[100,6],[160,8],[240,8]]){let A=initial(a,3);for(let l=4;l<g;l+=2){for(let step=0;step<2000;step++){let c=cycles(A,l);if(!c.count)break;let [u,v]=c.first;if(u>=a)[u,v]=[v,u];let du=bfs(A,u),dv=bfs(A,v),found=false;unlink(A,u,v);
for(let x=0;x<a&&!found;x++)if(du[x]>l&&dv[x]>l){for(let y of [...A[x]])if(du[y]>l&&dv[y]>l){unlink(A,x,y);if(conn(A)){link(A,u,y);link(A,x,v);found=true;break}link(A,x,y);}}ok(found,"far edge switch");ok(conn(A),"switch connected");for(let w=0;w<2*a;w++)ok(A[w].size===3,"degree");for(let k=4;k<l;k+=2)ok(cycles(A,k).count===0,"shorter cycles");ok(cycles(A,l).count<c.count,"strict decrease");switches++;}}
for(let l=4;l<g;l+=2)ok(cycles(A,l).count===0,"final girth");switchFixtures++}
console.log(JSON.stringify({fixtures,cuts,matchings,residues,forbidden,switchFixtures,switches}));
