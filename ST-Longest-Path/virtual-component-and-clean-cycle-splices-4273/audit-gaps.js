// Supplemental local geometry check; run: node audit-gaps.js
let tests=0;
for(let d=3;d<=101;d+=2){
 const slots=2*d;
 let signatures=new Set();
 for(let gap=0;gap<slots;gap++){
  let sig=0n;
  for(let c=0;c<d;c++)if(c<=gap&&gap<c+d)sig|=1n<<BigInt(c);
  signatures.add(sig.toString());
 }
 if(signatures.size!==slots)throw Error('duplicate signatures '+d);
 for(let a=1;a<slots;a+=2)for(let b=a;b<slots;b+=2){
  let good=false;
  for(let t=0;t<slots;t++){
   if((a-t+slots)%slots<d&&(b-t+slots)%slots<d){good=true;break;}
  }
  if(!good)throw Error('gap counterexample '+d);
  tests++;
 }
}
console.log(tests+' exact external-gap pairs passed');
