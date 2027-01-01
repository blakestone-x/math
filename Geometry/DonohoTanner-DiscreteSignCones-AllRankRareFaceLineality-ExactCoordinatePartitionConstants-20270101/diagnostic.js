// Exact finite diagnostic for cube flats and ternary chamber counts.
// Run: node DiscreteSignConeRareLinealityDiagnostic.js
function rk(rows){let a=rows.map(r=>r.map(BigInt));let r=0,n=a[0]?.length||0;for(let j=0;j<n&&r<a.length;j++){let k=r;while(k<a.length&&a[k][j]==0n)k++;if(k==a.length)continue;[a[r],a[k]]=[a[k],a[r]];for(let t=r+1;t<a.length;t++){let p=a[r][j],q=a[t][j];if(q)for(let c=j;c<n;c++)a[t][c]=p*a[t][c]-q*a[r][c]}r++}return r}
function tern(r){let list=[];for(let x=0;x<3**r;x++){let a=Array.from({length:r},(_,i)=>Math.floor(x/3**i)%3-1),v=a.find(t=>t);if(v==1)list.push(a)}return list}
let R=[];for(let r=1;r<=3;r++){let V=tern(r),Rr=0;for(let x=0;x<1<<V.length;x++){let S=V.filter((_,j)=>(x>>j)&1);Rr+=(-1)**(S.length+rk(S))}R.push([r,V.length,Rr])}
let r=4,V=tern(r),maps=Array.from({length:r+1},()=>new Map);maps[0].set(0n,1);maps[r].set((1n<<BigInt(V.length))-1n,0);
function rec(S,at,j){if(S.length==j){if(rk(S)<j)return;let m=0n;for(let i=0;i<V.length;i++)if(rk([...S,V[i]])==j)m|=1n<<BigInt(i);maps[j].set(m,0);return}for(let i=at;i<V.length;i++)rec([...S,V[i]],i+1,j)}
for(let j=1;j<r;j++)rec([],0,j);
let R4=1;for(let j=1;j<=r;j++)for(let [m,_] of maps[j]){let mu=0;for(let t=0;t<j;t++)for(let [a,b] of maps[t])if((m&a)==a)mu-=b;maps[j].set(m,mu);R4+=Math.abs(mu)}
R.push([4,V.length,R4]);
if(JSON.stringify(R)!="[[1,1,2],[2,4,8],[3,13,96],[4,40,5376]]")throw Error("chamber counts");
let stats={flats:0,maximal:0,gaps:0,counts:0};const pc=x=>{let n=0;while(x){x&=x-1;n++}return n};
function stir(n,k){if(n==0)return k==0?1:0;if(k<1||k>n)return 0;return k*stir(n-1,k)+stir(n-1,k-1)}
for(let d=2;d<=5;d++){
 let M=1<<(d-1),all=1<<M,V=Array.from({length:M},(_,s)=>[1,...Array.from({length:d-1},(_,j)=>1-2*((s>>j)&1))]),ranks=Array.from({length:all},(_,u)=>rk(V.filter((_,i)=>(u>>i)&1)));
 let counts=Array(d+1).fill(0);
 for(let f=1;f<all;f++){let k=ranks[f],ok=true;for(let b=(all-1)^f;b;b&=b-1)if(ranks[f|(b&-b)]==k){ok=false;break}if(!ok)continue;stats.flats++;let m=pc(f);if(m==2**(k-1)){stats.maximal++;counts[k]++}else{if(4*m>3*2**(k-1))throw Error("gap");stats.gaps++}}
 for(let k=1;k<=d;k++){if(counts[k]!=(2**(d-k))*stir(d,k))throw Error("count");stats.counts++}
}
console.log("PASS "+JSON.stringify({R,rank4Flats:maps.map(m=>m.size),stats}));
