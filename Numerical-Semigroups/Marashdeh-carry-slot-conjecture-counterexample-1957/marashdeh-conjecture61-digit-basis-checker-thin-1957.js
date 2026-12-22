// Exact finite arithmetic certificate (all intermediate integers <2^53).
// Run node thisfile.js. DP a[v] gives max number of non-m primitive summands among representations of v, -1 if unreachable.
function check(k){
let K=k**3,delta=3*K,gamma=3*K/2,m=3*gamma,c=3*m+delta,N=c+m;
let Y=new Set();for(let i=0;i<k;i++)for(let j of [1,k,k*k]){Y.add(i*j);Y.add(K-i*j);}
let X=[...Y].sort((a,b)=>a-b).map(y=>gamma+y),G=[m,...X.map(g=>m+g)];
let a=new Int8Array(N);a.fill(-1);a[0]=0;
for(let v=0;v<N;v++)if(a[v]>=0)for(let g of G)if(v+g<N)a[v+g]=Math.max(a[v+g],a[v]+(g!==m));
let A=0,O=0,V=0,n=0,D=0;for(let t=0;t<m;t++){let w=t;while(w<N&&a[w]<0)w+=m;if(w>=N){A++;continue}D++;if(t!==0)O+=Math.floor((w-a[w]*m)/m);for(let j=1;w+(j-1)*m<c;j++){n++;for(let g of X)if(w+j*(m+g)>=N)V++}}
let W0=G.length*n-4*D+4*m-c;return {k,K,m,c,delta,x:X.length,A,O,V,n,D,W0,W0plusA:W0+A,gap:O-V-A,conductorExact:a[c-1]<0}
}
const expected12={k:12,K:1728,m:7776,c:28512,delta:5184,x:57,A:1815,O:5126,V:3309,n:1211,D:5961,W0:48986,W0plusA:50801,gap:2,conductorExact:true};
const expected16={k:16,K:4096,m:18432,c:67584,delta:12288,x:77,A:4725,O:12210,V:6009,n:2127,D:13707,W0:117222,W0plusA:121947,gap:1476,conductorExact:true};
for (const expected of [expected12,expected16]){
 let actual=check(expected.k);
 for(const name in expected)if(actual[name]!==expected[name])throw Error(name+" mismatch");
 if(actual.O<=actual.V+actual.A)throw Error("not a counterexample");
 console.log("PASS",actual);
}
