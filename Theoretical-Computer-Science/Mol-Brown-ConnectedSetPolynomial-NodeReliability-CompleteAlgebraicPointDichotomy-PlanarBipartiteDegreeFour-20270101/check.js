// Exact finite diagnostic for Mol connected-set interpolation and port extraction.
'use strict';
const assert=require('node:assert/strict');
function graph(n,e){const a=Array.from({length:n},()=>[]);for(const [i,j]of e){a[i].push(j);a[j].push(i)}return {n,e,a}}
function conn(g,S){if(!S)return false;let todo=[31-Math.clz32(S&-S)],seen=0;
 while(todo.length){let i=todo.pop();if(seen&(1<<i))continue;seen|=1<<i;for(let j of g.a[i])if((S&(1<<j))&&!(seen&(1<<j)))todo.push(j)}return seen===S}
function pc(S){let n=0;while(S){S&=S-1;n++}return n}
function coeff(g,root=-1){assert(g.n<24);let c=Array(g.n+1).fill(0n);for(let S=1;S<(1<<g.n);S++)if((root<0||S&(1<<root))&&conn(g,S))c[pc(S)-(root>=0?1:0)]++;return c}
function eq(a,b){let n=Math.max(a.length,b.length);for(let i=0;i<n;i++)assert.equal(a[i]||0n,b[i]||0n)}
function add(a,b){let c=Array(Math.max(a.length,b.length)).fill(0n);for(let i=0;i<c.length;i++)c[i]=(a[i]||0n)+(b[i]||0n);return c}
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function power(a,k){let r=[1n];while(k--)r=mul(r,a);return r}
function ev(a,z){let s=0n;for(let i=a.length-1;i>=0;i--)s=s*z+a[i];return s}
function cycle(l){return graph(l,Array.from({length:l},(_,i)=>[i,(i+1)%l]))}
function path(t){return graph(t,Array.from({length:Math.max(t-1,0)},(_,i)=>[i,i+1]))}
function decorated(t,l){const e=path(t).e.slice();for(let i=0;i<t;i++){let k=t+i*l;e.push([i,k]);for(let j=0;j<l;j++)e.push([k+j,k+(j+1)%l])}return graph(t*(l+1),e)}
let cy=0,sp=0,interp=0,ports=0;
for(let l=4;l<=14;l+=2){let F=Array.from({length:l},(_,i)=>i===l-1?1n:BigInt(i+1));eq(coeff(cycle(l),0),F);cy++;
 for(let t=1;t<=Math.min(2,Math.floor(14/(l+1)));t++){let w=[0n,1n,...F];let want=[1n];for(let k=1;k<=t;k++)want=add(want,power(w,k));let got=add([1n],[0n,...coeff(decorated(t,l),0)]);eq(got,want);sp++}}
function attach(H,mask,T,S){let e=H.e.slice(),n=H.n;for(let i=0;i<H.n;i++){let g=mask&(1<<i)?T:S;if(!g.n)continue;e.push([i,n]);for(let [a,b]of g.e)e.push([a+n,b+n]);n+=g.n}return graph(n,e)}
function check(H,mask,T,S,z){let a=T.n?1n+z*ev(coeff(T,0),z):1n,b=S.n?1n+z*ev(coeff(S,0),z):1n;
 let u=pc(mask),v=H.n-u,n=(1<<H.n), want=BigInt(u)*ev(coeff(T),z)+BigInt(v)*ev(coeff(S),z);
 for(let t=1;t<n;t++)if(conn(H,t))want+=(z*a)**BigInt(pc(t&mask))*(z*b)**BigInt(pc(t&~mask));
 assert.equal(ev(coeff(attach(H,mask,T,S)),z),want);interp++}
