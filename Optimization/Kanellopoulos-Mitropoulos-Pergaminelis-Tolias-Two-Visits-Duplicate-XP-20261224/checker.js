function balancedMatchingDP(A,D,T){
 A=[...A].sort((a,b)=>a-b);D=[...D].sort((a,b)=>a-b);T=[...T].sort((a,b)=>a-b);
 let n=A.length;if(n!==D.length||n!==T.length||new Set(A).size!==n)throw Error("invalid");if(!n)return 1n;
 let events=[...new Set([...A,...D])].sort((a,b)=>a-b),aSet=new Set(A),dVals=[...new Set(D)],mult=new Map(dVals.map(d=>[d,D.filter(z=>z===d).length]));
 let B=0;for(let x of events){let balance=A.filter(a=>a<=x).length-D.filter(d=>d<=x).length;if(balance<0)return 0n;B=Math.max(B,balance)}
 let states=new Map([["",{edges:[],count:1n}]]);
 function put(M,edges,count){let k=edges.map(e=>e.join(":")).join(",");let old=M.get(k);if(old)old.count+=count;else M.set(k,{edges,count})}
 for(let i=0;i<events.length;i++){let x=events[i],next=i+1<events.length?events[i+1]:Infinity;
 let g0=A.filter(a=>a<x).length,N=new Map();
 for(let {edges,count} of states.values()){
 let k0=g0-edges.filter(e=>e[0]+e[1]>=2*x).length;
 for(let d of aSet.has(x)?dVals.filter(y=>y>=x):[null]){
 let temp=d===null?edges:[...edges,[x,d]];
 if(temp.filter(e=>e[1]===x).length!==(mult.get(x)||0))continue;
 if(temp.some(e=>temp.filter(f=>f[1]===e[1]).length>(mult.get(e[1])||0)))continue;
 let pending=temp.filter(e=>e[1]>x);if(pending.length>B)throw Error("frontier");
 let sums=temp.map(e=>e[0]+e[1]).filter(c=>c>=2*x&&c<2*next).sort((a,b)=>a-b);
 let factor=1n,k=k0;for(let c of sums){let r=T.filter(t=>t<=c).length-k;if(r<=0){factor=0n;break}factor*=BigInt(r);k++}
 if(factor)put(N,pending,count*factor);
 }
 }
 states=N;
 }
 return states.get("")?.count||0n;
}

function bruteBalanced(A,D,T){
 let n=A.length,total=0n,mult=new Map();for(let d of D)mult.set(d,(mult.get(d)||0)+1);let ds=[...mult.keys()];
 function rec(i,c){if(i===n){let k=0,v=1n;for(let x of c.sort((a,b)=>a-b)){let r=T.filter(t=>t<=x).length-k++;if(r<=0)return;v*=BigInt(r)}total+=v;return}
 for(let d of ds){let z=mult.get(d);if(z&&d>=A[i]){mult.set(d,z-1);rec(i+1,[...c,A[i]+d]);mult.set(d,z)}}}
 rec(0,[]);return total;
}

function check(A,D,T){let a=balancedMatchingDP(A,D,T),b=bruteBalanced(A,D,T);if(a!==b)throw Error(JSON.stringify({A,D,T,a:String(a),b:String(b)}));return a>0n?1:0}
let seed=753951;function r(q){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%q}
let tested=0,yes=0;
for(let i=0;i<10000;i++){let n=1+r(8),A=[],D=[],T=[];while(A.length<n){let x=r(16)-5;if(!A.includes(x))A.push(x)}for(let j=0;j<n;j++){D.push(r(18)-4);T.push(r(32)-8)}yes+=check(A,D,T);tested++}
for(let i=0;i<4000;i++){let n=1+r(9),D=Array.from({length:n},()=>1+r(2*n)).sort((a,b)=>a-b),A=[...D];for(let j=n-2;j>=0;j--)A[j]=Math.min(A[j],A[j+1]-1);let T=[];while(T.length<n){let x=1+r(2*n);if(!T.includes(x))T.push(x)}yes+=check(A,D,T);tested++}
console.log({tested,yes}); // Expected 14000, 4657
