// Exact BigInt regression: arbitrary cotree Q+sJ quotient versus signed tree potential kernel.
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a}
function rank(A){A=A.map(r=>r.slice());let m=A.length,p=0;for(let j=0;j<m;j++){let i=p;while(i<m&&!A[i][j])i++;if(i===m)continue;[A[p],A[i]]=[A[i],A[p]];for(i=p+1;i<m;i++)if(A[i][j]){let a=A[p][j],b=A[i][j],g=0n;for(let k=j;k<m;k++){A[i][k]=a*A[i][k]-b*A[p][k];g=gcd(g,A[i][k]);}if(g>1n)for(let k=j;k<m;k++)A[i][k]/=g;}p++}return p}
let seed=2812301;function rnd(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed>>>3}
function gen(n,parent,delta,e,N){let i=N.length,U={i,n,parent,delta,e,a:0,kids:[]};N.push(U);
let left=n,sizes=[];while(left){let k=sizes.length?1+rnd()%left:1+rnd()%(left-1);sizes.push(k);left-=k}
for(let k of sizes){if(k===1)U.a++;else U.kids.push(gen(k,i,1-delta,e+delta*(n-k),N))}
U.z=e+delta*(n-2);return i}
function ancestor(N,i,j){while(j>=0){if(i===j)return true;j=N[j].parent}return false}
function lca(N,i,j){while(!ancestor(N,i,j))i=N[i].parent;return i}
let cases=0,tests=0,maxRatioNumerator=0,extraRoot=0,subordinate=0;
function check(N){let groups=N.filter(U=>U.a),width=N.filter(U=>!U.kids.length).length;
let L=N.filter(U=>U.a).map(U=>U.z),xs=[...new Set(L)].map(x=>[x,1]);xs.push([-1,2],[2*N[0].n+1,2]);
for(let [x,q] of xs){let res=N.map(U=>U.a&&U.z*q===x),tops=N.filter(U=>{if(!res[U.i])return false;for(let j=U.parent;j>=0;j=N[j].parent)if(res[j])return false;return true});
for(let U of N)if(res[U.i]&&!tops.includes(U)){if(U.parent<0||!res[U.parent]||U.n!==2||U.kids.length)throw Error('resonance lemma');subordinate++}
for(let [s,t] of [[-2,1],[-1,1],[0,1],[1,1],[1,2]]){
let B=groups.map(U=>groups.map(V=>BigInt(q*t)*(U.i===V.i?BigInt(U.z+U.a*U.delta):BigInt(V.a*N[lca(N,U.i,V.i)].delta)) +BigInt(s*q*V.a)-(U.i===V.i?BigInt(t*x):0n)));
let actual=groups.length-rank(B);let rootD=N[0].delta*t+s,deleted=res.map(x=>!!x);if(!rootD)deleted[0]=true;
let keep=N.filter(U=>!deleted[U.i]);
let A=keep.map(U=>{let kd=U.a?BigInt(q*U.z-x):1n,kn=U.a?BigInt(U.a*q):0n,rd=U.parent<0?BigInt(rootD):1n,rn=U.parent<0?BigInt(t):BigInt(U.delta-N[U.parent].delta),diag=rn*kd+kn*rd;
for(let v of U.kids)diag+=BigInt(N[v].delta-U.delta)*kd*rd;
return keep.map(V=>U.i===V.i?diag:U.parent===V.i?-BigInt(U.delta-V.delta)*kd*rd:V.parent===U.i?-BigInt(V.delta-U.delta)*kd*rd:0n)
});
let forest=keep.length-rank(A),extra=Number(!rootD&&!!res[0]);extraRoot+=extra;
let pred=forest+extra;
if(actual!==pred||actual>width+tops.length||(q!==1&&actual>width))throw Error(JSON.stringify({N,x,q,s,t,actual,pred,width,R:tops.length}));
tests++;maxRatioNumerator=Math.max(maxRatioNumerator,actual-width)
}}
cases++}
for(let n=2;n<=18;n++)for(let rep=0;rep<100;rep++){let N=[];gen(n,-1,rep%2,0,N);check(N)}
console.log('PASS cotrees',cases,'spectral/shift tests',tests,'max nullity-width',maxRatioNumerator,'special root free cases',extraRoot,'subordinate resonances',subordinate);
