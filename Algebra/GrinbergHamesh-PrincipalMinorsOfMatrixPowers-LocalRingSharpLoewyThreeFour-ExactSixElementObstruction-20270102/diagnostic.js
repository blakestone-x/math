// Exact F2 algebra, six-dimensional quotient F2[x,y]/(xy,x³+y³,(x,y)^4).
// Bits encode (1,x,y,x²,y²,x³=y³); multiplication explicit monomial table.
const expo=[[0,0],[1,0],[0,1],[2,0],[0,2],[3,0]];
function prodMon(i,j){const a=expo[i][0]+expo[j][0],b=expo[i][1]+expo[j][1];if(a&&b||a+b>3)return 0;if(a+b===3)return 1<<5;let k=expo.findIndex(x=>x[0]===a&&x[1]===b);if(k<0)throw Error("monomial");return 1<<k}
function mul(x,y){let v=0;for(let i=0;i<6;i++)if(x>>i&1)for(let j=0;j<6;j++)if(y>>j&1)v^=prodMon(i,j);return v}
function det(A){if(!A.length)return 1;let s=0;for(let j=0;j<A.length;j++)s^=mul(A[0][j],det(A.slice(1).map(r=>r.filter((_,i)=>i!==j))));return s}
function matmul(A,B){return A.map(a=>B[0].map((_,j)=>a.reduce((s,x,i)=>s^mul(x,B[i][j]),0)))}
const x=2,y=4,A=[[1,1,0,0],[0,1,y,x],[x,0,1,y],[y,0,x,1]];
const A2=matmul(A,A),minors=[];
for(let mask=0;mask<16;mask++){let I=Array.from({length:4},(_,i)=>i).filter(i=>mask>>i&1);let d=det(I.map(i=>I.map(j=>A[i][j])));if(d!==1)throw Error("principal minor "+mask);minors.push(d)}
const bad=det([[A2[1][1],A2[1][2]],[A2[2][1],A2[2][2]]]);
if(bad!==33)throw Error("square defect");
let assoc=0;
for(let i=0;i<64;i++)for(let j=0;j<64;j++)for(let k=0;k<64;k++){if(mul(mul(i,j),k)!==mul(i,mul(j,k)))throw Error("associativity");assoc++}
console.log(JSON.stringify({result:"PASS",ringSize:64,principalMinors:minors.length,squareMinorBits:bad,nonzeroDefectBits:bad^1,associativityChecks:assoc}));
