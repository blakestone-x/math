// Independent exact Stern recurrence block check. Node JS.
const S=[0n,1n];for(let n=2;n<1024;n++)S[n]=(n%2===0)?S[n>>1]:S[n>>1]+S[(n>>1)+1];
let P=1n;for(let n=256;n<512;n++)P*=S[2*n+1];
const power=P**625n, rhs=1n<<894976n;
if(!(power<rhs))throw Error("certificate failed");
console.log({words:256,pbits:P.toString(2).length,powerbits:power.toString(2).length,rhsbits:rhs.toString(2).length,pass:true});

