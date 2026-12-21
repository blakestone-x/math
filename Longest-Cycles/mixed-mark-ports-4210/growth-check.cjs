'use strict';
function cert(n,D,O,gain){
 const q=2*n,H=[];const E=(a,b,h,s=0)=>{H.push([a,b,h*(q+1)+s],[b^1,a^1,h*q+s])};
 for(let i=1;i<n;i++)E(2*(i-1)+1,2*i,gain?-1:0);
 for(let [u,v] of D)E(2*u,2*v+1,0);
 for(let [a,b] of O)E(2*(a-1)+1,2*(b+1),gain?b-a:0,1);
 let d=Array(q).fill(0);
 for(let p=0;p<q;p++){let any=false;for(let [a,b,c] of H)if(d[a]+c>d[b]){d[b]=d[a]+c;any=true;}
 if(!any) return Array.from({length:n},(_,i)=>d[2*i]-d[2*i+1]);}
 return null;
}
function omission(n,D){let dg=Array(n).fill(0);for(let [u,v]of D)dg[u]++,dg[v]++;let O=[];
 for(let a=1;a<n-1;a++)for(let b=a;b<n-1&&!(dg[b]%2);b++)if(!(a>1&&!dg[a-1]||b<n-2&&!dg[b+1]))O.push([a,b]);
 return O;
}
function outcome(n,D){let adj=Array.from({length:n+D.length},()=>[]);const add=(i,j)=>{adj[i].push(j);adj[j].push(i)};for(let i=1;i<n;i++)add(i-1,i);for(let i=0;i<D.length;i++)for(let j of D[i])add(j,n+i);
 let longest=0,span=false,witness;function dfs(u,S,seq){if(u===n-1){if(seq.length>longest){longest=seq.length;witness=seq} if(seq.length>n&&(S&((1<<n)-1))===((1<<n)-1))span=true;return}
 for(let v of adj[u])if(!(S>>v&1))dfs(v,S|(1<<v),[...seq,v]);}
 dfs(0,1,[0]);return {longest,span,witness};
}
const n=8,D=[[4,0],[3,6],[3,5],[2,7]],O=omission(n,D);
if(JSON.stringify(O)!==JSON.stringify([[1,1],[3,3]])||cert(n,D,O,false)!==null||!cert(n,D,O,true))throw Error('certificate');
const R=outcome(n,D);
if(R.longest!==10||R.span)throw Error('fixture');
console.log(R);
