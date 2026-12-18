
function run(n){
 const N=n-1,cut=(a)=>{const i=a.indexOf(0);return a.slice(i).concat(a.slice(0,i));};
 const farey=[[0,1],[1,1]];
 const gcd=(a,b)=>b===0?a:gcd(b,a%b);
 for(let q=2;q<=N;q++)for(let p=1;p<q;p++)if(gcd(p,q)===1)farey.push([p,q]);
 farey.sort(([p,q],[r,s])=>p*s-r*q);
 const slopes=new Set();
 for(let j=1;j<farey.length;j++){const [p,q]=farey[j-1],[r,s]=farey[j],a=p+r,b=q+s;
  slopes.add(Array.from({length:n},(_,i)=>i).sort((i,l)=>(i*a%b)-(l*a%b)).join(','));
 }
 const reduced=(x,j)=>cut(x.filter(v=>v!==j).map(v=>v-(v>j?1:0))).join(',');
 let extreme=0,all=0;
 function visit(a,left){
  if(!left.length){
    all++;const rows=Array.from({length:n},(_,j)=>reduced(a,j));
    const indicator=rows[0]===rows[N];
    if(indicator!==slopes.has(a.join(',')))throw Error(JSON.stringify(a));
    if(indicator)extreme++;
    const bonds=Array.from({length:N},(_,i)=>{const d=Math.abs(a.indexOf(i)-a.indexOf(i+1));return d===1||d===N});
    for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)if(i!==0||j!==N){
      if((rows[i]===rows[j])!==bonds.slice(i,j).every(Boolean))throw Error(JSON.stringify([a,i,j]));
    }
    return;
  }
  for(const i of left)visit(a.concat(i),left.filter(j=>j!==i));
 }
 visit([0],Array.from({length:N},(_,i)=>i+1));
 return {n,all,extreme};
}
console.log(JSON.stringify(Array.from({length:7},(_,i)=>run(i+3))));