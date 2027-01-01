// Exact deterministic local-orientation diagnostic, not proof.
// V8/Node compatible; all label arithmetic BigInt.
let seed=20070101;const rand=()=>((seed=Math.imul(seed,1664525)+1013904223|0)>>>0);
let graphs=0,edges=0,partPairs=0,pairChecks=0,repeatCases=0,monochromeCandidatePairs=0,maxDegree=0,maxMultiplicity=0,primeChecks=0;
function isPrime(n){for(let p=2;p*p<=n;p++)if(n%p===0)return false;return n>1;}
function test(n, density) {
 const E=[], incident=Array.from({length:n},()=>[]), adj=Array.from({length:n},()=>new Set());
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(rand()%100<density){const e=E.length;E.push([i,j]);incident[i].push(e);incident[j].push(e);adj[i].add(j);adj[j].add(i);}
 let d=Math.max(...incident.map(a=>a.length));if(!d)return;
 let color=new Array(n).fill(-1);for(let i=0;i<n;i++){let banned=new Set([...adj[i]].map(v=>color[v]));let opts=Array.from({length:d+1},(_,k)=>k).filter(x=>!banned.has(x));color[i]=opts[rand()%opts.length];}
 const q=Math.max(...color)+1;
 let P=Math.max(2*d+1,10),primes=[];while(true){primes=[];for(let i=P;i<=2*P;i++){primeChecks++;if(isPrime(i))primes.push(i);}if(primes.length>=q)break;P*=2;}
 primes=primes.slice(0,q);let C=BigInt(Math.max(...primes));
 let groups=new Map();for(let e=0;e<E.length;e++){const [u,v]=E[e],a=Math.min(color[u],color[v]),c=Math.max(color[u],color[v]);let key=a+','+c;if(!groups.has(key))groups.set(key,[]);groups.get(key).push(e);}
 let b=1;for(let group of groups.values()){let deg=new Array(n).fill(0);for(let e of group){let [u,v]=E[e];b=Math.max(b,++deg[u],++deg[v]);}}
 if(b>1)repeatCases++;maxMultiplicity=Math.max(maxMultiplicity,b);maxDegree=Math.max(maxDegree,d);
 let secondary=new Array(E.length).fill(-1);
 for(let group of groups.values()){partPairs++;let used=Array.from({length:n},()=>new Set());function rec(i){if(i===group.length)return true;let e=group[i], [u,v]=E[e];for(let s=0;s<b;s++)if(!used[u].has(s)&&!used[v].has(s)){used[u].add(s);used[v].add(s);secondary[e]=s;if(rec(i+1))return true;used[u].delete(s);used[v].delete(s);}return false;}if(!rec(0))throw Error('edge coloring failure');}
 const R=1n<<BigInt(b),D=BigInt(d), B1=2n*D*C+1n,B2=D*C*C+1n,B3=2n*D*C*C+1n;
 let L=E.map(([u,v],e)=>{let a=BigInt(primes[color[u]]),c=BigInt(primes[color[v]]);return a+c+B1*a*c+B1*B2*(a*a+c*c)+B1*B2*B3*(R*a*c*(a+c)+(1n<<BigInt(secondary[e])));});
 let sums=incident.map((ies,u)=>{let out=[];for(let m=0;m<1<<ies.length;m++){let total=0n;for(let j=0;j<ies.length;j++)if(m>>j&1)total+=L[ies[j]];out.push(total);}return out;});
 for(let e=0;e<E.length;e++){const [u,v]=E[e];let i=incident[u].indexOf(e),j=incident[v].indexOf(e);for(let m=0;m<sums[u].length;m++)for(let k=0;k<sums[v].length;k++){if(((m>>i)&1)===((k>>j)&1))continue;pairChecks++;if(sums[u][m]===sums[v][k])throw Error('universal collision');}}
 graphs++;edges+=E.length;
}
for(let n=2;n<=11;n++)for(let k=0;k<65;k++)test(n,10+(k*17)%80);
let factorialChecks=0;for(let d=1;d<=100000;d++){let b=1,p=1n;while(p<16n*BigInt(d)){b++;p*=BigInt(b);}if(p<16n*BigInt(d)||(b>1&&p/BigInt(b)>=16n*BigInt(d)))throw Error('factorial');factorialChecks++;}
let result={graphs,edges,partPairs,pairChecks,repeatCases,maxDegree,maxMultiplicity,primeChecks,factorialChecks};if(typeof console!=='undefined')console.log(JSON.stringify(result));
