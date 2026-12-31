// Independent exact enumeration of minimum ternary Fourier rivals,
// followed by all affine dual spaces through n=7.
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function stir(n,k){let row=Array(k+1).fill(0n);row[0]=1n;for(let i=1;i<=n;i++){let nxt=Array(k+1).fill(0n);for(let j=1;j<=Math.min(i,k);j++)nxt[j]=row[j-1]+BigInt(j)*row[j];row=nxt}return row[k]}
function expected(n,k){return (2n**BigInt(k+1))*stir(n+1,n-k+1)}
let fixtures=0, pairs=0;
for(let n=1;n<=4;n++){
 const N=1<<n,full=(1<<N)-1;
 const characters=Array.from({length:N},(_,s)=>{let r=0;for(let x=0;x<N;x++)if(pop(s&x)%2===0)r|=1<<x;return r});
 for(let k=0;k<n;k++){
   const w=1<<(n-k), d=n-k-1, low=characters.filter((_,j)=>pop(j)<=d);
   let count=0;
   for(let supp=1;supp<=full;supp++){
     if(pop(supp)!==w)continue;
     for(let pos=supp;pos;pos=(pos-1)&supp){
       if(pop(pos)!==w/2)continue;
       pairs++;
       const neg=supp^pos;
       if(low.every(mask=>pop(mask&pos)===pop(mask&neg)))count++;
     }
   }
   if(BigInt(count)!==expected(n,k))throw Error('direct count mismatch');
   console.log('direct',n,k,count);fixtures++;
 }
}
let spaces=0,cosets=0,affFixtures=0;
function allRREF(n,k,fn){
 function pivots(start,left,ps){
  if(!left){
   const free=Array.from({length:n},(_,i)=>i).filter(i=>!ps.includes(i));
   const entries=[];
   for(let i=0;i<k;i++)for(let j of free)if(j>ps[i])entries.push([i,j]);
   let rows=ps.map(j=>1<<j);
   function rec(t){if(t===entries.length){fn(rows,ps);return}
     const [i,j]=entries[t];rec(t+1);rows[i]^=1<<j;rec(t+1);rows[i]^=1<<j;}
   rec(0);return;
  }
  for(let j=start;j<=n-left;j++)pivots(j+1,left-1,[...ps,j]);
 }
 pivots(0,k,[]);
}
for(let n=1;n<=7;n++)for(let k=0;k<n;k++){
 let good=0;
 allRREF(n,k,(rows,ps)=>{
  spaces++;
  let C=[0];for(let r of rows)C.push(...C.map(x=>x^r));
  let seen=new Uint8Array(1<<n), valid=0;
  for(let z=0;z<(1<<n);z++)if(!seen[z]){
   let max=0;for(let h of C){seen[h^z]=1;max=Math.max(max,pop(h^z))}
   if(max<=k)valid++;
   cosets++;
  }
  if(valid>1)throw Error('nonunique ball-contained coset');
  if(valid===1) good++;
 });
 if(BigInt(good)*(2n**BigInt(k+1))!==expected(n,k)) throw Error('affine count mismatch');
 affFixtures++;
}
console.log('PASS',JSON.stringify({directCases:fixtures,balancedAssignments:pairs,affineCases:affFixtures,linearSpaces:spaces,affineCosets:cosets}));
