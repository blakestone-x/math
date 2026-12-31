// Exact all-parity witnesses for connected biregular MaxLA, non-regular degrees.
// Piece construction: uniform row degree, prescribed positive column degrees,
// independently connect using a nonbridge 2-switch. Vertex labels ARE positions.
function ok(x,m){if(!x)throw Error(m)}
function conn(V,E){let P=new Map(V.map(i=>[i,i]));function f(x){while(x!==P.get(x))x=P.get(x);return x}for(let[u,v]of E)P.set(f(u),f(v));return V.map(f)}
function piece(A,C,D){let B=C.filter(([v,e])=>e>0),V=[...A,...B.map(x=>x[0])],E=[],j=0;for(let [v,e]of B){ok(e<=A.length,'column cap');for(let z=0;z<e;z++)E.push([A[(j++)%A.length],v])}ok(j===A.length*D,'degree sum');
while(true){let P=conn(V,E);if(P.every(x=>x===P[0]))return E;let K=[],L=[P[0],P.find(x=>x!==P[0])];
for(let l of L){let i=E.findIndex(([u,v],i)=>{if(P[V.indexOf(u)]!==l)return false;let P2=conn(V,E.filter((_,k)=>k!==i));return P2[V.indexOf(u)]===P2[V.indexOf(v)]});ok(i>=0,'nonbridge');K.push(i)}
let[i,k]=K,[u,v]=E[i],[x,y]=E[k];E[i]=[u,y];E[k]=[x,v];
}}
function make(a,b,D,d){let n=a+b,m=a*D,mid=(n+1)/2,A0=Math.ceil(a/2),A1=a-A0,
A=Array.from({length:A0},(_,i)=>i+1),R=Array.from({length:A1},(_,i)=>n-A1+i+1),
B=Array.from({length:b},(_,i)=>A0+i+1),left=B.filter(z=>z<mid).reverse(),right=B.filter(z=>z>mid),center=B.filter(z=>z===mid),C=new Map(B.map(z=>[z,0]));
for(let z of right)C.set(z,d);let base=(D*(n*n-(n%2)-b*b-(n%2===0&&b%2?1:0)+(n%2===1&&b%2?1:0))+d*(b*b+(n%2===0&&b%2?1:0)-(n%2===1&&b%2?1:0)))/4;
let P=0,type='';
if(!(a%2)&&!(b%2)){type='ee';// two copies with no central columns, exact 2-switch.
let E1=piece(A,right.map(z=>[z,d]),D),E2=piece(R,left.map(z=>[z,d]),D);
function choose(V,E,v){return E.findIndex(([x,y],i)=>{if(y!==v)return false;let K=conn(V,E.filter((_,j)=>j!==i));return K[V.indexOf(x)]===K[V.indexOf(y)]});}
// Need boundary column a nonbridge edge; rename a cycle column to boundary.
function renameCycle(A,B,E,target){let i=E.findIndex(([u,v],i)=>{let K=conn([...A,...B],E.filter((_,j)=>j!==i));return K[A.indexOf(u)]===K[A.length+B.indexOf(v)]});ok(i>=0,'cycle');let y=E[i][1];if(y!==target)E=E.map(([u,v])=>[u,v===target?y:v===y?target:v]);return [E,i]}
let i,j;[E1,i]=renameCycle(A,right,E1,right[0]);[E2,j]=renameCycle(R,left,E2,left[0]);
let[u,v]=E1[i],[x,y]=E2[j];E1[i]=[u,y];E2[j]=[x,v];return verify(a,b,D,d,A,R,B,E1.concat(E2),base,2,type);}
if(!(a%2)&&b%2){type='eo';ok(center.length===1,'center');C.set(center[0],d/2);}
else if(a%2&&!(b%2)){type='oe';ok(center.length===1,'center');if(D<2*d){C.set(center[0],D/2)}else{let t=D/2-d,q=Math.floor(t/d),r=t%d;P=2*(d*q*(q+1)/2+r*(q+1))+(r===0?2:0);if(left.length<q+1||(D-d)*(b/2-q-1)<=P)return null;C.set(center[0],d);for(let j=0;j<q;j++)C.set(left[j],d);C.set(left[q],r);if(r===0){if(q){C.set(left[q-1],d-1);C.set(left[q],1)}else{C.set(center[0],d-1);C.set(left[0],1)}}}}
else{type='oo';let t=(D-d)/2,q=Math.floor(t/d),r=t%d;P=d*q*q+r*(2*q+1)+(r===0?2:0);if(left.length<q+1||(D-d)*(b/2-q-.5)<=P)return null;for(let j=0;j<q;j++)C.set(left[j],d);C.set(left[q],r);if(r===0){C.set(left[q-1],d-1);C.set(left[q],1)}}
let E=piece(A,B.map(z=>[z,C.get(z)]),D).concat(piece(R,B.map(z=>[z,d-C.get(z)]),D));return verify(a,b,D,d,A,R,B,E,base,P,type)}
function verify(a,b,D,d,A,R,B,E,base,P,type){let n=a+b,m=a*D,V=Array.from({length:n},(_,i)=>i+1),deg=Array(n+1).fill(0);for(let[u,v]of E){ok(A.includes(u)||R.includes(u),'A');ok(B.includes(v),'B');deg[u]++;deg[v]++}ok(E.length===m,'m');ok(E.length===new Set(E.map(x=>x.join(','))).size,'simple');ok(A.concat(R).every(z=>deg[z]===D)&&B.every(z=>deg[z]===d),'degrees');let P0=conn(V,E);ok(P0.every(x=>x===P0[0]),'connected');let val=E.reduce((s,[u,v])=>s+Math.abs(u-v),0);ok(val===base-P,'target value '+JSON.stringify({a,b,D,d,base,P,val}));let analyticBase=(m*(a+3*b)-(a%2&&b%2?D-d:a%2?D:b%2?d:0))/4;ok(base===analyticBase,'base formula');return {val,E,type}}
function exact(n,E){let F=Array(1<<n).fill(0);for(let s=1;s<F.length;s++){let c=0;for(let[u,v]of E)c+=((s>>(u-1))&1)!==((s>>(v-1))&1);let q=0;for(let j=0;j<n;j++)if(s>>j&1)q=Math.max(q,F[s^(1<<j)]);F[s]=q+c;}return F[F.length-1]}
let cases={},edges=0,dp=0;for(let D=3;D<=14;D++)for(let d=2;d<D;d++)for(let a=2*d;a<=40;a++){if(Math.floor(a/2)<d)continue;let b=a*D/d;if(b%1||b>90)continue;let ans=make(a,b,D,d);if(!ans)continue;cases[ans.type]=(cases[ans.type]||0)+1;edges+=ans.E.length;if(a+b<=16){ok(exact(a+b,ans.E)===ans.val,'DP');dp++}}
console.log({cases,edges,dp});

