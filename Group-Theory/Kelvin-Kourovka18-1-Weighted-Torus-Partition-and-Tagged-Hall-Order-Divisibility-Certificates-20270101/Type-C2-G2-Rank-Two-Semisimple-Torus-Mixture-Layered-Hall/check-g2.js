// Exact torus-lattice diagnostic, not full G2 enumeration or proof.
const assert=(x,m)=>{if(!x)throw Error(m)};
function gcd(a,b){while(b){[a,b]=[b,a%b]}return a}
const lcm=(a,b)=>a/gcd(a,b)*b;
const mul=(A,B)=>[A[0]*B[0]+A[1]*B[2],A[0]*B[1]+A[1]*B[3],A[2]*B[0]+A[3]*B[2],A[2]*B[1]+A[3]*B[3]];
const mod=(a,m)=>((a%m)+m)%m;
const a=[-1,0,3,1],b=[1,1,0,-1],r=mul(a,b),r2=mul(r,r);
const W=[["split",[1,0,0,1],1],["nonsplit",[-1,0,0,-1],1],["short-reflection",a,2],["long-reflection",b,2],["order-six",r,3],["order-three",r2,4]];
function pp(q){for(let p=2;p<=q;p++)if(q%p===0){let n=q;while(n%p===0)n/=p;return n===1?p:0}}
let pairs=0,points=0,arithmetic=0,results=[];
for(const q of [2,3,4,5,7,8,9,11,13,16,17,19,23,25,27,29,31]){
 const h=[q-1,q+1,q*q-1,q*q-q+1,q*q+q+1],row={q,tori:[]};let p=pp(q);
 for(const [name,A,i] of W){
 const m=h[i===1?(name==="split"?0:1):i],counts={};let count=0;
 for(let x=0;x<m;x++)for(let y=0;y<m;y++){
  pairs++;if(mod(q*(A[0]*x+A[1]*y)-x,m)||mod(q*(A[2]*x+A[3]*y)-y,m))continue;
  points++;count++;
  const ord=lcm(m/gcd(x,m),m/gcd(y,m));
  const short=[x,x+y,2*x+y].filter(z=>mod(z,m)===0).length;
  const long=[y,3*x+y,3*x+2*y].filter(z=>mod(z,m)===0).length;
  const k=short+long;
  assert(ord===1?k===6:(k<=3&&(k!==3||ord===3)),"centralizer cap");
  if(i>=3&&ord!==1&&ord!==3)assert(k===0,"rotation regular");
  if(q===2&&name==="long-reflection"&&ord!==1)assert(k<=2,"q2 long reflection");
  counts[k]=(counts[k]||0)+1;
 }
 assert(count===(i===1?m*m:m),"torus size");
 row.tori.push({name,m,count,positiveRoots:counts});
 }results.push(row);
}
for(let q=2;q<=10000;q++){
 const p=pp(q);if(!p)continue;
 const h0=q*q-1,hp=q*q+q+1,hm=q*q-q+1,delta=p===3?1:3;
 assert(gcd(hp,hm)===1&&gcd(h0,hp)*gcd(h0,hm)===delta,"overlap");
 let E=p;while(E<(p===2?8:7))E*=p;const s0=E/p;
 if(q>=3)assert(q*q/2>=s0*(1+3*delta/(h0*hm)),"main inequality");
 if(q>=4&&p!==3)assert(h0*hm>=27*s0,"exception reserve");
 arithmetic++;
}
console.log(JSON.stringify({pairs,points,arithmetic,results}));

