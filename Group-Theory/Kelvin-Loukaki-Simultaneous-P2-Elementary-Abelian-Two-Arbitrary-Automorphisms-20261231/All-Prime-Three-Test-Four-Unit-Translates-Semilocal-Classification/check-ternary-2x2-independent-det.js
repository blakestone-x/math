// independent exact 2x2 all triples via row encoding determinant
const V=Array.from({length:81},(_,z)=>Array.from({length:4},(_,i)=>Math.floor(z/3**i)%3));
function inv(a){return (a[0]*a[3]-a[1]*a[2])%3!==0}
let G=V.map((a,i)=>inv(a)?i:-1).filter(i=>i>=0),can=V.map(a=>G.map(i=>inv(a.map((v,j)=>(v+V[i][j])%3))));
let count=0,min=Infinity,sum=0;
for(let a=0;a<81;a++)for(let b=a;b<81;b++)for(let c=b;c<81;c++){let k=0;for(let i=0;i<G.length;i++)if(can[a][i]&&can[b][i]&&can[c][i])k++;if(!k)throw Error("bad");min=Math.min(min,k);sum+=k;count++}console.log({GL:G.length,count,min,sum})