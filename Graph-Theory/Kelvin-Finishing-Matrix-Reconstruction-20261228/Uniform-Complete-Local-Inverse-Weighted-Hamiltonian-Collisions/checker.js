// Exact tangent-basis diagnostic for the complete-support finishing-map Jacobian.
// Run node checker.js. The theorem is proved analytically for all n.
const gcd=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){let c=a%b;a=b;b=c}return a};
const q=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]};
const add=(x,y)=>q(x[0]*y[1]+y[0]*x[1],x[1]*y[1]);
const sub=(x,y)=>q(x[0]*y[1]-y[0]*x[1],x[1]*y[1]);
const mul=(x,y)=>q(x[0]*y[0],x[1]*y[1]);
const eq=(x,y)=>x[0]===y[0]&&x[1]===y[1];
let entries=0,subsets=0,bases=0;
for(let n=4;n<=8;n++){
 let N=n-2,h=q(0);for(let j=1;j<n;j++)h=add(h,q(1,j));
 let C=mul(q(n-1,n),h),alpha=mul(q(-1,N),C),gamma=mul(q(1,N*(N-1)),sub(q(1),C)),beta=mul(q(N),gamma);
 for(let i=0;i<n;i++){
  const js=Array.from({length:n},(_,j)=>j).filter(j=>j!==i),last=js.pop();
  for(let j of js){
   let H=Array.from({length:n},()=>Array(n).fill(0));H[i][j]=1;H[i][last]=-1;bases++;
   let c=Array.from({length:n},(_,x)=>H.reduce((s,row)=>s+row[x],0));
   for(let x=0;x<n;x++)for(let y=0;y<n;y++)if(x!==y){
    let Z=Array.from({length:n},(_,z)=>z).filter(z=>z!==x&&z!==y),direct=q(0);
    for(let mask=0;mask<1<<N;mask++){
     let B=[y],U=[x];for(let z=0;z<N;z++)(mask>>z&1?B:U).push(Z[z]);
     let b=B.length,g=i=>b*H[i][y]-B.reduce((s,z)=>s+H[i][z],0);
     let num=(n-1)*(b*g(x)+U.reduce((s,z)=>s+g(z),0));
     direct=add(direct,q((b%2===1?1:-1)*num,n*b*b));subsets++;
    }
    let predicted=add(add(mul(sub(alpha,beta),q(H[x][y])),mul(gamma,q(-H[y][x]))),add(mul(beta,q(c[y])),mul(gamma,q(c[x]))));
    if(!eq(direct,predicted))throw Error([n,i,j,x,y].join(" "));entries++;
   }
  }
 }
}
console.log(JSON.stringify({bases,entries,subsets,result:"PASS"}));
// Actual output: {"bases":130,"entries":5274,"subsets":233376,"result":"PASS"}