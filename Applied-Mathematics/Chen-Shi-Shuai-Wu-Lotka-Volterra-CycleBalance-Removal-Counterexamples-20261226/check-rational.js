const g=(a,b)=>{a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a};
const R=(a,b=1n)=>{a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let h=g(a,b);return [a/h,b/h]};
const add=([a,b],[c,d])=>R(a*d+b*c,b*d);
const neg=([a,b])=>[-a,b];
const mul=([a,b],[c,d])=>R(a*c,b*d);
const div=([a,b],[c,d])=>R(a*d,b*c);
const sum=xs=>xs.reduce(add,R(0));
const u=[R(8),R(1,4),R(16)],v=[R(8),R(1,128),R(4)];
const L=[[R(-1,64),R(0),R(1,64)],[R(1,64),R(-64),R(0)],[R(0),R(64),R(-1,64)]];
const b=R(999,1000),c=b,h=R(5,2),k=R(20),den=128000n;
const p=[],q=[],M=Array.from({length:6},()=>Array.from({length:6},()=>R(0)));
for(let i=0;i<3;i++){
 p[i]=add(add(u[i],mul(c,v[i])),neg(mul(h,div(sum(L[i].map((z,j)=>mul(z,u[j]))),u[i]))));
 q[i]=add(add(mul(b,u[i]),v[i]),neg(mul(k,div(sum(L[i].map((z,j)=>mul(z,v[j]))),v[i]))));
 let au=R(0),av=R(0);
 for(let j=0;j<3;j++)if(j!==i){
 M[i][j]=mul(h,mul(L[i][j],div(u[j],u[i])));
 M[3+i][3+j]=mul(k,mul(L[i][j],div(v[j],v[i])));
 au=add(au,M[i][j]);av=add(av,M[3+i][3+j]);
 }
 M[i][i]=neg(add(u[i],au)); M[3+i][3+i]=neg(add(v[i],av));
 M[i][3+i]=mul(c,v[i]);M[3+i][i]=mul(b,u[i]);
}
const scaled=([a,b])=>{if((a*den)%b)throw Error('not integer');return a*den/b};
const A=M.map(row=>row.map(x=>-scaled(x)));
if(p.some(x=>x[0]<=0n)||q.some(x=>x[0]<=0n))throw Error('resource');
let perms=0;
function determinant(A){
 let n=A.length,total=0n;
 function rec(i,used,sgn,prod){
 if(i===n){perms++;total+=sgn*prod;return}
 for(let j=0;j<n;j++)if(!(used>>j&1)){
 let inv=0;for(let l=j+1;l<n;l++)inv+=(used>>l&1);
 rec(i+1,used|(1<<j),inv%2?-sgn:sgn,prod*A[i][j]);
 }}
 rec(0,0,1n,1n);return total;
}
let det=determinant(A);
console.log(p.map(scaled).map(String),q.map(scaled).map(String),det.toString(),perms);
if(det!==-3186566092306798099584476703096832n||perms!==720)throw Error('certificate');
