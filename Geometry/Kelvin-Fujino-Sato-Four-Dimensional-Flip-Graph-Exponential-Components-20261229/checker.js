'use strict';

const g=([x,y])=>[-y,x-y], orb=x=>[x,g(x),g(g(x))],a=orb([5,3]), b=orb([5,4]),c=orb([4,3]);let P={},names=[];
for(let i=0;i<3;i++){P['h'+i]=[...a[i],0,0];P['v'+i]=[0,0,...a[i]];for(let j=0;j<3;j++){P['t'+i+j]=[...b[i],...b[j]];P['u'+i+j]=[...c[i],...c[j]]}}
const trans=(p,i,j,s)=>{let h=p[0],x=+p[1],y=+p[2];if(h=='h')return (s?'v':'h')+(x+i)%3;if(h=='v')return(s?'h':'v')+(x+j)%3;return h+(s?(y+j)%3:(x+i)%3)+(s?(x+i)%3:(y+j)%3)}
let K=[];for(let T of [['h0','h1','t10','u00','u02'],['h0','t10','t11','u00','u10']])for(let i=0;i<3;i++)for(let j=0;j<3;j++)for(let s=0;s<2;s++)K.push(T.map(p=>trans(p,i,j,s)));

function det(M){if(M.length===1)return M[0][0];let s=0n;for(let j=0;j<M.length;j++)s+=(j%2?-1n:1n)*M[0][j]*det(M.slice(1).map(r=>r.filter((_,k)=>k!==j)));return s;}
const v=[1n,-1n,100n,80n,0n]; let tested=0, blocked=0, nonzero=0,min=null,rowsOut=[], unique=new Set(K.map(S=>S.slice().sort().join(',')));
for(let i=0;i<K.length;i++){let S=K[i];let M=Array.from({length:5},(_,j)=>S.map(x=>j===4?1n:BigInt(P[x][j])));let D=det(M);if(!D)throw Error('singular');let coeff=S.map((_,j)=>det(M.map((r,k)=>r.map((x,l)=>l===j?v[k]:x))));for(let n of coeff){if(!n)throw Error('zero');nonzero++;let a=n<0n?-n:n;min=min===null||a<min?a:min;}
let witnesses=[];for(let side of [1n,-1n]){let positive=S.filter((_,j)=>coeff[j]*D*side>0n);let w=K.findIndex((W,j)=>j!==i&&positive.every(x=>W.includes(x)));if(w<0)throw Error('no witness');tested++;blocked++;witnesses.push([positive,w]);}rowsOut.push({S,det:String(D),coeff:coeff.map(String),witnesses});}
if(unique.size!==36)throw Error('duplicates');
console.log(JSON.stringify({tested,blocked,nonzero,min:String(min),unique:unique.size}));

