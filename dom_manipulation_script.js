// Script para manipular o DOM e salvar em arquivo com nome aleatório

// Função para gerar um nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.' + extension;
}

// Função para alterar o texto de um elemento e salvá-lo em um arquivo
function manipulateDOMAndSave(selector, newText) {
    // Procura o elemento no DOM
    const element = document.querySelector(selector);
    
    if (element) {
        // Armazena o texto original
        const originalText = element.textContent;
        
        // Altera o texto do elemento
        element.textContent = newText;
        
        // Cria o conteúdo para salvar no arquivo
        const content = `Elemento: ${selector}\nTexto original: ${originalText}\nNovo texto: ${newText}\nTimestamp: ${new Date().toISOString()}`;
        
        // Gera um nome de arquivo aleatório
        const fileName = generateRandomFileName('txt');
        
        // Cria um Blob com o conteúdo
        const blob = new Blob([content], { type: 'text/plain' });
        
        // Cria um link para download
        const link = document.createElement('a');
        link.href = URL.createObjectURL(blob);
        link.download = fileName;
        
        // Simula o clique para baixar o arquivo
        link.click();
        
        console.log(`Texto alterado com sucesso! Arquivo "${fileName}" salvo.`);
        
        return fileName;
    } else {
        console.error(`Elemento com seletor "${selector}" não encontrado.`);
        return null;
    }
}

// Exemplo de uso:
// manipulateDOMAndSave('#myElement', 'Novo texto para o elemento');

// Se estiver em um ambiente Node.js (sem DOM), exporta as funções para uso em testes
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { manipulateDOMAndSave, generateRandomFileName };
}