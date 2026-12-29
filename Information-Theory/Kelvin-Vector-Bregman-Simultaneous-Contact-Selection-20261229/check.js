
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b){[a,b]=[b,a%b]}return a;}
function R(a,b=1n){a=BigInt(a);b=BigInt(b);if(!a)return [0n,1n];if(b<0n){a=-a;b=-b;}let d=gcd(a,b);return [a/d,b/d]}
function add(a,b){return R(a[0]*b[1]+b[0]*a[1],a[1]*b[1])}
function mul(a,b){return R(a[0]*b[0],a[1]*b[1])}
function div(a,b){return R(a[0]*b[1],a[1]*b[0])}
function sub(a,b){return add(a,[-b[0],b[1]])}
function pow(a,n){let x=R(1);for(let k=0;k<n;k++)x=mul(x,a);return x}
function eq(a,b){return a[0]===b[0]&&a[1]===b[1]}
function pc(x){let n=0;for(;x;x>>=1)n+=x&1;return n}
let pivots=0,rows=0,energy=0,fixtures=0;
for(let d=1;d<=5;d++)for(let g of [R(1,4),R(1,2),R(3,2),R(3)])for(let t of [R(1,5),R(1,2),R(9,10)]){
 let kk=mul(g,t),h=sub(g,kk),B=R(7,3),n=(1<<d)-1;
 let M=Array.from({length:n},(_,i)=>Array.from({length:n},(_,j)=>{let a=pc((i+1)&(j+1));return sub(sub(pow(add(R(1),g),a),R(1)),mul(kk,R(a)));}));
 let w=Array.from({length:n},(_,i)=>pc(i+1)===1?div(B,h):R(0)),bv=Array.from({length:n},(_,i)=>mul(B,R(pc(i+1))));
 let q=R(0),b=R(0);
 for(let i=0;i<n;i++){let v=R(0);for(let j=0;j<n;j++)v=add(v,mul(M[i][j],w[j]));if(!eq(v,bv[i]))throw Error("KKT");rows++;q=add(q,mul(v,w[i]));b=add(b,mul(bv[i],w[i]));}
 if(!eq(q,b))throw Error("energy");energy++;
 // Exact symmetric Gaussian elimination for SPD.
 let A=M.map(r=>r.map(x=>x.slice()));
 for(let i=0;i<n;i++){if(A[i][i][0]<=0n)throw Error("not SPD");pivots++;for(let j=i+1;j<n;j++)for(let k=j;k<n;k++){A[j][k]=sub(A[j][k],div(mul(A[i][j],A[i][k]),A[i][i]));A[k][j]=A[j][k];}}
 fixtures++;
}
console.log({fixtures,pivots,rows,energy});

