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
 function add(x,y){let k=x*4294967296+y;if(!S.has(k)){if(S.has(-k))++ct;S.add(k);}return true;}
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


let curves=0, atoms=0, high=0, zeros=0;
const degrees=[...Array.from({length:10},(_,i)=>250+i),270,289,300,307,315,343,389,401];
const inside=(N,b)=> (38*b<=100*N&&100*N<=46*b)||(57*b<=100*N&&100*N<=90*b);
for(const b of degrees){
 const observed=new Map();
 for(let p=1;p<b;p++)for(let q=p+1;q<b;q++)if(gcd(gcd(p,q),b)===1){
  const n=countSail(p,q,b);curves++;
  if(inside(n,b)){observed.set(n,(observed.get(n)??0)+1);high++;}
 }
 for(let N=1;N<=b;N++)if(inside(N,b)){
  const p1=(b+2-N)/2,p2=Math.ceil((b-2*(N-2))/3),d=b-2*(N-2);
  const expected=Number(Number.isInteger(p1)&&gcd(p1,b)===1)
           +2*Number(2*N<b&&(3*p2===d||3*p2===d+1)&&gcd(p2,b)===1);
  if((observed.get(N)??0)!==expected)throw Error(JSON.stringify({b,N,expected,actual:observed.get(N)??0}));
  atoms++;if(expected===0)zeros++;
 }
}
console.log({degrees:degrees.length,curves,atoms,zeros,high});
