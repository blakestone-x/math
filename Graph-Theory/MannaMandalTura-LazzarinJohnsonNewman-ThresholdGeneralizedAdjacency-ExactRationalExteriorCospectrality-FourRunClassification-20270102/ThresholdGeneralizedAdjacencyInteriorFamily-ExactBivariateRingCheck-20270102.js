// Coefficients in Z[R,z]: outer arrays in z, inner arrays in R.
const add=(a,b,s=1n)=>Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]||0n)+s*(b[i]||0n));
function mul(a,b){let c=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)c[i+j]+=a[i]*b[j];return c}
function pa(a,b,s=1n){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>add(a[i]||[0n],b[i]||[0n],s))}
const sh=a=>[[0n],...a], sc=(a,p)=>a.map(x=>mul(x,p)), mQ=a=>pa(sh(a),a);
const R=[0n,1n],Rp1=[1n,1n],R2R=[0n,1n,1n],twoR=[0n,2n];
function calc(runs){let x=[[1n]],y=[[1n]];for(let j=0;j<runs.length;j++){let a=runs[j];if(j%2){[x,y]=[pa(mQ(x),sc(y,a),-1n),mQ(y)]}else{[x,y]=[sh(x),pa(sh(y),sc(x,a))]}}return pa(x,sc(y,R))}
const G=calc([Rp1,twoR,Rp1,R,Rp1,R2R]),H=calc([[1n],R,twoR,R,Rp1,R2R,[1n],R]);const delta=pa(mQ(sh(G)),H,-1n);
if(delta.some(p=>p.some(x=>x!==0n)))throw Error("symbolic identity failed");
const expected=[[0,0,0,0,-2,-6,-6,-2],[0,0,2,12,18,8],[0,-4,-9,4,17,8],[1,-8,-21,-16,-1],[3,-3,-8,-8],[3,2,2],[1,1]].map(p=>p.map(BigInt));
if(pa(G,expected,-1n).some(p=>p.some(x=>x!==0n)))throw Error("coefficient table failed");
console.log("PASS exact Z[R,z] identity and coefficient table");
