// Independent finite projected-parity check, all G for 4<=n<=6.
// For given G,k solve F·P(v_X)=1 over GF(2) simultaneously,
// and compare solvability (a character -1 on every step) with
// G complete for k=2 mod4 or complement bipartite for k=3 mod4.
// Expected output { total: 100416, bad: 0 }.
const pop=x=>{let r=0;while(x){x&=x-1;r++;}return r;};
let total=0,bad=0;
for(let n=4;n<=6;n++){
 const edges=[];
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)edges.push([i,j]);
 const m=edges.length,J=(1<<m)-1,R=1<<m;
 const cut=[];
 for(let s=0;s<1<<n;s++){
  let f=0;
  for(let l=0;l<m;l++)if(((s>>edges[l][0])^(s>>edges[l][1]))&1)f|=1<<l;
  cut.push(f);
 }
 for(let k=2;k<=n-2;k++){
  const generators=[];
  for(let X=0;X<1<<n;X++)if(pop(X)===k){
   let v=0;
   for(let l=0;l<m;l++)if((X>>edges[l][0]&1)&&(X>>edges[l][1]&1))v|=1<<l;
   generators.push(v);
  }
  for(let G=0;G<=J;G++){
   const basis=Array(m).fill(0);
   let consistent=true;
   for(let v of generators){
    let x=(v&G)|R;
    for(let l=m-1;l>=0;l--){
     if(!(x>>l&1))continue;
     if(basis[l])x^=basis[l];else{basis[l]=x;x=0;break;}
    }
    if(x===R){consistent=false;break;}
   }
   const O=J^G;
   const predicted=k%4===2?G===J:k%4===3?cut.some(c=>(c&O)===O):false;
   if(consistent!==predicted)bad++;
   total++;
  }
 }
}
console.log({total,bad});
if(bad)throw Error("Parity criterion failed");
