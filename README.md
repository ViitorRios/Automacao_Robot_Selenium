# 🤖 Projeto de Automação de Testes - Kabum

Este projeto contém testes automatizados para o site da Kabum utilizando Robot Framework e Selenium WebDriver.

## 📁 Estrutura do Projeto

```
Teste Prático/
├── .venv/                          # Ambiente virtual Python
├── Desafio_1/                      # Primeiro cenário de teste
│   ├── resources/
│   │   ├── keywords.resource        # Keywords customizadas
│   │   └── variables.resource       # Variáveis do projeto
│   ├── tests/
│   │   └── desafio_kabun.robot     # Casos de teste principal
│   ├── log.html                    # Log detalhado da execução
│   ├── output.xml                  # Resultado em XML
│   └── report.html                 # Relatório visual
├── Desafio_2/                      # Segundo cenário de teste
├── results/                        # Resultados de execução
├── requirements.txt                # Dependências do projeto
└── README.md                      # Este arquivo
```

## 🛠️ Pré-requisitos

- **Python 3.8+** (testado com Python 3.13.5)
- **Google Chrome** (ou outro navegador compatível com Selenium)
- **Git** (opcional, para controle de versão)

## ⚙️ Configuração do Ambiente

### 1. Clonagem do Projeto
```bash
git clone <https://github.com/ViitorRios/Automacao_Robot_Selenium.git>
cd "Teste Prático"
```

### 2. Criação do Ambiente Virtual (.venv)
```bash
# Windows
python -m venv .venv

# Ativação do ambiente virtual
.venv\Scripts\activate

# Verificar se está ativo (deve aparecer (.venv) no prompt)
```

### 3. Instalação das Dependências
```bash
# Com o ambiente virtual ativo, instalar as dependências
pip install -r requirements.txt

# Ou instalar manualmente as principais
pip install robotframework==7.4
pip install robotframework-seleniumlibrary==6.8.0
pip install selenium==4.39.0
```

## 🚀 Execução dos Testes

### Teste Principal (Desafio 1)
```bash
# Navegar para o diretório do teste
cd Desafio_1

# Executar o teste
robot tests/desafio_kabun.robot

# Ou usando o executável do ambiente virtual
"C:/Teste Prático/.venv/Scripts/robot.exe" tests/desafio_kabun.robot
```

### Parâmetros de Execução Opcionais
```bash
# Executar com nível de log específico
robot --loglevel DEBUG tests/desafio_kabun.robot

# Executar em modo headless (sem interface gráfica)
robot --variable BROWSER:headlesschrome tests/desafio_kabun.robot

# Especificar diretório de saída
robot --outputdir ../results tests/desafio_kabun.robot
```

## 📊 Relatórios e Logs

Após a execução, os seguintes arquivos são gerados:

- **`log.html`** - Log detalhado da execução com screenshots
- **`report.html`** - Relatório visual com estatísticas  
- **`output.xml`** - Dados estruturados em XML

## 🎯 Cenários de Teste

### Desafio 1 - Compra de Notebook
**Objetivo:** Automatizar o fluxo completo de compra de um notebook

**Passos:**
1. ✅ Acessar o site da Kabum
2. ✅ Realizar busca por "notebook"
3. ✅ Selecionar primeiro produto da lista
4. ✅ Informar CEP e validar opções de frete
5. ✅ Clicar em comprar produto
6. ✅ Adicionar produto ao carrinho
7. ✅ Selecionar garantia adicional (se disponível)
8. ✅ Validar produto no carrinho

### Validações Implementadas
- ✅ Verificação de existência de produtos no carrinho
- ✅ Validação de quantidade de itens
- ✅ Confirmação de garantia estendida (quando disponível)
- ✅ Logs detalhados com emojis informativos

### Desafio 2 - Compra de Livro na Amazon
**Objetivo:** Automatizar o fluxo completo de compra de um livro com pagamento por boleto

**Execução:**
```bash
# Navegar para o diretório do Desafio 2
cd Desafio_2

# Executar o teste
robot tests/desafio_amazon.robot

# Com logs detalhados
robot --loglevel DEBUG tests/desafio_amazon.robot
```

**Passos:**
1. ✅ Acessar o site da Amazon Brasil
2. ✅ Realizar busca por "livro"
3. ✅ Selecionar primeiro produto da lista (com fallbacks robustos)
4. ✅ Clicar em "Comprar Agora"
5. ✅ Realizar login (email e senha separados)
6. ✅ Selecionar forma de pagamento (Boleto)
7. ✅ Confirmar método de pagamento
8. ✅ Preencher dados pessoais (CPF gerado dinamicamente)
9. ✅ Finalizar pagamento com boleto
10. ✅ Validar mensagem de confirmação do pedido

