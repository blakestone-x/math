// Exact derivative of killed hitting equations, independent tangent basis.
function gcd(a,b){if(a<0n)a=-a;while(b){[a,b]=[b,a%b]}return a}
function R(a,b=1n){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}
const add=(x,y)=>R(x[0]*y[1]+y[0]*x[1],x[1]*y[1]),mul=(x,y)=>R(x[0]*y[0],x[1]*y[1]),neg=x=>[-x[0],x[1]];
const eq=(x,y)=>x[0]===y[0]&&x[1]===y[1],sum=a=>a.reduce(add,R(0));
let checks=0;
for(let n=4;n<=9;n++){
 const N=n-2,Harm=sum(Array.from({length:n-1},(_,i)=>R(1,i+1))),C=mul(R(n-1,n),Harm),alpha=mul(R(-1,N),C),gamma=mul(R(1,N*(N-1)),add(R(1),neg(C))),beta=mul(R(N),gamma);
 for(let i=0;i<n;i++){
 let off=Array.from({length:n},(_,j)=>j).filter(j=>j!==i),pivot=off.at(-1);
 for(let j of off.slice(0,-1)){
 const H=Array.from({length:n},()=>Array(n).fill(0));H[i][j]=1;H[i][pivot]=-1;
 let c=Array.from({length:n},(_,k)=>H.reduce((s,row)=>s+row[k],0));
 for(let x=0;x<n;x++)for(let y=0;y<n;y++)if(x!==y){
 let z=Array.from({length:n},(_,k)=>k).filter(k=>k!==x&&k!==y),D=R(0);
 for(let mask=0;mask<1<<z.length;mask++){
 let S=z.filter((_,k)=>(mask>>k)&1),B=[y,...S],b=B.length,U=Array.from({length:n},(_,k)=>k).filter(k=>!B.includes(k));
 let g=k=>R(b*H[k][y]-B.reduce((s,l)=>s+H[k][l],0),b);
 let dh=mul(R(n-1,n),add(g(x),mul(R(1,b),sum(U.map(g)))));
 D=add(D,S.length%2?neg(dh):dh);
 }
 let expected=sum([mul(add(alpha,neg(beta)),R(H[x][y])),mul(neg(gamma),R(H[y][x])),mul(beta,R(c[y])),mul(gamma,R(c[x]))]);
 if(!eq(D,expected))throw Error(JSON.stringify([n,i,j,x,y]));checks++;
 }
 }
 }
}
console.log({checks,range:[4,9]});