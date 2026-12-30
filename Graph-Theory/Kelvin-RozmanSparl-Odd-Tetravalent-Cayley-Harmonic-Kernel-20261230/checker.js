// Standalone exact determinant checker: no numerical linear algebra.
const mod=(a,m)=>((a%m)+m)%m;
function reduce(co){let p=co.slice();for(let i=p.length-1;i>=8;i--){const c=p[i];p[i]=0;for(const [j,v] of [[7,1],[5,-1],[4,1],[3,-1],[1,1],[0,-1]])p[i-8+j]+=v*c;}return p.slice(0,8);}
let zeros=[], cases=0;
for(let a=0;a<15;a++)for(let b=0;b<15;b++)for(let c=0;c<15;c++){
 const p=Array(15).fill(0);
 for(const i of [-1,1])for(const j of [-1,1])for(const k of [-1,1])p[mod(i*a+j*b+k*c,15)]++;
 for(const t of [a,b,c])for(const i of [-1,1])p[mod(i*t,15)]--;
 for(const i of [-1,1])p[mod(i*3*(a+b+c),15)]++;
 const actual=reduce(p).every(x=>x===0);
 const x=[a,b,c];
 const expected=[0,1,2].some(i=>[5,10].includes(x[i])&&x[(i+1)%3]===x[(i+2)%3]&&[3,6,9,12].includes(x[(i+1)%3]));
 if(actual!==expected)throw Error('determinant mismatch at '+x);
 if(actual)zeros.push(x);
 cases++;
}
let annih=[];
for(let a=0;a<15;a++)for(let b=0;b<15;b++)for(let c=0;c<15;c++)
 if(zeros.every(([x,y,z])=>(a*x+b*y+c*z)%15===0))annih.push([a,b,c]);
if(zeros.length!==24||annih.length!==1||annih[0].some(Boolean))throw Error('incorrect support');
console.log({cases,zeroCount:zeros.length,annihilator:annih});
