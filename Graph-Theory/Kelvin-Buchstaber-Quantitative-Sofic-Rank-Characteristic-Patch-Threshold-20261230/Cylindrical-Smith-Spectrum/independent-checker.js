// Independent exact finite-field test: quotient dimensions and unimodular operations.
let seed=0x3fa8c921;
function rnd(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n;}
const mod=(x,p)=>(x%p+p)%p;
function inv(x,p){for(let i=1;i<p;i++)if(mod(x*i,p)==1)return i;throw Error("nonunit");}
function trim(x,p){let a=x.map(v=>mod(v,p));while(a.length&&!a.at(-1))a.pop();return a;}
function dgcd(x,y,p){let a=trim(x,p),b=trim(y,p);while(b.length){while(a.length>=b.length){let k=a.length-b.length,c=mod(a.at(-1)*inv(b.at(-1),p),p);for(let j=0;j<b.length;j++)a[j+k]=mod(a[j+k]-c*b[j],p);while(a.length&&!a.at(-1))a.pop();} [a,b]=[b,a];}return a.length-1;}
function qr(A,p){A=A.map(x=>x.map(v=>mod(v,p)));let m=A.length,n=A[0].length,row=0;for(let j=0;j<n&&row<m;j++){let v=row;while(v<m&&!A[v][j])v++;if(v==m)continue;[A[row],A[v]]=[A[v],A[row]];let q=inv(A[row][j],p);for(let k=j;k<n;k++)A[row][k]=mod(q*A[row][k],p);for(let i=row+1;i<m;i++){let c=A[i][j];if(c)for(let k=j;k<n;k++)A[i][k]=mod(A[i][k]-c*A[row][k],p);}row++;}return row;}
function reduce(x,g,p){let a=Array(g).fill(0);for(let i=0;i<x.length;i++)a[i%g]=mod(a[i%g]+x[i],p);return a;}
function mul(a,b,g,p){let c=Array(g).fill(0);for(let i=0;i<g;i++)for(let j=0;j<g;j++)c[(i+j)%g]=mod(c[(i+j)%g]+a[i]*b[j],p);return c;}
function add(a,b,p){return a.map((v,i)=>mod(v+b[i],p));}
function diagRank(M,p,g){let n=M.length,m=M[0].length,A=Array.from({length:n*g},()=>Array(m*g).fill(0));for(let i=0;i<n;i++)for(let j=0;j<m;j++)for(let k=0;k<g;k++)for(let l=0;l<g;l++)A[i*g+k][j*g+(k+l)%g]=M[i][j][l];return qr(A,p);}
let R={scalar:0,scalar_nonreduced:0,scalar_strict:0,matrix:0,matrix_nonreduced:0,rank_checks:0,zigzag:0};
for(let p of [2,3,5,7])for(let g=1;g<=14;g++){let f=Array(g+1).fill(0);f[0]=-1;f[g]=1;
  // All polynomials of degree at most 4, excluding zero (p=7 truncated to degree 2).
  let D=p==7?3:5;
  for(let k=1;k<p**D;k++){let h=k,a=[];for(let j=0;j<D;j++){a.push(h%p);h=Math.floor(h/p);}let pred=g-dgcd(f,a,p);if(diagRank([[reduce(a,g,p)]],p,g)!=pred)throw Error("scalar");R.scalar++;R.scalar_nonreduced+=g%p==0;R.scalar_strict+=pred<g;}
  for(let h=0;h<19;h++){let n=1+rnd(4),m=1+rnd(4),r=rnd(Math.min(n,m)+1);let M=Array.from({length:n},()=>Array.from({length:m},()=>Array(g).fill(0)));let pred=0;
    for(let i=0;i<r;i++){let a=Array.from({length:1+rnd(19)},()=>rnd(p));if(!trim(a,p).length)a[0]=1;pred+=g-dgcd(f,a,p);M[i][i]=reduce(a,g,p);}
    if(diagRank(M,p,g)!=pred)throw Error("diag");R.rank_checks++;
    for(let s=0;s<6;s++){
      if(n>1){let i=rnd(n),j=(i+1+rnd(n-1))%n,c=Array.from({length:g},()=>rnd(p));M[i]=M[i].map((x,k)=>add(x,mul(c,M[j][k],g,p),p));}
      if(m>1){let i=rnd(m),j=(i+1+rnd(m-1))%m,c=Array.from({length:g},()=>rnd(p));for(let k=0;k<n;k++)M[k][i]=add(M[k][i],mul(c,M[k][j],g,p),p);}
    }
    if(diagRank(M,p,g)!=pred)throw Error("mixed");R.rank_checks++;R.matrix++;R.matrix_nonreduced+=g%p==0;
  }
  for(let m=1;m<=40;m++){let a=Array(g).fill(0);a[0]=-1;a[m%g]++;let x=m,y=g;while(y)[x,y]=[y,x%y];if(diagRank([[a]],p,g)!=g-x)throw Error("zigzag");R.zigzag++;}
}
console.log(JSON.stringify(R));
