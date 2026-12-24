// Random full branch comparison: all possible gaps, fixed complete pages and new relative order.
"use strict";
const assert=require("assert");
let seed=912389;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function relation(a,b,c,d){if(a>b)[a,b]=[b,a];if(c>d)[c,d]=[d,c];return [a<c&&c<b&&b<d||c<a&&a<d&&d<b,a<c&&d<b||c<a&&b<d];}
let instances=0, assignments=0, feasible=0;
for(let test=0;test<200;test++){
 const n=2+rnd(4),p=1+rnd(4),r=1+rnd(3),type=Array.from({length:r},()=>rnd(2)),E=[];
 for(let i=0;i<n+p;i++)for(let j=i+1;j<n+p;j++)if(rnd(5)<2)E.push([i,j,rnd(r)]);
 // old indices 1..n; new indices 0..p-1 here as separate arrays.
 const edges=E.map(([a,b,page])=>({old:[a,b].filter(x=>x<n).map(x=>x+1),news:[a,b].filter(x=>x>=n).map(x=>x-n),page}));
 function direct(g){const z=Array.from({length:n+p},(_,i)=>i<n?(p+1)*(i+1):(p+1)*g[i-n]+1+i-n);for(let k=0;k<E.length;k++)for(let l=k+1;l<E.length;l++){const [a,b,P]=E[k],[c,d,Q]=E[l];if(P!==Q||a===c||a===d||b===c||b===d)continue;if(relation(z[a],z[b],z[c],z[d])[type[P]])return false;}return true;}
 const domains=Array.from({length:p},()=>Array(n+1).fill(true));
 const sig=[],cmp=[],S={},Q={},A={};let bad=false;
 for(let k=0;k<E.length;k++)for(let l=k+1;l<E.length;l++){
 const [u,v,P]=E[k],[w,z,R]=E[l];if(P!==R||u===w||u===z||v===w||v===z)continue;
 let U=edges[k],V=edges[l];if(U.news.length>V.news.length)[U,V]=[V,U];
 const h=U.news.length,j=V.news.length,t=type[P];
 if(h===0&&j===0){if(relation(...U.old,...V.old)[t])bad=true;}
 if(h===0&&j===1){const i=V.news[0],a=V.old[0];for(let g=0;g<=n;g++)if(relation(2*U.old[0],2*U.old[1],2*a,2*g+1)[t])domains[i][g]=false;}
 if(h===0&&j===2){const [i,jj]=V.news,[a,b]=U.old;if(!t)sig.push([i,jj,a,b]);else cmp.push([i,jj,g=>g>=a?b:0,g=>g<a?b:n+1]);}
 if(h===1&&j===1){if(U.news[0]>V.news[0])[U,V]=[V,U];const i=U.news[0],jj=V.news[0],a=U.old[0],b=V.old[0];if(a<b){if(!t){for(let g=0;g<=n;g++){if(g>=b)domains[i][g]=false;if(g<a)domains[jj][g]=false;}}}else{const D=t?Q:S;(D[[i,jj]]??=[]).push([a,b]);}}
 if(h===1&&j===2){const [i,jj]=V.news,knew=U.news[0],a=U.old[0];if(!t&&i<knew&&knew<jj){for(let g=0;g<=n;g++){if(g>=a)domains[i][g]=false;if(g<a)domains[jj][g]=false;}}else if(t&&knew<i){for(let g=0;g<a;g++)domains[jj][g]=false;}else if(t&&knew>jj){for(let g=a;g<=n;g++)domains[i][g]=false;}else{(A[[i,jj]]??=[]).push(a);}}
 if(h===2&&j===2){if(relation(...U.news,...V.news)[t])bad=true;}
 }
 for(const [D,t] of [[S,0],[Q,1]])for(const [ij,P] of Object.entries(D)){const [i,j]=ij.split(",").map(Number);cmp.push([i,j,g=>Math.max(0,...P.filter(([a,b])=>t?b>g:b<=g).map(([a,b])=>a)),g=>Math.min(n+1,...P.filter(([a,b])=>t?b<=g:b>g).map(([a,b])=>a))]);}
 for(const [ij,P] of Object.entries(A)){const [i,j]=ij.split(",").map(Number);cmp.push([i,j,g=>0,g=>Math.min(n+1,...P.filter(a=>a>g))]);}
 function reduction(g){return !bad&&g.every((x,i)=>domains[i][x])&&sig.every(([i,j,a,b])=>(a<=g[i]&&g[i]<b)===(a<=g[j]&&g[j]<b))&&cmp.every(([i,j,L,U])=>L(g[i])<=g[j]&&g[j]<U(g[i]));}
 function rec(g){if(g.length===p){const b=direct(g),c=reduction(g);assert.strictEqual(b,c);assignments++;if(b)feasible++;return;}for(let x=g.at(-1)||0;x<=n;x++)rec(g.concat(x));}
 rec([]);instances++;
}
console.log(JSON.stringify({instances,assignments,feasible,failures:0}));
