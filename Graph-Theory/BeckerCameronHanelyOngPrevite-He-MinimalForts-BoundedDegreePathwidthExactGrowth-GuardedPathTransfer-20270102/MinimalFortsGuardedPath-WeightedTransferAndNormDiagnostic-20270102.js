// All arithmetic exact integers. Direct backbone fort enumeration vs transfer.
const assert=(s,m)=>{if(!s)throw Error(m)};
function fort(n,S){if(!S)return false;for(let i=0;i<n;i++)if(!(S>>i&1)){let c=Number(i>0&&(S>>(i-1)&1))+Number(i+1<n&&(S>>(i+1)&1));if(c===1)return false;}return true;}
function brute(a){let m=a.length,n=2*m-1,d=new Uint8Array(1<<n),z=0n;for(let S=1;S<1<<n;S++){let proper=false;for(let t=S;t;t&=t-1)if(d[S^(t&-t)]){proper=true;break;}let f=fort(n,S);d[S]=Number(proper||f);if(f&&!proper){let v=1n;for(let j=0;j<m;j++)if(S>>(2*j)&1)v*=a[j];z+=v;}}return z;}
function transfer(a){if(a.length===1)return a[0];let [A,B,C]=[1n,0n,1n],q=1n;for(let j=1;j<a.length-1;j++){let x=a[j];[A,B,C]=[x*(A+B),B+C,x*A];q*=x;}let prod=a.reduce((x,y)=>x*y,1n);assert(prod%q===0n,'normalization');return (A+B)*(prod/q);}
let cases=0;const w=[1728n,3456n,5184n];for(let m=1;m<=7;m++){for(let trial=0;trial<20;trial++){let a=Array.from({length:m},(_,j)=>w[(trial*(j+1)+j*j+m)%3]);assert(brute(a)===transfer(a),'path transfer');cases++;}}
for(let a of w){let p=t=>t*(t-a)*(t-1n)-a*a;assert(p(a)===-a*a&&p(a+1n)===a,'cubic bracket');}
let det=20*(7*4-6*3)-22*(6*4-6*3)+23*(6*3-7*3);assert(det===-1,'cost norm determinant');console.log('PASS',cases,'weighted path count comparisons; cubic brackets and determinant');
