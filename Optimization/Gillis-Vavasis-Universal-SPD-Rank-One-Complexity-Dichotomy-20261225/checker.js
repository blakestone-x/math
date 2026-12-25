// Exact integer regressions: signed block neutralization, PSD sign witness, and diagonal-loading scalar inequalities at p=1.
let seed=0xc1397a0c;function rand(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n;}function H(i,j){let k=i&j,p=0;while(k){p^=1;k&=k-1}return p?-1:1;}
function norm(A){let m=A.length,n=A[0].length,best=-1,bestu,bestv;for(let z=0;z<(1<<m);z++){let u=Array.from({length:m},(_,i)=>z>>i&1?1:-1);let a=Array.from({length:n},(_,j)=>u.reduce((s,x,i)=>s+x*A[i][j],0));let h=a.reduce((s,x)=>s+Math.abs(x),0);if(h>best){best=h;bestu=u;bestv=a.map(x=>x>=0?1:-1)}}return{h:best,u:bestu,v:bestv};}
let tests=0;for(let m=1;m<=3;m++)for(let n=1;n<=3;n++)for(let tr=0;tr<10;tr++)for(let L of [1,2]){
let A=Array.from({length:m},()=>Array.from({length:n},()=>rand(2)?1:-1)),N=(m+n)*L;
let B=Array.from({length:N},(_,i)=>Array.from({length:N},(_,j)=>{let x=Math.floor(i/L),y=Math.floor(j/L);return (x<m)===(y<m)?H(i%L,j%L):(x<m?A[x][y-m]:A[y][x-m]);}));
let a=norm(A),b=norm(B),ss=[...a.u,...a.v].flatMap(x=>Array(L).fill(x)),psd=ss.reduce((sum,x,i)=>sum+ss.reduce((t,y,j)=>t+x*y*B[i][j],0),0),base=2*L*L*a.h,r=(m*m+n*n)*L;
if((b.h-base)**2>L*r*r || (psd-base)**2>L*r*r)throw Error("block bound");
if(psd>b.h)throw Error("PSD candidate cannot beat unrestricted");tests++;
}
let scalars=0;for(let b of [-1,1])for(let lambda=2;lambda<=50;lambda++)for(let x=-300;x<=300;x++){let d=Math.abs(b+lambda-x)-Math.abs(b+lambda)-Math.abs(b-x)+Math.abs(b);if(Math.abs(d)>2*Math.min(lambda,Math.abs(x)))throw Error("scalar loading inequality");scalars++;}
const result={tests,scalars,status:"PASS"};if(typeof nodeOutput==="function")nodeOutput(result);else console.log(JSON.stringify(result));