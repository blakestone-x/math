// Exact F3^2 complete coupling obstruction: all pair-support permutations fail some rank-four zero minor.
const mod=x=>((x%3)+3)%3;
const dot=(a,b)=>mod((a%3)*(b%3)+Math.floor(a/3)*Math.floor(b/3));
const diff=(a,b)=>mod(a%3-b%3)+3*mod(Math.floor(a/3)-Math.floor(b/3));
const seq=m=>Array.from({length:9},(_,i)=>i).filter(i=>m&(1<<i));
const sets=Array.from({length:512},(_,m)=>m).filter(m=>seq(m).length===4);
function zeroMinor(J,X){
  // Signed determinant coefficients modulo omega^3=1, before imposing 1+omega+omega^2=0.
  let dp=Array.from({length:16},()=>[0,0,0]); dp[0][0]=1;
  for(let m=0;m<15;m++){
    let r=seq(m).length;
    for(let c=0;c<4;c++)if(!(m&(1<<c))){
      let sign=seq(m>>(c+1)).length%2?-1:1;
      let e=dot(X[r],J[c]);
      for(let q=0;q<3;q++)dp[m|(1<<c)][(q+e)%3]+=sign*dp[m][q];
    }
  }
  const [a,b,c]=dp[15];return a===b&&b===c;
}
const zeros=new Map(sets.map(j=>[j,new Set(sets.filter(x=>zeroMinor(seq(j),seq(x))))]));
let pairSupport=0, fullSupport=0, hist={};
function run(p,used){
  let i=p.length;
  if(i===9){
    pairSupport++;
    let bad=0;
    for(let [j,xs] of zeros){
      let x=seq(j).reduce((m,i)=>m|(1<<p[i]),0);
      if(xs.has(x))bad++;
    }
    if(!bad)fullSupport++;
    hist[bad]=(hist[bad]||0)+1; return;
  }
  for(let x=0;x<9;x++)if(!(used&(1<<x))&&p.every((y,j)=>dot(diff(i,j),diff(x,y))!==0))run([...p,x],used|(1<<x));
}
// Output-translation normalization: only p(0)=0.
run([0],1);
if(pairSupport!==72||fullSupport!==0||hist[4]!==54||hist[18]!==12||hist[36]!==6)throw Error("unexpected exact support counts");
console.log(JSON.stringify({normalizedPairSupport:pairSupport,normalizedFullSupport:fullSupport,hist}));
