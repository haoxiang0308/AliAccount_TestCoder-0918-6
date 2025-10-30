# Exemplos de Blocos de Código com Destaque de Sintaxe

## Exemplo em Python

```python
def hello_world():
    """
    Função simples para imprimir uma saudação
    """
    print("Olá, mundo!")
    for i in range(5):
        print(f"Número: {i}")

# Chamando a função
hello_world()
```

## Exemplo em JavaScript

```javascript
// Função para calcular o fatorial de um número
function factorial(n) {
    if (n <= 1) {
        return 1;
    }
    return n * factorial(n - 1);
}

console.log(`Fatorial de 5 é: ${factorial(5)}`);

// Exemplo de uso de arrow function e promises
const fetchData = () => {
    return new Promise((resolve) => {
        setTimeout(() => {
            resolve("Dados recebidos!");
        }, 1000);
    });
};

fetchData().then(result => console.log(result));
```

## Exemplo em HTML

```html
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exemplo HTML</title>
</head>
<body>
    <header>
        <h1>Meu Cabeçalho</h1>
        <nav>
            <ul>
                <li><a href="#home">Início</a></li>
                <li><a href="#about">Sobre</a></li>
                <li><a href="#contact">Contato</a></li>
            </ul>
        </nav>
    </header>
    <main>
        <p>Este é um parágrafo de exemplo.</p>
    </main>
    <footer>
        <p>&copy; 2025 Exemplo de Site</p>
    </footer>
</body>
</html>
```

## Exemplo em CSS

```css
/* Estilos básicos para o corpo da página */
body {
    font-family: 'Arial', sans-serif;
    margin: 0;
    padding: 20px;
    background-color: #f5f5f5;
    color: #333;
}

/* Estilo para cabeçalhos */
h1 {
    color: #2c3e50;
    text-align: center;
    border-bottom: 2px solid #3498db;
    padding-bottom: 10px;
}

/* Estilo para links */
a {
    color: #3498db;
    text-decoration: none;
    transition: color 0.3s ease;
}

a:hover {
    color: #2980b9;
    text-decoration: underline;
}

/* Estilo para botões */
.button {
    display: inline-block;
    padding: 10px 20px;
    background-color: #3498db;
    color: white;
    border-radius: 5px;
    cursor: pointer;
    border: none;
    font-size: 16px;
}

.button:hover {
    background-color: #2980b9;
}
```

## Exemplo em SQL

```sql
-- Consulta para obter informações de usuários
SELECT u.id, u.nome, u.email, u.data_registro
FROM usuarios u
WHERE u.data_registro >= '2025-01-01'
  AND u.status = 'ativo'
ORDER BY u.data_registro DESC;

-- Criação de uma tabela de exemplo
CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2),
    categoria_id INT,
    data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inserção de dados de exemplo
INSERT INTO produtos (nome, preco, categoria_id)
VALUES 
    ('Produto A', 29.99, 1),
    ('Produto B', 39.99, 2),
    ('Produto C', 19.99, 1);
```