for(const H of [path(2),path(3),cycle(4)])for(let mask=0;mask<(1<<H.n);mask++)for(let t=0;t<3;t++)for(let s=0;s<3;s++)for(const z of [-2n,-1n,1n,2n])check(H,mask,path(t),path(s),z);
for(let z of [-1n,1n])check(path(2),1,decorated(1,4),path(1),z);
function portgraph(G){let p=G.a.map(()=>[]),e=[],n=0;
 // Each incidence has its own port, regardless of repeated neighbor labels.
 const pe=G.e.map(([u,v])=>{let a=n++,b=n++;p[u].push(a);p[v].push(b);return [a,b]});
 for(let i=0;i<G.n;i++){if(p[i].length===0)p[i].push(n++);for(let j=1;j<p[i].length;j++){let q=n++;e.push([p[i][j-1],q],[q,p[i][j]])}}
 let c=n;for(let [a,b]of pe){let q=n++;e.push([a,q],[q,b])}return {h:graph(n,e),c}}
function edgeConn(G,A){return conn(graph(G.n,G.e.filter((_,i)=>A&(1<<i))),(1<<G.n)-1)}
for(let n=1;n<=4;n++){let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 for(let M=0;M<(1<<E.length);M++){if(pc(M)>4)continue;let G=graph(n,E.filter((_,i)=>M&(1<<i)));if(!edgeConn(G,(1<<G.e.length)-1))continue;let {h,c}=portgraph(G);assert(h.a.every(x=>x.length<=3));for(let A=0;A<(1<<G.e.length);A++){assert.equal(conn(h,((1<<c)-1)|(A<<c)),edgeConn(G,A));ports++}}}
let G=graph(3,[[0,1],[0,1],[1,2],[0,2]]), {h,c}=portgraph(G);
for(let A=0;A<16;A++){assert.equal(conn(h,((1<<c)-1)|(A<<c)),edgeConn(G,A));ports++}
function cubicGraph(G){
 const e=[],ports=Array.from({length:G.n},()=>[]),R=[],U=[],W=[];let n=0;
 const pe=G.e.map(([u,v])=>{let a=n++,b=n++;ports[u].push(a);ports[v].push(b);R.push(a,b);return [a,b]});
 for(let p of ports){assert(p.length);let d=p.length;
  for(let i=0;i<d;i++){let s=n++;U.push(s);e.push([p[i],s]);if(d>1)e.push([s,p[(i+1)%d]])}}
 for(let [a,b] of pe){let q=n++,h=n++,j=n++;U.push(q);W.push(h,j);e.push([a,h],[h,q],[q,j],[j,b])}
 return {h:graph(n,e),R,U,W}}
function mask(a,S){let x=0;for(let i=0;i<a.length;i++)if(S&(1<<i))x|=1<<a[i];return x}
let cubic=0,cases=0;
function cubicCheck(G){
 let {h,R,U,W}=cubicGraph(G);assert(h.n<31&&h.a.every(x=>x.length<=3));
 const base=mask(U,(1<<U.length)-1),rct=(1<<R.length),wct=(1<<W.length),n=G.e.length;
 const sums=Array(R.length+1).fill(0n);
 for(let r=0;r<rct;r++)for(let w=0;w<wct;w++){let S=base|mask(R,r)|mask(W,w);if(conn(h,S))sums[pc(r)]+=(-1n)**BigInt(pc(w));cases++}
 let want=0n;for(let A=0;A<(1<<n);A++)if(edgeConn(G,A))want+=(-2n)**BigInt(n-pc(A));
 for(let i=0;i<R.length;i++)assert.equal(sums[i],0n);assert.equal(sums[R.length],want);cubic++;
}
for(let n=2;n<=3;n++){let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);
 for(let M=1;M<(1<<E.length);M++){let G=graph(n,E.filter((_,i)=>M&(1<<i)));if(edgeConn(G,(1<<G.e.length)-1))cubicCheck(G)}}
for(let e of [[[0,1],[0,1]],[[0,1],[0,1],[0,1]],[[0,1],[0,1],[1,2]],[[0,1],[1,2],[2,3],[3,0]],[[0,1],[0,2],[0,3]]]){let n=1+Math.max(...e.flat());cubicCheck(graph(n,e))}
console.log("PASS cycles",cy,"decorated spine polynomials",sp,"two-class evaluations",interp,"port selections",ports,"cubic graphs",cubic,"signed selections",cases);
