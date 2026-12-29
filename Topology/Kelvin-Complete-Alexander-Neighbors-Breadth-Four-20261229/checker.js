// Exact BigInt integer certificates, no class group computation.
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
function primes(n){let P=[];for(let p=2n;p*p<=n;p++){if(n%p===0n){P.push(p);while(n%p===0n)n/=p}}if(n>1n)P.push(n);return P}
const data=[
 [2,[[2,1]],[[5,1,1]]],
 [6,[[0,1],[6,1]],[[13,4,1]]],
 [12,[[0,1],[12,1]],[[5,6,1]]],
 [14,[[0,1],[14,1]],[[29,6,1]]],
 [18,[[0,1],[18,1]],[[37,3,1]]],
 [20,[[0,1],[0,3],[6,1]],[[41,2,5]]],
 [26,[[0,1],[26,1]],[[53,15,1]]],
 [30,[[0,1],[30,1]],[[61,25,1]]],
 [44,[[0,1],[0,3],[6,1]],[[89,30,7]]],
 [50,[[0,1],[50,1]],[[101,5,1]]]
];
const mod=(n,d)=>(n%d+d)%d;let unitChecks=0,idealChecks=0,residueChecks=0;
for(let [mi,units,ideals] of data){
 let m=BigInt(mi),a=m*(m+1n),d=2n*m+1n,ps=primes(a),qs=primes(d);
 function strip(n){if(n<0n)n=-n;if(n===0n)throw Error("zero norm");for(let p of ps)while(n%p===0n)n/=p;return n}
 function norm(x,y){return BigInt(x)**2n-a*BigInt(y)**2n}
 let gen=[d-1n];for(let [x,y] of units){let n=norm(x,y);if(strip(n)!==1n)throw Error("not unit");gen.push(mod(n,d));unitChecks++}
 if(ideals.length!==qs.length)throw Error("ideal list");
 for(let q of qs){let matches=ideals.filter(t=>BigInt(t[0])===q);if(q%4n!==1n||matches.length!==1)throw Error("split");let[,x,y]=matches[0];if(strip(norm(x,y))!==q)throw Error("not split ideal generator");idealChecks++}
 const G=new Set([1n]),queue=[1n];while(queue.length){let v=queue.shift();for(let g of gen){let w=mod(v*g,d);if(!G.has(w)){G.add(w);queue.push(w)}}}
 for(let i=1n;i<d;i++){if(G.has(i)!==(gcd(i,d)===1n))throw Error("not full signed norm");residueChecks++}
}
console.log({cases:data.length,unitChecks,idealChecks,residueChecks});
