// Exact integer tests of the bipartite hard-core and three-colour pinning reductions.
const assert=require("node:assert/strict");
function pc(x){let n=0;while(x){n++;x&=x-1}return n}
function G(n,E){let A=Array(n).fill(0);for(let [i,j] of E){A[i]|=1<<j;A[j]|=1<<i}return A}
function graphs(n){let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)E.push([i,j]);return Array.from({length:2**E.length},(_,k)=>G(n,E.filter((_,j)=>k>>j&1)))}
function bip(l,r){let E=[];for(let i=0;i<l;i++)for(let j=l;j<l+r;j++)E.push([i,j]);return Array.from({length:2**E.length},(_,k)=>G(l+r,E.filter((_,j)=>k>>j&1)))}
function independent(A,S){for(let i=0;i<A.length;i++)if((S>>i&1)&&(A[i]&S))return false;return true}
function I(A,W){let z=0;for(let S=0;S<1<<A.length;S++)if(independent(A,S)){let v=1;for(let i=0;i<A.length;i++)if(S>>i&1)v*=W[i];z+=v}return z}
function F(A,a,b,pin={}){let z=0;for(let K=0;K<3**A.length;K++){let k=K,colors=[],v=1,ok=true;for(let i=0;i<A.length;i++){let s=k%3;k=Math.floor(k/3);colors.push(s);if(i in pin&&pin[i]!==s){ok=false;break}v*=s===1?a:s===2?b:1}if(!ok)continue;for(let i=0;i<A.length&&ok;i++)for(let j=i+1;j<A.length;j++)if((A[i]>>j&1)&&colors[i]&&colors[j]&&colors[i]!==colors[j]){ok=false;break}if(ok)z+=v}return z}
let covers=0;
for(let n=0;n<=4;n++)for(let A of graphs(n))for(let b of [-2,-1,1,2]){
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(A[i]>>j&1)E.push([i,n+E.length/2],[j,n+E.length/2]);
 let m=E.length/2,H=G(n+m,E),W=Array(n).fill(b).concat(Array(m).fill(-1));
 let expected=0;for(let S=0;S<1<<n;S++)if(independent(A,S))expected+=b**(n-pc(S));
 assert.equal(I(H,W),expected);covers++;
}
console.log("weighted vertex-cover subdivision checks",covers);
let pins=0;
for(let l=1;l<=2;l++)for(let r=1;r<=2;r++)for(let A of bip(l,r))for(let [a,b] of [[-2,1],[-1,2],[1,1],[-1,-1],[-2,-2]]){
 let n=l+r,E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(A[i]>>j&1)E.push([i,j]);for(let i=0;i<l;i++)E.push([i,n]);for(let j=l;j<n;j++)E.push([j,n+1]);
 let H=G(n+2,E),J=G(n+2,E.concat([[n,n+1]])),expected=I(A,Array(l).fill(a).concat(Array(r).fill(b)));
 assert.equal(F(H,a,b,{[n]:1,[n+1]:2}),a*b*expected+0);
 if(a===b){let x=0,y=0;for(let p=1;p<=2;p++)for(let q=1;q<=2;q++){x+=F(H,a,b,{[n]:p,[n+1]:q});y+=F(J,a,b,{[n]:p,[n+1]:q})}assert.equal(x-y,2*a*b*expected+0)}
 pins++;
}
console.log("opposite-colour pinning checks",pins);
let leaf=0;for(let n=1;n<=3;n++)for(let A of graphs(n))for(let [a,b] of [[-2,1],[-1,0],[1,1],[-1,-1],[-2,-2]]){
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(A[i]>>j&1)E.push([i,j]);E.push([0,n]);
 for(let p=0;p<=2;p++)assert.equal(F(G(n+1,E),a,b,{0:p}),F(A,a,b,{0:p})*[1+a+b,1+a,1+b][p]+0);leaf++;
}
console.log("root leaf conditional checks",leaf);
// J transform after clearing denominators: use integer y,x and
// enumerate F(x/y,(1-y)/y) multiplied by y^n.
let jd=0;
for(let n=0;n<=4;n++)for(let A of graphs(n))for(let x of [-2,1,2])for(let y of [-1,1,2]){
 let L=0,R=0;for(let S=0;S<1<<n;S++){let C=S;for(let i=0;i<n;i++)if(S>>i&1)C|=A[i];L+=x**pc(S)*y**(pc(C)-pc(S));let T=(1<<n)-1-C;
 for(let U=T;;U=(U-1)&T){R+=x**pc(S)*(1-y)**pc(U)*y**(n-pc(S)-pc(U));if(!U)break}}
 assert.equal(L,R);jd++;
}
console.log("bivariate domination transform checks",jd);

let rootchecks=0;
for(let l=1;l<=2;l++)for(let r=1;r<=2;r++)for(let A of bip(l,r))for(let [a,b] of [[-2,1],[-1,3],[2,2],[-1,-1]]){
 const n=l+r,W=Array(l).fill(a).concat(Array(r).fill(b));
 for(let root=0;root<n;root++){
 let P=0,Q=0;for(let S=0;S<1<<n;S++)if(independent(A,S)){let w=1;for(let i=0;i<n;i++)if(i!==root&&(S>>i&1))w*=W[i];if(S>>root&1)Q+=w;else P+=w}
 let E=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(A[i]>>j&1)E.push([i,j]);E.push([root,n]);let H=G(n+1,E),P2=0,Q2=0;for(let S=0;S<1<<(n+1);S++)if(independent(H,S)){let w=1;for(let i=0;i<n;i++)if(S>>i&1)w*=W[i];if(S>>n&1)Q2+=w;else P2+=w}
 assert.equal(P2,P+W[root]*Q);assert.equal(Q2,P);rootchecks++;
 }
}
console.log("rooted bipartite projective update checks",rootchecks);
console.log("PASS");
