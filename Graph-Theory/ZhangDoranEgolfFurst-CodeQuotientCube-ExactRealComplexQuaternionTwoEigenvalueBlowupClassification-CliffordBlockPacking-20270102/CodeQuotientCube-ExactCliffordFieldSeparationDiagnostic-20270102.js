// Portable integer diagnostic for the scalar examples in the code-quotient cube paper.
// Quaternion units: signed integers ±1(real), ±2(i), ±3(j), ±4(k).
const pc=x=>{let s=0;while(x){x&=x-1;s++}return s;};
const parity=(x,y)=>{let s=0;for(let i=0;i<31;i++)if((x>>>i)&1)s^=pc(y&((1<<i)-1))&1;return s};
const gmul=([a,x],[b,y])=>[a*b*(parity(x,y)?-1:1),x^y];
const ginv=([a,x])=>[a*(parity(x,x)?-1:1),x];
const unit=[[0,0,0,0,0],[0,1,2,3,4],[0,2,-1,4,-3],
 [0,3,-4,-1,2],[0,4,3,-2,-1]];
const mul=(a,b)=>Math.sign(a)*Math.sign(b)*unit[Math.abs(a)][Math.abs(b)];
const assert=x=>{if(!x)throw Error('check failed')};
function rep(n,C,chars){
 const N=1<<n, min=x=>Math.min(...C.map(c=>x^c));
 const reps=Array.from({length:N},(_,x)=>x).filter(x=>min(x)===x),idx=new Map(reps.map((x,j)=>[x,j]));
 const T=Array.from({length:n},(_,i)=>reps.map(x=>{
   const g=gmul([1,1<<i],[1,x]),y=min(g[1]),h=gmul(ginv([1,y]),g);
   assert(C.includes(h[1]));return [idx.get(y),h[0]*chars.get(h[1])];
 }));
 let squares=0,anticommute=0,degree=0;
 for(let x=0;x<reps.length;x++){
   const neighbors=new Set;
   for(let i=0;i<n;i++){
     let [y,a]=T[i][x], [w,b]=T[i][y];assert(w===x&&mul(b,a)===1&&y!==x);squares++;neighbors.add(y);
     for(let j=i+1;j<n;j++){
       const [z,c]=T[j][x], [u,d]=T[i][z], [v,e]=T[j][y];
       assert(u===v&&mul(d,c)===-mul(e,a));anticommute++;
     }
   }assert(neighbors.size===n);degree+=neighbors.size;
 }
 return {vertices:reps.length,edges:degree/2,squares,anticommute};
}
// Span of the all-one word; g_c^2=-1, character g_c -> i.
const folded6=rep(6,[0,63],new Map([[0,1],[63,2]]));
// Overlap one: supports1..6 and6..11. g_c -> i, g_d -> j.
const c=63,d=2016; // 6 bits shifted by 5, overlap bit5.
const C=[0,c,d,c^d];assert(pc(c)===6&&pc(d)===6&&pc(c^d)===10);
const gd=gmul([1,c],[1,d]);
const q11=rep(11,C,new Map([[0,1],[c,2],[d,3],[c^d,gd[0]*4]]));
// Verify full real folded6 construction: five Clifford monomials on Q5,
// and their product is a symmetric involution commuting with all five.
const R=Array.from({length:5},(_,i)=>Array.from({length:32},(_,x)=>[x^(1<<i),(pc(x&((1<<i)-1))&1)?-1:1]));
const product=(A,B)=>B.map(([y,b])=>[A[y][0],A[y][1]*b]);
let T=R.reduce((A,B)=>product(A,B));
for(let x=0;x<32;x++){assert(T[x][0]===(31^x));const [y,s]=T[x];assert(T[y][0]===x&&T[y][1]===s)}
for(let A of R)assert(JSON.stringify(product(T,A))===JSON.stringify(product(A,T)));
let result={folded6,q11,realFolded6:'product involution, commuting, distinct support',status:'PASS'};
console.log(JSON.stringify(result));
