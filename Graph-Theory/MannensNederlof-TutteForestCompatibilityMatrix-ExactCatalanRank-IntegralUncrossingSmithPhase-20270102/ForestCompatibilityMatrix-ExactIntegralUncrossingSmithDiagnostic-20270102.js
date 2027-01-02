// Exact finite identities and determinant/rank regression; Node.js.
function check(x,s){if(!x)throw Error(s)}
function parts(n){let P=[];function rec(p,m){if(p.length===n){P.push(p);return}for(let i=0;i<=m+1;i++)rec([...p,i],Math.max(m,i))}rec([],-1);return P}
function nc(p){let n=p.length;for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)for(let c=b+1;c<n;c++)for(let d=c+1;d<n;d++)if(p[a]===p[c]&&p[b]===p[d]&&p[a]!==p[b])return false;return true}
function E(p){let M=new Map(),e=[];for(let i=0;i<p.length;i++)if(M.has(p[i]))e.push([M.get(p[i]),i]);else M.set(p[i],i);return e}
function compat(a,b,n){let p=Array.from({length:n},(_,i)=>i);function f(x){while(p[x]!==x)x=p[x];return x}for(let [x,y]of a.concat(b)){x=f(x);y=f(y);if(x===y)return 0;p[x]=y}return 1}
const ids=[["0101",["0000","0001","0010","0011","0100","0110","0111"]],["01010",["00000","00010","00100","00110","01000","01100","01110"]]];
const parse=s=>s.split("").map(Number);
let local=0;
for(let [a,T]of ids){let n=a.length;check(T.every(w=>nc(parse(w))),"NC");for(let q of parts(n)){let v=T.reduce((s,w,j)=>s+[-1,1,1,-1,1,-1,1][j]*compat(E(parse(w)),E(q),n),0);check(v===compat(E(parse(a)),E(q),n),"local "+a+" "+q);local++}}
function rank(M,p){let k=0;for(let j=0;j<M[0].length&&k<M.length;j++){let i=k;while(i<M.length&&!M[i][j])i++;if(i===M.length)continue;[M[i],M[k]]=[M[k],M[i]];let v=1;while(v*M[k][j]%p!==1)v++;for(let l=k+1;l<M.length;l++){let a=M[l][j]*v%p;if(a)for(let z=j;z<M[0].length;z++)M[l][z]=(M[l][z]-a*M[k][z]+p*p)%p}k++}return k}
function dyad(n,h){let a=Array(h+1).fill(0);a[0]=1;for(let j=0;j<2*n;j++){let b=a.map(()=>0);for(let i=0;i<=h;i++){if(i)b[i-1]+=a[i];if(i<h)b[i+1]+=a[i]}a=b}return a[0]}
function det(M){let a=M.map(row=>row.map(BigInt)),n=a.length,prev=1n,sgn=1n;for(let k=0;k<n-1;k++){let i=k;while(i<n&&!a[i][k])i++;if(i===n)return 0n;if(i!==k){[a[i],a[k]]=[a[k],a[i]];sgn=-sgn}let d=a[k][k];for(let i=k+1;i<n;i++)for(let j=k+1;j<n;j++){let z=d*a[i][j]-a[i][k]*a[k][j];check(z%prev===0n,"bareiss");a[i][j]=z/prev}prev=d}return sgn*a[n-1][n-1]}
function bin(n,k){if(k<0||k>n)return 0n;let z=1n;for(let j=1;j<=k;j++)z=z*BigInt(n-j+1)/BigInt(j);return z}
function abs(a){return a<0n?-a:a}
let count=0,rankChecks=0;
for(let n=1;n<=6;n++){
 let P=parts(n),N=P.filter(nc),E0=P.map(E),E1=N.map(E),A=E0.map(a=>E0.map(b=>compat(a,b,n))),B=E1.map(a=>E1.map(b=>compat(a,b,n)));count+=A.length**2+B.length**2;
 let num=1n,den=1n;for(let j=1;j<=Math.floor((n+1)/2);j++){let i=2*j-1,a=bin(2*n,n-i)-2n*bin(2*n,n-i-1)+bin(2*n,n-i-2);if(a>=0n)num*=BigInt(j)**a;else den*=BigInt(j)**(-a)}
 check(abs(det(B))*den===num,"det "+n);
 for(let p of [2,3,5,7]){let d=dyad(n,2*p-2);check(rank(A.map(r=>r.slice()),p)===d,"full rank "+n+" "+p);check(rank(B.map(r=>r.slice()),p)===d,"NC rank "+n+" "+p);rankChecks+=2}
}
console.log("PASS",local,"local full-column identities,",count,"matrix entries,",rankChecks,"modular rank comparisons, 6 exact determinants.");
