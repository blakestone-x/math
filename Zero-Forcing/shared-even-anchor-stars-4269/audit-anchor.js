// Node or hosted JS; all polynomial coefficients use BigInt.
const p=[[1n],[1n,1n]], P=n=>n===-1?[1n]:p[n], C=n=>n===0?[2n]:n===2?[1n,2n]:add(P(n-1),shift(P(n-3),1));
function add(a,b){return Array.from({length:Math.max(a.length,b.length)},(_,i)=>(a[i]??0n)+(b[i]??0n))}
function mul(a,b){let q=Array(a.length+b.length-1).fill(0n);for(let i=0;i<a.length;i++)for(let j=0;j<b.length;j++)q[i+j]+=a[i]*b[j];return q}
function shift(a,k){return Array(k).fill(0n).concat(a)}
function scale(a,k){return a.map(x=>x*k)}
function check(a,b,why){if(b.some((x,i)=>x>(a[i]??0n)))throw new Error(why)}
for(let n=2;n<=200;n++)p.push(add(p[n-1],shift(p[n-2],1)));
let white=0, active=0, marks=0, leaf=0, stars=0, oddAnchor=0, reinforcement=0, oddPair=0, twoChoice=0;
for(let j=1;j<=89;j+=2)for(let k=1;k<=89;k+=2){
  const A=mul(P(j),P(k)), B=shift(mul(P(j-1),P(k-1)),1);
  check(A,B,'one white');check(scale(A,4n),C(j+k+2),'two white');white++;
}
for(let a=7;a<=91;a+=2)for(let b=7;b<=91;b+=2){
  const scaleQ = (a>=11&&b===7)?2n:1n;
  // At b=7 and large a, the actual one-port donor gives two distinct families.
  // Each family independently passes this doubled test, so their sum passes the unscaled test.
  const target=shift(scale(C(Math.abs(a-b)),2n),Math.min(a,b));
  function subcheck(Q){check(scale(mul(shift(Q,2),C(b)),scaleQ),target,'active '+a+','+b);if(scaleQ===1n)active++;else twoChoice++}
  subcheck(P(a-4));for(let j=1;j<a-5;j+=2)subcheck(mul(P(j),P(a-5-j)));
}
for(let a=17;a<=65;a+=2)for(let b=17;b<=65;b+=2){
  const target=shift(scale(C(Math.abs(a-b)),2n),Math.min(a,b));
  for(let j=1;j<=a-8;j+=2)for(let k=1;k<=a-7-j;k+=2){
    const l=a-6-j-k;
    check(mul(shift(mul(mul(P(j),P(k)),P(l)),2),C(b)),target,'internal donor '+a+','+b);
    stars++;
  }
}
for(let n=4;n<=20;n+=2)for(let s=1;s<1<<(n/2);s++){
  const pos=Array.from({length:n/2},(_,j)=>2*j).filter((_,j)=>s>>j&1);
  let polynomial=[1n];for(let j=0;j<pos.length;j++){
    const gap=(pos[j+1]??n+pos[0])-pos[j]-1;
    polynomial=mul(polynomial,P(gap));
  }
  check(scale(polynomial,2n**BigInt(pos.length)),C(n),'all anchor marks');marks++;
}
function leafCheck(chords,blue,donor,spoke){
  const g=Array.from({length:7},(_,i)=>[(i+1)%7,(i+6)%7]);
  for(const [i,j] of chords){g[i].push(j);g[j].push(i)}
  for(let s=0;s<128;s++){
    if(Array.from({length:7},(_,i)=>s>>i&1).filter(Boolean).length!==4)continue;
    if(g.every((neighbors,i)=>!(s>>i&1)||neighbors.filter(j=>!(s>>j&1)).length>=2))throw Error('internal majority');
    leaf++;
  }
  g[donor].push(7);
  if(!g.every((nb,i)=>!blue.includes(i)||nb.filter(j=>!blue.includes(j)).length>=2))throw Error('donor majority pattern');
}
leafCheck([[1,4],[2,5],[3,6]],[0,1,3,5],0);
leafCheck([[1,5],[3,6]],[0,2,4,6],0);
const R=n=>add(C(n),shift([1n],(n+1)/2));
for(let a=7;a<=91;a+=2)for(let e=4;e<=100;e+=2){
  check(add(mul(C(e),C(a)),shift(P(e-1),(a+1)/2)),R(e+a),'odd singleton');oddAnchor++;
}
for(let L=3;L<=99;L+=2)for(let B=4;B<=100;B+=2){
  check(mul(R(L),C(B)),R(L+B),'odd reinforced merge');reinforcement++;
}
for(let L=7;L<=99;L+=2)for(let B=L;B<=99;B+=2){
  check(mul(R(L),R(B)),C(L+B),'two odd reinforced profiles');oddPair++;
}
console.log({white,active,marks,leaf,stars,oddAnchor,reinforcement,oddPair,twoChoice});
