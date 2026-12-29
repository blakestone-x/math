"use strict";
const assert=require("assert");
function hw(n){let s=0;while(n){s+=n&1;n>>>=1;}return s;}
function stern(n){if(n===0)return 0;if(n===1)return 1;if(n%2===0)return stern(n/2);return stern((n-1)/2)+stern((n+1)/2);}
let pairs=0,hyps=0,sums=0,maskChecks=0,matrixCases=0,momentCases=0;
for(let d=1;d<=8;d++){
 const N=1<<d, D=Array.from({length:2*N-1},()=>new Set());
 for(let x=0;x<N;x++)for(let y=0;y<N;y++){D[x+y].add(x^y);pairs++;}
 const Z=Array.from({length:2*N-1},()=>new Set());let cnt=Array(2*N-1).fill(0);
 function rec(j,s,c){if(j===d){cnt[s]++;Z[s].add(c);hyps++;return;}for(let z=0;z<3;z++)rec(j+1,s+(z<<j),c|(z===1?1<<j:0));}
 rec(0,0,0);
 for(let s=0;s<2*N-1;s++){
 assert.equal(cnt[s],Z[s].size);assert.equal(Z[s].size,D[s].size);for(const c of Z[s]){assert(D[s].has(c));maskChecks++;}
 assert.equal(cnt[s],stern(Math.min(s,2*N-2-s)+1));assert.equal(D[s].has(0),s%2===0);sums++;
 }
 if(d<=4)for(let t=0;t<=2;t++){
 const M=1<<(t*d),B=1<<t;const f=Array(2*N-1).fill(0),g=Array(2*N-1).fill(0);
 for(let H=0;H<M;H++){matrixCases++;for(let s=0;s<2*N-1;s++){
 let hits=0;for(const c of D[s])if(c!==0){let ok=true;for(let j=0;j<t;j++)if(hw(((H>>(d*j))&(N-1))&c)%2){ok=false;break;}if(ok)hits++;}
 f[s]+=hits;g[s]+=hits*(hits-1);
 }}
 for(let s=0;s<2*N-1;s++){let m=cnt[s]-(s%2===0?1:0);assert.equal(f[s]*B,M*m);assert.equal(g[s]*B*B,M*m*(m-1));momentCases++;}
 }
}
let L=8,P=1n,blocks=0;
for(let w=0;w<(1<<L);w++){let a=1,b=1;for(let j=0;j<L;j++){if((w>>j)&1)a+=b;else b+=a;}P*=BigInt(a+b);blocks++;}
assert(P**625n < 1n<<894976n);
console.log(JSON.stringify({pairs,hyps,sums,maskChecks,matrixCases,momentCases,blocks,certificate:"P^625<2^894976"}));

