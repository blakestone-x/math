console.log(JSON.stringify((function(){
// Exact all-profile DP transition checker, no floating arithmetic.
const INF=Number.POSITIVE_INFINITY;
function pc(x){let n=0;while(x){x&=x-1;n++}return n}
function direct(n, adj, Q){const A=Array(Q+1).fill(INF),g=Array(Q+1).fill(INF);A[0]=g[0]=0;if(n===0)return {A:A.fill(0),g:g.fill(0)};
const forts=[],non=[];
for(let F=1;F<(1<<n);F++){let good=true,N=F;for(let v=0;v<n;v++){if(F&(1<<v))N|=adj[v];else if(pc(adj[v]&F)===1){good=false;break}}if(good){forts.push(N);if(pc(F)>=2)non.push(N)}}
for(let S=0;S<(1<<n);S++){let a=Q,b=Q;for(const N of forts)a=Math.min(a,pc(N&S));for(const N of non)b=Math.min(b,pc(N&S));const c=pc(S);for(let d=0;d<=a;d++)A[d]=Math.min(A[d],c);for(let d=0;d<=b;d++)g[d]=Math.min(g[d],c)}return {A,g}}
function J(d,r){if(d<=0||r<=1)return 0;if(d===1)return r-1;if(d===2)return r;return INF}
function head(n,adj,Q){const iso=[];const vs=[];for(let i=0;i<n;i++)(adj[i]===0?iso:vs).push(i);const h=vs.length,H=Array(h).fill(0);for(let i=0;i<h;i++)for(let j=0;j<h;j++)if(adj[vs[i]]&(1<<vs[j]))H[i]|=1<<j;const A=direct(h,H,Q).A;return {r:iso.length,h,A}}
function deficits(g,N,Q){const n=Math.min(N,Q),f=[], h=[];let d=0;for(let a=0;a<=n;a++){while(d<Q&&g[d+1]<=a)d++;h.push(d);f.push(Math.max(0,a-d))}return f}
function joinFast(gU,gW,u,w,Q){const U=Math.min(u,Q),W=Math.min(w,Q),f=deficits(gU,u,Q),g=deficits(gW,w,Q),out=Array(Q+1).fill(INF),wit=Array(Q+1).fill(null);out[0]=0;wit[0]=[0,0];
function upd(q,a,b){const s=a+b;if(s<out[q]){out[q]=s;wit[q]=[a,b]}}
let p=0,filled=0;
for(let s=0;s<=U+W;s++){const lo=Math.max(0,s-W),hi=Math.min(U,s);p=Math.max(p,lo);while(p<=hi&&f[p]<g[s-p])p++;let bd=INF,ba=-1;for(const a of [p-1,p])if(a>=lo&&a<=hi){const d=Math.max(f[a],g[s-a]);if(d<bd){bd=d;ba=a}}
if(ba<0)throw Error("no crossing candidate");const phi=Math.min(Q,s-bd);while(filled<phi){filled++;upd(filled,ba,s-ba)}}
function large(G,N,L,swap){let t=0,D=0;while(D<Q&&G[D+1]<INF)D++;for(let q=1;q<=Q;q++){while(t<Q&&G[t+1]<=q)t++;if(q>N)continue;const lo=Math.max(0,q-L),hi=Math.min(q,D);if(lo>hi)continue;for(const d of [Math.min(hi,Math.max(lo,t)),Math.min(hi,Math.max(lo,t+1))]){const a=Math.max(q,G[d]),b=q-d;if(a<=N&&b<=L)swap?upd(q,b,a):upd(q,a,b)}}}
large(gU,u,w,false);large(gW,w,u,true);
for(let q=0;q<=Q;q++)if(out[q]<INF){const[a,b]=wit[q];if(a<0||a>u||b<0||b>w||a+b<q||a<gU[Math.max(0,q-b)]||b<gW[Math.max(0,q-a)]||a+b!==out[q])throw Error("bad join witness")}
return out}
function joinSlow(gU,gW,u,w,Q){let out=Array(Q+1).fill(INF);out[0]=0;for(let q=1;q<=Q;q++)for(let a=0;a<=u;a++)for(let b=0;b<=w;b++)if(a+b>=q&&a>=gU[Math.max(0,q-b)]&&b>=gW[Math.max(0,q-a)])out[q]=Math.min(out[q],a+b);return out}
function spiderFast(t,thick,r,h,A,Q){if(t===2)thick=false;const R=r+h,out=Array(Q+1).fill(INF);out[0]=0;
for(let q=1;q<=Q;q++){if(q<=t){out[q]=q;continue}const d=q-t;if(!thick&&R===0){if(d<=2)out[q]=t+(t-2+d);continue}
let ss=[];if(thick){if(d>3)continue;for(let s=t-3+d;s<=t;s++)ss.push(s)}else ss=r===0?[0,t]:[d-1,d,t];
for(const s of ss){if(s<0||s>t)continue;let local=thick?Math.max(0,s-t+2):s;let i=J(d,r),x=A[d];if(r>0){if(local+1<d)continue;if(local<d)i=Math.max(i,r)}let req=Math.max(0,thick?d-s+(s>0?1:0):d-(s===t?1:0));let c=Math.max(i+x,req);if(i>r||x>h||c>r+h)continue;let it=i+Math.min(r-i,c-i-x),xt=c-it;
if(it<i||it>r||xt<x||xt>h||(!thick&&it+xt+(s===t?1:0)<d)||(thick&&it+xt+s-(s>0?1:0)<d))throw Error("bad spider witness");
out[q]=Math.min(out[q],t+s+c)}}return out}
function edges(n,mask){let a=Array(n).fill(0),p=0;for(let i=0;i<n;i++)for(let j=i+1;j<n;j++,p++)if(mask&(1<<p)){a[i]|=1<<j;a[j]|=1<<i}return a}
function add(a,i,j){a[i]|=1<<j;a[j]|=1<<i}
function joinGraph(a,b){let n=a.length,m=b.length,c=Array(n+m).fill(0);for(let i=0;i<n;i++)c[i]=a[i];for(let j=0;j<m;j++)c[n+j]=b[j]<<n;for(let i=0;i<n;i++)for(let j=0;j<m;j++)add(c,i,n+j);return c}
function spiderGraph(t,thick,H){let n=t*2+H.length,a=Array(n).fill(0);for(let i=0;i<t;i++)for(let j=i+1;j<t;j++)add(a,i,j);for(let i=0;i<t;i++)for(let j=0;j<t;j++)if(thick?i!==j:i===j)add(a,i,t+j);for(let i=0;i<t;i++)for(let j=0;j<H.length;j++)add(a,i,2*t+j);for(let j=0;j<H.length;j++)a[2*t+j]|=H[j]<<(2*t);return a}
function eq(a,b,label){if(a.length!==b.length||a.some((v,i)=>v!==b[i]))throw Error(label+" "+JSON.stringify(a)+" vs "+JSON.stringify(b))}
let joins=0,spiders=0,synthetic=0;
const gs=[];for(let n=1;n<=4;n++)for(let mask=0;mask<(1<<(n*(n-1)/2));mask++)gs.push(edges(n,mask));
for(const a of gs)for(const b of gs){let n=a.length+b.length;if(n>7)continue;let Q=n+1,U=direct(a.length,a,Q),W=direct(b.length,b,Q);eq(joinFast(U.g,W.g,a.length,b.length,Q),direct(n,joinGraph(a,b),Q).A,"join");joins++}
for(let n=0;n<=4;n++)for(let mask=0;mask<(1<<(n*(n-1)/2));mask++){const H=edges(n,mask);for(let t=2;t<=4;t++){let N=n+2*t;if(N>10)continue;for(const thick of [false,true]){let Q=N+1,z=head(n,H,Q);eq(spiderFast(t,thick,z.r,z.h,z.A,Q),direct(N,spiderGraph(t,thick,H),Q).A,"spider");spiders++}}}
let state=123456789;function rand(n){state=(Math.imul(state,1664525)+1013904223)>>>0;return state%n}
function profile(N,Q){let g=Array(Q+1).fill(0);if(rand(5)===0)return g;let v=0;for(let d=1;d<=Q;d++){v+=1+rand(7);g[d]=v<=N?v:INF}return g}
for(let j=0;j<10000;j++){let Q=1+rand(20),u=1+rand(60),w=1+rand(60),gU=profile(u,Q),gW=profile(w,Q);eq(joinFast(gU,gW,u,w,Q),joinSlow(gU,gW,u,w,Q),"synthetic");synthetic++}
return {joins,spiders,synthetic,allPass:true};
})()));
