// Exact alternating determinant and two-rectangle difference checks.
// All counts fit exact JS safe integers in this finite range.
const assert=(x,m)=>{if(!x)throw Error(m)};
function perms(a){if(!a.length)return [[]];return a.flatMap((x,i)=>perms(a.filter((_,j)=>i!==j)).map(p=>[x,...p]))}
const PP=perms([0,1,2,3]);
function altCoeff(L,i,j){
  const e=L.map((x,k)=>x+3-k);let z=0;
  // det rows (1,y,x,xy), denominator xy(1-xy)(y-x)(1-x)(1-y).
  for(const p of PP){
    let sg=1;for(let a=0;a<4;a++)for(let b=a+1;b<4;b++)if(p[a]>p[b])sg=-sg;
    const X=e[p[2]]+e[p[3]]-1,Y=e[p[1]]+e[p[3]]-2;
    for(let k=0;k<=i-X;k++)for(let r=0;r<=i-X-k;r++)if(Y+k-r<=j)z+=sg;
  }
  return z;
}
function parameters(L){
  const [A,B,C,D]=L;return [C+D,B-C,Math.min(A-B,C-D),Math.abs(A+D-B-C)];
}
function rectangleCoeff(L,i,j){
  const [a,b,c,d]=parameters(L),L0=a+b+1,U=a+b+c+d+2;let x=0;
  for(let u=a;u<=a+b;u++)for(let l=0;l<=c;l++)for(const [v,s] of [[L0+l,1],[U+l,-1]])
    if(i-u>=Math.abs(j+1-v)&&((i-u-j-1+v)&1)===0)x+=s;
  return x;
}
function delta(L,i,j){
  const [a,b,c]=parameters(L),l=a+b+1,D=i-j-1;
  return Math.max(0,Math.min(l+c,j+1,a+b-D)-Math.max(l,a-D)+1);
}
let ncase=0,inc=0,lc=0;
for(let n=1;n<=26;n++)for(let a=n;a>=0;a--)for(let b=Math.min(a,n-a);b>=0;b--)
for(let c=Math.min(b,n-a-b);c>=0;c--){
  const d=n-a-b-c;if(d<0||d>c)continue;const L=[a,b,c,d];
  for(let i=0;i<=Math.floor(n/2);i++)for(let j=i;j<=Math.floor(n/2);j++){
    const x=altCoeff(L,i,j),y=rectangleCoeff(L,i,j);
    assert(x===y&&x>=0,JSON.stringify({L,i,j,x,y}));ncase++;
    if(i>=1&&j<Math.floor(n/2)){
      const old=rectangleCoeff(L,i-1,j+1),D=delta(L,i,j);
      assert(y-old===D&&D>=0,JSON.stringify({L,i,j,old,y,D}));inc++;
      const nxt=i===j?old:i+1>j-1?rectangleCoeff(L,j-1,i+1):rectangleCoeff(L,i+1,j-1);
      assert(y*y>=old*nxt,JSON.stringify({L,i,j,old,y,nxt}));lc++;
    }
  }
}
(typeof text==="function"?text:console.log)(JSON.stringify({status:"PASS",coefficientCases:ncase,differenceCases:inc,logConcavityCases:lc,maxN:26}));
