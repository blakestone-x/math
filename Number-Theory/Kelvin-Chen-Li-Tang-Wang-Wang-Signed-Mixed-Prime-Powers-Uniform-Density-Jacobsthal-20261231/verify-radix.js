"use strict";
function weight(a,n,M=new Map([[0,0],[1,1]])){if(M.has(n))return M.get(n);let q=Math.floor(n/a),d=n%a;let w=d===0?weight(a,q,M):Math.min(d+weight(a,q,M),a-d+weight(a,q+1,M));M.set(n,w);return w}
function A(a,h){if(h<0)return 0;let b=Math.floor(a/2);if(a%2){let d=Math.floor(h/b),l=h+1-b*d;return ((2*l-1)*a**d+1)/2}
 if(h<b)return h+1;if(h<a-1)return a*(h+1-b)+b;return a*a*A(a,h-(a-1))-a*(a-1)/2}
let cases=0, weights=0, parity=0, Bchecks=0, bfs=0;
function ok(v,m){if(!v)throw Error(m)}
for(let a=2;a<=16;a++){
 let M=new Map([[0,0],[1,1]]),nmax=1,record=1,first=[1];for(let n=1;n<=400000;n++){
  let w=weight(a,n,M);weights++;if(w>record){for(let h=record;h<w;h++)first[h]=n;record=w}
 }
 for(let h=0;h<record;h++){ok(A(a,h)===first[h],"first "+[a,h,A(a,h),first[h]]);cases++}
 if(a%2===0){let b=a/2,seen=new Map();for(let q=0;q<400000;q++){let t=Math.min(weight(a,q,M),weight(a,q+1,M));if(!seen.has(t))seen.set(t,q)}
 for(let [t,z] of seen){let expected=t<b?t:a*(A(a,t-b)-1)+b;ok(z===expected,"B "+[a,t,z,expected]);Bchecks++}}
 // Independent bounded exponent exhaustive DP exact weight; choose enough
 // room to contain displayed interval, compare only where DP finds a witness.
 const pow=[];for(let p=1;p<=5000;p*=a)pow.push(p);let S=new Set([0]),seen=new Map([[0,0]]);
 for(let h=1;h<=5;h++){let T=new Set();for(let x of S)for(let p of pow){T.add(x+p);T.add(x-p)}
 S=T;for(let x of S)if(!seen.has(x))seen.set(x,h);
 for(let n=0;n<=120;n++)if(seen.has(n)){ok(weight(a,n,M)===seen.get(n),"BFS discrepancy");bfs++}
 if(a%2){let R=A(a,h)-1;for(let n=-Math.min(R,120);n<=Math.min(R,120);n++)if((n-h)%2===0){ok(S.has(n),"odd radix exact padding");parity++}}
 else if(h>=a+1){let R=A(a,h-a+2)-1;for(let n=-Math.min(R,120);n<=Math.min(R,120);n++){ok(S.has(n),"even radix exact padding");parity++}}
 }
}
let positive=0,positiveBoundary=0;
for(let a=2;a<=12;a++){let M=new Map([[0,0],[1,1]]);let P=[1];for(let p=a;p<=30000;p*=a)P.push(p);let S=new Set([0]);for(let h=1;h<=12;h++){let T=new Set();for(let n of S)for(let p of P)if(n+p<=3000)T.add(n+p);S=T;let d=Math.floor(h/(a-1)),r=h+1-d*(a-1),N=(r+1)*a**d-1;
for(let n=h;n<Math.min(N,3001);n+=a-1){ok(S.has(n),"positive exact h interval "+[a,h,n]);positive++}
if(N<=3000){let digit=0;for(let n=N;n;n=Math.floor(n/a))digit+=n%a;ok(digit===h+1,"first positive digit gap");positiveBoundary++}
}}
console.log({cases,weights,Bchecks,bfs,parity,positive,positiveBoundary})
