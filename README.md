# 🚀 API Java - WildFly

Uma API REST simples e eficiente para validação de credenciais usando Java EE e WildFly. Ideal para aprender desenvolvimento de APIs Java, configuração de servidores de aplicação e debug em IDEs modernas.

## ✨ Características

🎯 **API REST simples** - Endpoints para validação de credenciais  
🔧 **WildFly integrado** - Servidor de aplicação robusto e confiável  
🐛 **Debug configurado** - Pronto para debug em VS Code, IntelliJ e Eclipse  
⚡ **Deploy automático** - Scripts batch para build e deploy rápido  
📊 **CORS habilitado** - Pronto para desenvolvimento frontend  
🛠️ **Maven configurado** - Gerenciamento de dependências simplificado  

## 🚀 Instalação

### Pré-requisitos
- Java 11 ou superior
- Maven 3.6+ (ou use o Maven Wrapper incluído)
- WildFly 37.0.1.Final instalado em `C:\wildfly-37.0.1.Final`

### Clone o repositório
```bash
git clone https://github.com/UnkoynX777/API-Java.git
cd API-Java
```

## 📖 Como usar

### Uso básico

1. **Inicie o WildFly em modo debug:**
   ```bash
   starts\start-wildfly.bat
   ```

2. **Faça build e deploy:**
   ```bash
   starts\deploy.bat
   ```

3. **Teste a API:**
   ```bash
   # Teste de status
   curl http://localhost:8080/api-java/api/credential/status
   
   # Validação de credencial
   curl -X POST http://localhost:8080/api-java/api/credential/validate \
        -H "Content-Type: application/json" \
        -d "{\"x-api-key\": \"posthaus-credential\"}"
   ```

### Uso programático

A API oferece dois endpoints principais:

```http
GET /api/credential/status
POST /api/credential/validate
```

**Exemplo de requisição:**
```json
POST /api/credential/validate
Content-Type: application/json

{
    "x-api-key": "posthaus-credential"
}
```

**Resposta de sucesso:**
```json
{
    "message": "Acesso Permitido",
    "success": true
}
```

## 📁 Estrutura do Projeto

```
API-Java/
├── src/                           # Código fonte principal
│   └── main/
│       ├── java/                  # Classes Java
│       │   └── com/posthaus/api/
│       │       ├── config/        # Configurações JAX-RS
│       │       ├── filter/        # Filtros (CORS)
│       │       ├── model/         # Modelos de dados (Request/Response)
│       │       └── resource/      # Endpoints REST
│       └── webapp/                # Recursos web
│           ├── META-INF/
│           └── WEB-INF/
├── starts/                        # Scripts de automação
│   ├── build.bat                  # Build do projeto
│   ├── deploy.bat                 # Deploy no WildFly
│   ├── build-deploy.bat           # Build + Deploy
│   └── start-wildfly.bat          # Inicia WildFly em debug
├── pom.xml                        # Configuração Maven
├── .gitignore                     # Arquivos ignorados pelo git
└── README.md                      # Este arquivo
```

## ⚙️ Configurações

### Debug em IDEs

#### 🔵 **VS Code**
1. Instale a extensão "Extension Pack for Java"
2. Adicione ao `.vscode/launch.json`:
```json
{
    "type": "java",
    "name": "Debug WildFly API",
    "request": "attach",
    "hostName": "localhost",
    "port": 8787
}
```

#### 🟠 **IntelliJ IDEA**
1. Run → Edit Configurations
2. Add New Configuration → Remote JVM Debug
3. Host: `localhost`, Port: `8787`
4. Use module classpath: `api-java`

#### 🟣 **Eclipse**
1. Run → Debug Configurations
2. Remote Java Application → New
3. Project: `api-java`
4. Host: `localhost`, Port: `8787`

### Personalização

O arquivo `pom.xml` permite configurar:
- Versão do Java (atualmente 11)
- Dependências do Jakarta EE
- Configurações de build
- Plugins Maven

## 📊 Exemplo de Uso Completo

### Cenário: Validação de API Key

**Arquivo de entrada (requisição):**
```json
{
    "x-api-key": "posthaus-credential"
}
```

**Saída do programa:**
```json
{
    "message": "Acesso Permitido",
    "success": true
}
```

### Teste com diferentes credenciais:

```bash
# ✅ Credencial válida
curl -X POST http://localhost:8080/api-java/api/credential/validate \
     -H "Content-Type: application/json" \
     -d "{\"x-api-key\": \"posthaus-credential\"}"

# ❌ Credencial inválida  
curl -X POST http://localhost:8080/api-java/api/credential/validate \
     -H "Content-Type: application/json" \
     -d "{\"x-api-key\": \"credencial-errada\"}"
```

## 🛠️ Tecnologias

- **Java 11** - Linguagem de programação
- **Jakarta EE 10** - Especificação para desenvolvimento enterprise
- **JAX-RS** - API para serviços REST
- **CDI** - Contexts and Dependency Injection
- **WildFly 37** - Servidor de aplicação
- **Maven** - Gerenciamento de dependências e build

## 📋 Requisitos

- Java 11.0.0 ou superior
- Maven 3.6.0 ou superior (ou use o Maven Wrapper)
- WildFly 37.0.1.Final
- Sistema operacional: Windows (scripts .bat), macOS ou Linux

## 🔧 Comandos Úteis

```bash
# Build apenas
starts\build.bat

# Deploy manual
copy target\api-java.war C:\wildfly-37.0.1.Final\standalone\deployments\

# Verificar se WildFly está rodando
netstat -an | find "8080"

# Ver logs do WildFly
tail -f C:\wildfly-37.0.1.Final\standalone\log\server.log

# Parar processos na porta 8080
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

## 🤝 Contribuição

Contribuições são bem-vindas! Sinta-se à vontade para:

1. Fazer fork do projeto
2. Criar uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abrir um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo `LICENSE` para mais detalhes.

## 👨‍💻 Autor

**UnkoynX7**
- GitHub: [@UnkoynX777](https://github.com/UnkoynX777)

## 🆘 Troubleshooting

### "mvn não é reconhecido"
Use o Maven Wrapper incluído:
```bash
.\mvnw.cmd clean package
```

### "Porta 8080 já em uso"
```bash
netstat -ano | findstr :8080
taskkill /PID <PID_NUMBER> /F
```

### "WildFly não encontrado"
Edite os scripts `.bat` e ajuste o caminho do WildFly.

### Deploy falhou
1. Verifique se o WildFly está rodando
2. Confirme se o build foi bem-sucedido
3. Consulte os logs no console do WildFly

---

⭐ **Se este projeto foi útil para você, considere dar uma estrela no repositório!**

📚 **Ideal para:** Estudantes de Java, desenvolvedores aprendendo Jakarta EE, projetos de demonstração de APIs REST com WildFly.