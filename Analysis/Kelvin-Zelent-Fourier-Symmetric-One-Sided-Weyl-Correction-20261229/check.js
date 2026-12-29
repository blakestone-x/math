
function isqrt(n){if(n<0n)throw Error();if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));for(;;){let y=(x+n/x)>>1n;if(y>=x)return x;x=y;}}
let counts=0,sines=0;
for(let a=1n;a<=19n;a++)for(let b=a+1n;b<=20n;b++)for(let l=0n;l<=100n;l++){
 let num=4n*((b-a)*l*l+b-2n*a),den=a; // 4W/lambda, l grid endpoint
 if(num<=0n)continue;
 // count strict k>=1: k²*a < num
 let D=isqrt((num-1n)/den),Ne=D+1n;
 if(D*D*den>=num||(D+1n)*(D+1n)*den<num)throw Error("strict count");
 // Both D and Ne within one of sqrt(num/den), check by squaring.
 if((D+1n)*(D+1n)*den<num||D*D*den>num||Ne*Ne*den<num||(Ne-1n)*(Ne-1n)*den>num)throw Error("unit floor");
 counts+=2;
}
for(let R=10n;R<=1000n;R+=7n){let M=R*R/10n;
 // lower ratio (1+R²/4)/(2+R²/4+M²/R²), exact >0.9
 let a=(4n+R*R)*R*R,b=(8n+R*R)*R*R+4n*M*M;
 if(10n*a<=9n*b)throw Error("sine");sines++;
}
let p=1n,q=1n,bin=1n,four=1n,beta=0;
for(let k=1n;k<50n;k++){p*=2n*k-1n;q*=2n*k;bin=bin*2n*(2n*k-1n)/k;four*=4n;
 if(p*four!==q*bin)throw Error("moments");beta++;}
console.log({counts,sines,beta});


