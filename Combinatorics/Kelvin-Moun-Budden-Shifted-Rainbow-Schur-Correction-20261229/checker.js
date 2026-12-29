"use strict";
function solve(A,B){let col=[],best=0,bestC=[],nodes=0;function rec(z,k){nodes++;if(k+B-z+1<=best)return;if(z>B){if(k>best){best=k;bestC=col.slice();}return;}let allow=null;for(let x=A;x<z-x;x++){let y=z-x;if(y>B)continue;let a=col[x-A],b=col[y-A];if(a!==b){if(allow===null)allow=[a,b];else allow=allow.filter(c=>c===a||c===b);if(!allow.length)return;}}if(allow===null)allow=Array.from({length:k+1},(_,i)=>k-i);for(let c of allow){col.push(c);rec(z+1,Math.max(k,c+1));col.pop();}}rec(A,0);return {best,bestC,nodes}}
let cases=0,nodes=0,exact=0,counterexamples=0,boundChecks=0,endpoint=0;
function lg(n){let k=0;while(n>=2){n=Math.floor(n/2);k++;}return k;}
for(let A=1;A<=8;A++)for(let B=2*A+1;B<=Math.min(4*A+3,A+18);B++){
 let z=solve(A,B),RS=z.best+1;
 cases++;nodes+=z.nodes;
 let lo=Math.max(A+2,lg(B)+2),hi=A+lg(Math.floor(B/A))+1;
 if(RS<lo||RS>hi)throw Error("bound");boundChecks++;
 if(B<4*A||(B===4*A&&A>=3)){if(RS!==A+2)throw Error("exact");exact++;}
 if(A>=2&&RS!==lg(B)+2)counterexamples++;
 if(B===4*A&&A>=3)endpoint++;
 // independently verify returned coloring has no rainbow triple.
 for(let x=A;x<=B;x++)for(let y=x+1;x+y<=B;y++)if(new Set([z.bestC[x-A],z.bestC[y-A],z.bestC[x+y-A]]).size===3)throw Error("bad witness");
}
console.log(JSON.stringify({cases,nodes,exact,counterexamples,boundChecks,endpoint}));
