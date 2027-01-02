// Independent exact small test. Enumerate every left-degree-compatible edge set in the actual query graph.
function graphs(n, mask, r) {
 let L=n+3+n*r,R=L, E=[], h=n, s=n,b1=n+1,b2=n+2,a1=n+1,a2=n+2;
 for(let i=0;i<n;i++)for(let j=0;j<n;j++)if((mask>>(i*n+j))&1)E.push([i,j]);
 for(let i=0;i<n;i++)E.push([i,h]);
 E.push([s,h],[b1,h],[b1,a1],[b2,h],[b2,a2]);
 for(let i=0;i<n;i++)for(let t=0;t<r;t++){let j=n+3+i*r+t;E.push([i,j],[j,j],[j,h]);}
 return {L,R,E,h,s};
}
function tree(L,R,S) {
 if(S.length!==L+R-1)return false;
 let d=Array.from({length:L+R},(_,i)=>i);
 function root(x){while(d[x]!==x)x=d[x];return x;}
 for(let [u,v] of S){let a=root(u),b=root(L+v);if(a===b)return false;d[a]=b;}
 return true;
}
function histogram(g) {
 let {L,R,E,h,s}=g, adj=Array.from({length:L},()=>[]);
 for(let e of E)adj[e[0]].push(e);
 let H=Array(h+1).fill(0n);
 function rec(i,S) {if(i===L){if(tree(L,R,S)){let j=S.filter(e=>e[0]<h&&e[1]===h).length;H[j]++;}return;}
 let N=adj[i];
 if(i===s){for(let a of N)rec(i+1,[...S,a]);}
 else for(let a=0;a<N.length;a++)for(let b=a+1;b<N.length;b++)rec(i+1,[...S,N[a],N[b]]);
 }
 rec(0,[]);return H;
}
function permanent(n,mask){function rec(i,used){if(i===n)return 1n;let z=0n;for(let j=0;j<n;j++)if(!(used>>j&1)&&(mask>>(i*n+j)&1))z+=rec(i+1,used|1<<j);return z;}return rec(0,0);}
function verify(n,mask) {let H=histogram(graphs(n,mask,0));if(H[n]!==permanent(n,mask))throw Error('leading coeff');for(let r=0;r<=n;r++){let got=histogram(graphs(n,mask,r)).reduce((a,b)=>a+b,0n),want=H.reduce((a,b,j)=>a+b*BigInt(r+1)**BigInt(j),0n);if(got!==want)throw Error('lift');}}
let checks=0;for(let n=1;n<=3;n++)for(let mask=0;mask<1<<(n*n);mask++){verify(n,mask);checks+=n+2;}
console.log('PASS exact leading coefficient and expanded graph interpolation',checks);