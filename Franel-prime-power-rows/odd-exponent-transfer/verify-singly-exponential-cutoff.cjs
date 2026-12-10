'use strict';
let n=0;for(let a=36n;a<=3000n;a++){const z=2n**(3n*(a-1n));if(z<=2n**24n*a||z<=8n*a**3n||8n*a*a<=80n*a||40n*a>=81n*a*a/10n)throw Error('prime threshold');n++}
if(2n**307n<=2500n*7n*307n||(6n**2n*307n)<=2n*50n**2n)throw Error('positive-depth no-common check');console.log('integer prime-floor checks:',n);console.log('least positive-depth exponential test: passed');
