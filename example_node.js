// Exemplo de uso do script em ambiente Node.js com JSDOM
const { JSDOM } = require('jsdom');

// Criar um DOM virtual
const dom = new JSDOM(`
<!DOCTYPE html>
<html>
<head>
    <title>Teste Node.js</title>
</head>
<body>
    <h1 id="titulo">Título Original</h1>
    <p id="paragrafo">Conteúdo original do parágrafo.</p>
</body>
</html>
`);

// Definir propriedades globais para simular o navegador
global.document = dom.window.document;
global.window = dom.window;
global.Blob = function(content, options) {
    // Em Node.js, simplificamos a implementação do Blob para armazenar o conteúdo
    this.content = Array.isArray(content) ? content : [content];
    this.options = options;
};
global.URL = {
    createObjectURL: function(blob) {
        return 'data:text/plain;base64,' + Buffer.from(blob.content).toString('base64');
    }
};

// Importar o script
const fs = require('fs');
const path = require('path');

// Ler o conteúdo do script original
const scriptContent = fs.readFileSync('./dom_manipulation_script.js', 'utf8');

// Executar o script no contexto atual
eval(scriptContent);

// Função para simular o download do arquivo
function simulateDownload(blob, fileName) {
    // Em Node.js, não podemos simular o download diretamente como no navegador
    // Então vamos salvar o conteúdo em um arquivo com o nome aleatório
    fs.writeFileSync(fileName, blob.content[0]); // blob.content é um array no nosso caso
    console.log(`Arquivo "${fileName}" salvo no sistema de arquivos.`);
}

// Modificar a função para usar o sistema de arquivos em vez do download do navegador
function manipulateDOMAndSaveNode(selector, newText) {
    const element = document.querySelector(selector);
    
    if (element) {
        const originalText = element.textContent;
        element.textContent = newText;
        
        const content = `Elemento: ${selector}\nTexto original: ${originalText}\nNovo texto: ${newText}\nTimestamp: ${new Date().toISOString()}`;
        
        const fileName = generateRandomFileName('txt');
        
        const blob = new Blob([content], { type: 'text/plain' });
        
        // Em vez de criar um link e simular clique, salvamos diretamente
        simulateDownload(blob, fileName);
        
        console.log(`Texto alterado com sucesso! Elemento: ${selector}, Novo texto: ${newText}`);
        
        return fileName;
    } else {
        console.error(`Elemento com seletor "${selector}" não encontrado.`);
        return null;
    }
}

// Exemplo de uso
console.log('Estado original do DOM:');
console.log('Título:', document.querySelector('#titulo').textContent);
console.log('Parágrafo:', document.querySelector('#paragrafo').textContent);

const fileName1 = manipulateDOMAndSaveNode('#titulo', 'Novo Título!');
const fileName2 = manipulateDOMAndSaveNode('#paragrafo', 'Novo conteúdo do parágrafo!');

console.log('\nEstado após alterações:');
console.log('Título:', document.querySelector('#titulo').textContent);
console.log('Parágrafo:', document.querySelector('#paragrafo').textContent);