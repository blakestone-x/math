// Binary 4x4 common invertible shift for four arbitrary matrices.
const L=1<<16,d=4;
function rank(x){let a=[x&15,(x>>4)&15,(x>>8)&15,x>>12],r=0;for(let j=0;j<4;j++){let k=r;while(k<4&&!(a[k]>>j&1))k++;if(k===4)continue;[a[r],a[k]]=[a[k],a[r]];for(let i=r+1;i<4;i++)if(a[i]>>j&1)a[i]^=a[r];r++;}return r}
const invs=new Uint8Array(L),GL=[];for(let x=0;x<L;x++)if(rank(x)===4){GL.push(x);invs[x]=1}
function rowadd(x,i,j){return x^(((x>>j)&0x1111)<<i)}
function coladd(x,i,j){return x^(((x>>(4*j))&15)<<(4*i))}
function generators(r){let G=[];for(let i=0;i<r;i++)for(let j=0;j<r;j++)if(i!==j)G.push(x=>coladd(rowadd(x,i,j),j,i));for(let i=r;i<4;i++)for(let j=r;j<4;j++)if(i!==j){G.push(x=>rowadd(x,i,j));G.push(x=>coladd(x,i,j))}for(let i=0;i<r;i++)for(let j=r;j<4;j++){G.push(x=>rowadd(x,i,j));G.push(x=>coladd(x,i,j))}return G;}
let seed=0x97ad23; function rng(){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return seed>>>0;} for(let i=GL.length-1;i>0;i--){let j=rng()%(i+1);[GL[i],GL[j]]=[GL[j],GL[i]];} let allPairs=0,allOrbits=0,maxWitness=0,totalWitness=0,totalMarks=0,byRank=[];
for(let r=0;r<=4;r++){
 let A=0;for(let i=0;i<r;i++)A|=1<<(5*i);
 let seen=new Uint8Array(L),G=generators(r),reps=[],sizes=[];
 for(let x=0;x<L;x++)if(!seen[x]){let q=[x];seen[x]=1;for(let l=0;l<q.length;l++)for(let g of G){let z=g(q[l]);if(!seen[z]){seen[z]=1;q.push(z)}}reps.push(x);sizes.push(q.length);}
 let max=0,rankMarks=0;
 const AB=GL.filter(b=>invs[b^A]);
 for(let C of reps){let covered=new Uint8Array(L),count=0,w=0;
 for(let B of AB)if(invs[B^C]){
  w++;for(let D of GL){let x=B^D;if(!covered[x]){covered[x]=1;count++;}rankMarks++;}
  if(count===L)break;
 }
 if(count!==L){let x=covered.indexOf(0);throw Error("counterexample rank="+r+" A="+A+" C="+C+" D="+x+" count="+count)}
 max=Math.max(max,w);totalWitness+=w;
 }
 allPairs+=sizes.reduce((a,b)=>a+b,0);allOrbits+=reps.length;maxWitness=Math.max(maxWitness,max);totalMarks+=rankMarks;byRank.push({r,orbits:reps.length,orbitSizes:sizes,maximumWitnesses:max,rankMarks});
}
console.log(JSON.stringify({GL:GL.length,allPairs,allOrbits,maxWitness,totalWitness,totalMarks,byRank,status:"PASS"}));