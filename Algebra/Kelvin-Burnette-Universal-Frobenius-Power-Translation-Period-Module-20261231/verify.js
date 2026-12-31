
const choose=(n,k)=>{let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a};
function vecs(n,m){if(m===0)return [[]];return Array.from({length:n},(_,i)=>i).flatMap(i=>vecs(n,m-1).map(x=>[i,...x]))}
function digitSums(v,p,a){let s=[];for(let k=a-1;k>=0;k--)s.push(v.reduce((z,x)=>z+Math.floor(x/p**k)%p,0));return s}
function lex(v,p){for(let x of v){if(x<p-1)return true;if(x>p-1)return false}return false}
function polyMul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
let tested=0,pairs=0;
for(let [p,a,m] of [[2,1,1],[2,1,5],[2,2,1],[2,2,2],[2,2,5],[2,3,2],[2,3,4],[2,3,5],[3,1,5],[3,2,1],[3,2,2],[3,2,3],[3,2,4],[3,3,3],[5,1,4],[5,2,2],[5,2,3],[7,1,3]]){
 let r=p**a,V=vecs(r,m),G=V.filter(v=>digitSums(v,p,a).every(s=>s===p-1));
 let A=choose(m+p-2,p-1),B=choose(m+p-2,p-2);
 if(BigInt(G.length)!==A**BigInt(a))throw Error('generator count');
 let H=Array(m*(r-1)+1).fill(0n),count=0n,max=-1;
 for(let e of V){let survives=true;for(let f of G){pairs++;if(f.every((v,i)=>v<=e[i])){survives=false;break}}if(survives!==lex(digitSums(e,p,a),p))throw Error('lex failure');if(survives){let n=e.reduce((x,y)=>x+y,0);H[n]++;count++;max=Math.max(max,n)}tested++}
 let D=0n,P=Array(H.length).fill(0n);
 for(let j=0;j<a;j++){D+=A**BigInt(a-1-j)*B*BigInt(p)**BigInt(m*j);let P1=Array((p-2)*p**j+1).fill(0n);for(let s=0;s<=p-2;s++)P1[s*p**j]=choose(m+s-1,s);let P2=[1n];for(let i=0;i<m;i++)P2=polyMul(P2,Array(p**j).fill(1n));let R=polyMul(P1,P2),off=r-p**(j+1);for(let k=0;k<R.length;k++)P[k+off]+=A**BigInt(a-1-j)*R[k]}
 if(count!==D||P.some((x,i)=>x!==H[i]))throw Error('Hilbert formula');
 let top=m===1?r-2:r+(m-2)*p**(a-1)-m;if(max!==top)throw Error('top degree');
 console.log(p,a,m,'monomials',V.length,'generators',G.length,'length',String(count),'top',max);
}
console.log('total exponent vectors',tested,'direct generator divisibility checks',pairs)