### Recursos Avançados do Desafio 2
- 🎲 **Faker Integration:** CPF gerado dinamicamente a cada execução
- 🛡️ **Seletores Robustos:** Múltiplos fallbacks para cada elemento
- 📜 **Scroll Inteligente:** Posicionamento automático dos elementos
- ✅ **Campos Opcionais:** CPF preenchido apenas se disponível
- 🔐 **Login Segmentado:** Email e senha em etapas separadas
- 💳 **Pagamento Específico:** Foco em boleto bancário
- 📋 **Validação Final:** Mensagem específica de confirmação

### Biblioteca Faker Customizada
**Localização:** `Desafio_2/resources/faker_library.py`

**Funções Disponíveis:**
```robotframework
${cpf}=        Gerar Cpf                    # CPF apenas números
${cpf_fmt}=    Gerar Cpf Formatado          # CPF com pontuação
${nome}=       Gerar Nome                   # Nome brasileiro
${email}=      Gerar Email                  # Email fictício
${telefone}=   Gerar Telefone              # Telefone brasileiro
${endereco}=   Gerar Endereco              # Endereço completo
```

**Configuração Faker:**
- ✅ **Localização:** pt_BR (dados brasileiros)
- ✅ **CPF Válido:** Algoritmo de validação correto
- ✅ **Extensível:** Fácil adição de novos tipos de dados
- ✅ **Integração:** Importado automaticamente no Robot Framework

## 🔧 Configurações

### Variáveis do Desafio 1 (Kabum)
```robotframework
${BASE_URL}      https://www.kabum.com.br
${BROWSER}       Chrome
${TIMEOUT}       10s
${SEARCH_TERM}   notebook
${CEP}           01310-100
```

### Variáveis do Desafio 2 (Amazon)
```robotframework
${BASE_URL}      https://www.amazon.com.br
${BROWSER}       Chrome
${TIMEOUT}       15s
${SEARCH_TERM}   livro
${LOGIN}         teste.amazon.a4pm@gmail.com
${PASSWORD}      senha_teste123
# CPF gerado dinamicamente via Faker
```

### Keywords Customizadas por Projeto

#### Desafio 1 (Kabum):
- **Navegação:** Acesso ao site e tratamento de popups
- **Busca:** Pesquisa por produtos específicos
- **Seleção:** Escolha inteligente de produtos
- **Carrinho:** Adição e validação de itens
- **Asserts:** Verificações robustas com fallbacks

#### Desafio 2 (Amazon):
- **Navegação:** Acesso com scroll inteligente
- **Busca:** Pesquisa com múltiplos fallbacks
- **Seleção:** Seletores robustos (título, imagem, genérico)
- **Login:** Fluxo em duas etapas (email → senha)
- **Pagamento:** Seleção e confirmação de boleto
- **Dados Pessoais:** CPF opcional via Faker
- **Validação:** Mensagem específica de confirmação

### Keywords Customizadas
- **Navegação:** Acesso ao site e tratamento de popups
- **Busca:** Pesquisa por produtos específicos
- **Seleção:** Escolha inteligente de produtos
- **Carrinho:** Adição e validação de itens
- **Asserts:** Verificações robustas com fallbacks

## 🐛 Solução de Problemas

### Erro de ChromeDriver
```bash
# Atualizar Selenium para versão mais recente
pip install --upgrade selenium
```

### Timeout em Elementos
- Verificar se o site está acessível
- Aumentar timeout nas variáveis
- Executar em modo debug para análise detalhada

### Ambiente Virtual não Ativa
```bash
# Windows
.venv\Scripts\activate

# Verificar se ativou corretamente
where python
# Deve retornar: C:\Teste Prático\.venv\Scripts\python.exe
```

## 📝 Desenvolvimento

### Estrutura de Keywords
- **Modularização:** Keywords reutilizáveis e independentes
- **Robustez:** Múltiplos seletores com fallbacks
- **Logging:** Mensagens informativas em cada etapa
- **Conditional Logic:** Tratamento de elementos opcionais

### Boas Práticas Implementadas
- ✅ Separação de responsabilidades (keywords/variables/tests)
- ✅ Tratamento de popups dinâmicos
- ✅ Seletores robustos com alternativas
- ✅ Logs informativos com emojis
- ✅ Validações condicionais
- ✅ Screenshots automáticos (opcional)

## 🤝 Contribuição

1. Fork o projeto
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Commit suas mudanças (`git commit -am 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto é desenvolvido para fins educacionais e de teste.

---

**Desenvolvido com ❤️ usando Robot Framework + Selenium**