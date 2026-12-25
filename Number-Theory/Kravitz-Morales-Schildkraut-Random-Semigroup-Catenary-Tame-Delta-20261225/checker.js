// Finite deterministic check for KMS degree estimates; not a proof of probabilistic asymptotics.
// Enumerates every nonempty subset of [2,9] with gcd 1, computes true atoms,
// exact finite factorization distances and first pure-multiple relation.
function gcd(a,b){while(b){let c=a%b;a=b;b=c}return a}
function reachable(G,N){let s=Array(N+1).fill(false);s[0]=true;for(let i=1;i<=N;i++)s[i]=G.some(g=>i>=g&&s[i-g]);return s}
function facts(G,s){let out=[];function rec(i,r,z){if(i===G.length-1){if(r%G[i]===0)out.push(z.concat(r/G[i]));return}for(let k=0;k*G[i]<=r;k++)rec(i+1,r-k*G[i],z.concat(k));}rec(0,s,[]);return out}
function len(z){return z.reduce((a,b)=>a+b,0)}
function dist(a,b){let u=0,v=0;for(let i=0;i<a.length;i++){let d=a[i]-b[i];u+=Math.max(0,d);v+=Math.max(0,-d)}return Math.max(u,v)}
function cat(Z){if(Z.length<2)return 0;let seen=new Set([0]),max=0;while(seen.size<Z.length){let best=Infinity,jbest=-1;for(let i of seen)for(let j=0;j<Z.length;j++)if(!seen.has(j)){let d=dist(Z[i],Z[j]);if(d<best){best=d;jbest=j}}seen.add(jbest);max=Math.max(max,best)}return max}
let cases=0,elements=0,firsts=0,deltaChecks=0;
for(let mask=1;mask<256;mask++){
 let A=Array.from({length:8},(_,i)=>i+2).filter((_,i)=>mask>>i&1);
 if(A.reduce(gcd)!==1)continue;
 let G=[];for(let a of A)if(!G.length||!reachable(G,a)[a])G.push(a);
 let m=G[0],M=G.at(-1),R=reachable(G,200),F=R.lastIndexOf(false);
 if(F<0||F>=190||M>F+m)throw Error('F or atom');
 let k=1;while(facts(G,k*m).length===1)k++;
 let Z=facts(G,k*m),C=cat(Z),other=Z.filter(z=>z[0]!==k);
 if(other.some(z=>z[0]!==0)||C<k||other.some(z=>len(z)*A[1]>k*m))throw Error('first relation');
 // exact first-multiple no selected-element relation checked separately
 let Rother=reachable(A.slice(1),k*m-1);
 // if some chosen generator is reducible via m, may precede true atom relation;
 // regression only invokes implication for no-other-selected-sum threshold
 let N=0;for(let j=1;j<k;j++)if(Rother[j*m]){N=j*m-1;break}
 if(N===0)N=k*m-1;
 let gaps=k-Math.max(...other.map(len));
 if(gaps*A[1]<k*(A[1]-m))throw Error('Delta lower');
 firsts++;
 let maxT=0,maxC=0,maxD=0;
 for(let s=0;s<=Math.max(F+2*M,k*m);s++){
  if(!R[s])continue;let Z=facts(G,s),C=cat(Z),D=0;
  let lens=[...new Set(Z.map(len))].sort((a,b)=>a-b);for(let j=1;j<lens.length;j++)D=Math.max(D,lens[j]-lens[j-1]);
  if(D>C)throw Error('Delta upper');deltaChecks++;
  let T=0;for(let i=0;i<G.length;i++)if(s>=G[i]&&R[s-G[i]]){
   let W=Z.filter(z=>z[i]>0);for(let z of Z)T=Math.max(T,Math.min(...W.map(w=>dist(z,w))))
  }
  if(T*m>F+2*M)throw Error('tame bound');
  maxC=Math.max(maxC,C);maxT=Math.max(maxT,T);maxD=Math.max(maxD,D);elements++;
 }
 if(maxC>maxT||maxC<k||maxD<gaps)throw Error('global finite bounds');
 cases++;
}
console.log('PASS',cases,'semigroups',elements,'finite factorization enumerations',firsts,'first pure relations',deltaChecks,'Delta-chain checks');
