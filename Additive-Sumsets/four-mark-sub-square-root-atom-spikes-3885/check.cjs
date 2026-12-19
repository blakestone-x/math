const gcd=(a,b)=>{a=Math.abs(a);b=Math.abs(b);while(b)[a,b]=[b,a%b];return a;};
function eg(a,b){if(!b)return [a,1,0];const [g,x,y]=eg(b,a%b);return [g,y,x-Math.trunc(a/b)*y];}
const det=(u,v)=>u[0]*v[1]-u[1]*v[0];

function countSail(p,q,D){
 const j=gcd(q,D),m=D/j;
 const h=(((-p*eg(q/j,m)[1])%m)+m)%m;
 const c=(p*j+q*h)/D;
 let rays=[[m-q/j,-j-h+c],[q/j,-c],[0,j],[-m,h]];
 for(let i=0;i<4;i++){let x=rays[i][0],y=rays[i][1],g=gcd(x,y);rays[i]=[x/g,y/g];}
 let ct=0,S=new Set();
 function add(x,y){let k=x+','+y;if(!S.has(k)){if(S.has((-x)+','+(-y)))++ct;S.add(k);}return true;}
 for(let i=0;i<4;i++){
  let [x,y]=rays[i],v=rays[(i+1)%4],D=x*v[1]-y*v[0];
  if(!add(x,y))return false;
  if(D<=0)continue;
  const [g,a,b]=eg(x,y);let U=-g*b,V=g*a,dt=U*v[1]-V*v[0],j=Math.ceil(-dt/D);
  U+=j*x;V+=j*y;dt+=j*D;
  while(true){
   if(!add(U,V))return false;
   if(dt===0)break;
   let k=Math.ceil(D/dt),tx=k*U-x,ty=k*V-y,nd=k*dt-D;
   x=U;y=V;D=dt;U=tx;V=ty;dt=nd;
  }
 }
 return ct;
}



const mod=(n,m)=>((n%m)+m)%m;
const prime=n=>{if(n<2)return false;for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true;};
const assert=(q,msg)=>{if(!q)throw Error(msg);};
let sampled=0, exactPairs=0, fixtures=0, directions=0, largestDegree=0;
for(const P of [210,330,390,5005,46189,7429]){
 const AB=[];for(let B=4;B*B<=P;B++)if(P%B===0){let A=P/B;if(A<=2*B&&gcd(A,B)===1)AB.push([A,B]);}
 if(!AB.length)continue;
 let b=127*Math.max(...AB.map(([A,B])=>A*A+B*B))+1;
 while(!prime(b))b++;
 const labels=new Map(), seen=new Set();let total=0;
 for(const [A,B] of AB){
  const z=mod(b*eg(B,A)[1],A);
  const N=Math.ceil((b-B*z)/(A*B))+3;
  assert([Math.floor(b/P)+3,Math.floor(b/P)+4].includes(N),"label");
  let population=0;
  for(let h=Math.ceil(2*B/5);h<=Math.floor(9*B/20);h++){
   const lo=Math.ceil(b/8),hi=Math.floor(b/6), x=lo+mod(-h*b*eg(A,B)[1]-lo,B);
   if(x>hi)continue;
   const k=Math.floor((hi-x)/B); population+=1+k;
   if(h!==(Math.ceil(2*B/5))&&h!==(Math.floor(9*B/20)))continue;
   for(const j of new Set([0,Math.floor(k/2),k])){
    const p=x+j*B,q=(A*p+h*b)/B;
    assert(Number.isInteger(q)&&p>0&&q>p&&q<b&&Math.min(p,q-p,b-q)>=8*(A*A+B*B),"guard");
    const key=p+','+q;assert(!seen.has(key),"duplicate direction");seen.add(key);
    const oracle=countSail(p,q,b);assert(oracle===N,JSON.stringify({b,p,q,A,B,oracle,N}));sampled++;
   }
  }
  assert(population>0,"empty rectangle");
  labels.set(N,(labels.get(N)??0)+population);
  total+=population;directions++;
 }
 assert(labels.size<=2&&Math.max(...labels.values())>=total/2,"aggregation");
 exactPairs+=total;fixtures++;largestDegree=Math.max(largestDegree,b);
}
console.log({fixtures,directions,sampled,exactPairs,largestDegree});
