# Bellacosa Mainframe \| PARMLIB & Blogger

**35 scripts independentes para Windows PowerShell 5.1** · Laboratório do Padawan COBOL

Como descobrir se um blog redireciona o visitante, conferir seu sitemap e consumir parâmetros públicos sem colocá-los no código do programa? Este laboratório usa o Blogspot como exemplo. PARMLIB é uma analogia com a biblioteca de parâmetros do z/OS, não um serviço oficial IBM ou Google.

## Primeiro teste: sem internet

Extraia o ZIP. Abra a pasta que contém este README no Explorador, digite `powershell` na barra de endereço e pressione Enter. Use uma conta comum. Execute uma linha por vez:

``` powershell
.\scripts\01-Ambiente.ps1
.\scripts\28-Consumer-V1.ps1 -Arquivo .\exemplos\bellacosa.json
$LASTEXITCODE
```

Com a amostra, espere 18 tecnologias, 9 séries e código 0. O JSON é uma reconstrução didática parcial, não um backup do site. Altere uma cópia dele e repita o teste para ver o efeito sem editar o consumidor.

Se houver bloqueio, examine `Get-ExecutionPolicy -List`. Revise o código antes de executar. Se a política permitir e você confiar na origem, use `Unblock-File -LiteralPath .\scripts\28-Consumer-V1.ps1` apenas no arquivo revisado. Não desative políticas corporativas. Se houver exigência de assinatura, consulte o administrador.

## Leitura remota e contingência

``` powershell
$j = .\scripts\13-RestMethod.ps1
$j.identity.name
.\scripts\29-Consumer-V2.ps1
$LASTEXITCODE
.\scripts\29-Consumer-V2.ps1 -Offline
$LASTEXITCODE
```

O V2 precisa de uma primeira leitura online válida para criar o cache. RC 0: operação normal. RC 4: cache usado ou falha ao gravá-lo. RC 12: sem configuração válida. O cache não expira automaticamente: confira a data. Para iniciar outro processo, use `powershell.exe -NoProfile -File .\scripts\29-Consumer-V2.ps1`. Não use dot-sourcing. Os demais utilitários, exceto V1 e V2, usam a saída normal e erros do PowerShell, sem convenção própria de RC.

## Como escolher um script

- **01–04**: ambiente, DNS, TCP e TLS no Windows. **05–10**: redirecionamentos e rastreamento.
- **11–13**: HTTP e JSON. **14–27**: consultas independentes. **28–29**: consumidores completos.
- **30–35**: geração, bytes, backups, integridade, diagnóstico e terminal.

Cada arquivo inclui o próprio código de que precisa. Não há módulos externos nem ordem obrigatória. Quando houver `-Arquivo`, informe o caminho local em vez de consultar a internet. Sem esse parâmetro, as consultas ao manifesto usam <https://eljefemidnightlunch.blogspot.com/.well-known/bellacosa.json>. `-Blog` recebe a raiz HTTPS, `-Url` recebe o endereço completo. Confira os parâmetros com `Get-Help .\scripts\05-Redirect.ps1 -Full`.

## Interpretação e segurança

HTTP 200 não prova que o conteúdo está correto. 301 e 302 indicam redirecionamento permanente e temporário; confira Location. Um User-Agent não identifica o visitante real. O sitemap não comprova indexação; 4.791 é uma referência histórica, não uma consulta dinâmica. A validação do manifesto é parcial, não JSON Schema. CORS não é testado por um cliente PowerShell. Hashes iguais identificam bytes iguais, não autenticidade.

As consultas não publicam nem modificam o Blogger. Use apenas URLs confiáveis e públicas: não coloque tokens em parâmetros. Os scripts 10, 29, 30 e 32 gravam arquivos no perfil; 34 usa um temporário. Não versione caches, credenciais ou relatórios privados. O endpoint pode mudar ou desaparecer. Os exemplos foram reorganizados para estudo; valide no seu Windows antes de automatizar.

## Catálogo de scripts

### [01-Ambiente.ps1](scripts/01-Ambiente.ps1)

Mostra a versão do PowerShell e os protocolos configurados na sessão. Não altera o Windows.

``` powershell
.\scripts\01-Ambiente.ps1
```

### [02-DNS.ps1](scripts/02-DNS.ps1)

Consulta os registros DNS do domínio pelo resolvedor do Windows.

``` powershell
.\scripts\02-DNS.ps1
```

### [03-Porta443.ps1](scripts/03-Porta443.ps1)

Testa a conexão TCP na porta 443. Não valida o certificado.

``` powershell
.\scripts\03-Porta443.ps1
```

### [04-TLS12.ps1](scripts/04-TLS12.ps1)

Testa uma leitura com TLS 1.2 no Windows PowerShell e restaura a configuração anterior.

``` powershell
.\scripts\04-TLS12.ps1
```

### [05-Redirect.ps1](scripts/05-Redirect.ps1)

Mostra a primeira resposta HTTP sem seguir o redirecionamento. Destino corresponde a Location.

``` powershell
.\scripts\05-Redirect.ps1 -Url http://eljefemidnightlunch.blogspot.com/
```

### [06-Rotas.ps1](scripts/06-Rotas.ps1)

Verifica 12 rotas do Blogger, com pausa de um segundo. Uma rota opcional pode retornar 404.

``` powershell
.\scripts\06-Rotas.ps1 | Format-Table Status,URL,Destino -Wrap
```

### [07-Agentes-Home.ps1](scripts/07-Agentes-Home.ps1)

Compara seis identificações HTTP na página inicial. Use -Url para outra página. Não executa navegadores reais.

``` powershell
.\scripts\07-Agentes-Home.ps1
```

### [08-Agentes-Artigo.ps1](scripts/08-Agentes-Artigo.ps1)

Compara seis identificações HTTP na postagem. Use -Url para outra página. Não executa navegadores reais.

``` powershell
.\scripts\08-Agentes-Artigo.ps1
```

### [09-Robots.ps1](scripts/09-Robots.ps1)

Exibe as regras de rastreamento do blog. Não mede indexação.

``` powershell
.\scripts\09-Robots.ps1
```

### [10-Sitemap.ps1](scripts/10-Sitemap.ps1)

Lê um sitemap simples ou índice de um nível. Salva URLs únicas em um TXT novo na pasta pessoal. Compara com a contagem opcional; falhas tornam o relatório parcial.

``` powershell
.\scripts\10-Sitemap.ps1 -Postagens 4791
```

### [11-Cabecalhos.ps1](scripts/11-Cabecalhos.ps1)

Exibe o status e os cabeçalhos da resposta final, incluindo cache e CORS quando presentes.

``` powershell
.\scripts\11-Cabecalhos.ps1
```

### [12-Validar-JSON.ps1](scripts/12-Validar-JSON.ps1)

Mostra o texto recebido e tenta convertê-lo em objeto. Não valida JSON Schema.

``` powershell
.\scripts\12-Validar-JSON.ps1
```

### [13-RestMethod.ps1](scripts/13-RestMethod.ps1)

Obtém e devolve o objeto inteiro para uso em um pipeline ou variável.

``` powershell
.\scripts\13-RestMethod.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [14-Identidade.ps1](scripts/14-Identidade.ps1)

Exibe os dados institucionais.

``` powershell
.\scripts\14-Identidade.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [15-Autor.ps1](scripts/15-Autor.ps1)

Consulta o nome do autor.

``` powershell
.\scripts\15-Autor.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [16-Tecnologias.ps1](scripts/16-Tecnologias.ps1)

Lista as tecnologias IBM Z.

``` powershell
.\scripts\16-Tecnologias.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [17-Contagem.ps1](scripts/17-Contagem.ps1)

Conta as tecnologias cadastradas.

``` powershell
.\scripts\17-Contagem.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [18-Series.ps1](scripts/18-Series.ps1)

Ordena as séries editoriais.

``` powershell
.\scripts\18-Series.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [19-Contem-COBOL.ps1](scripts/19-Contem-COBOL.ps1)

Verifica se COBOL aparece na lista de linguagens.

``` powershell
.\scripts\19-Contem-COBOL.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [20-Filtro-J.ps1](scripts/20-Filtro-J.ps1)

Seleciona nomes de linguagens iniciados com J.

``` powershell
.\scripts\20-Filtro-J.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [21-Planejados.ps1](scripts/21-Planejados.ps1)

Lista os recursos planejados, sem presumir que já estejam publicados.

``` powershell
.\scripts\21-Planejados.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [22-Reconstruir.ps1](scripts/22-Reconstruir.ps1)

Serializa o objeto novamente em JSON, com profundidade 30.

``` powershell
.\scripts\22-Reconstruir.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [23-Tipo.ps1](scripts/23-Tipo.ps1)

Mostra o tipo do objeto em memória.

``` powershell
.\scripts\23-Tipo.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [24-Membros.ps1](scripts/24-Membros.ps1)

Inspeciona métodos e propriedades. O alias interativo de Get-Member é gm.

``` powershell
.\scripts\24-Membros.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [25-Propriedades.ps1](scripts/25-Propriedades.ps1)

Filtra as propriedades de dados.

``` powershell
.\scripts\25-Propriedades.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [26-Campos.ps1](scripts/26-Campos.ps1)

Lista os nomes dos campos de primeiro nível.

``` powershell
.\scripts\26-Campos.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [27-Indices.ps1](scripts/27-Indices.ps1)

Compara o primeiro e o último elemento de uma lista.

``` powershell
.\scripts\27-Indices.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [28-Consumer-V1.ps1](scripts/28-Consumer-V1.ps1)

Valida campos essenciais do manifesto 2.x e apresenta o relatório. Retorna 0 ou 12.

``` powershell
.\scripts\28-Consumer-V1.ps1 -Arquivo .\exemplos\bellacosa.json
```

### [29-Consumer-V2.ps1](scripts/29-Consumer-V2.ps1)

Usa cache por URL no perfil do usuário. Execute primeiro online e depois com -Offline. Retorna 0, 4 ou 12.

``` powershell
.\scripts\29-Consumer-V2.ps1
```

### [30-Criar-JSON.ps1](scripts/30-Criar-JSON.ps1)

Cria um manifesto didático mínimo em UTF-8 sem BOM na pasta pessoal. Não publica nada.

``` powershell
.\scripts\30-Criar-JSON.ps1
```

### [31-Hex.ps1](scripts/31-Hex.ps1)

Mostra os primeiros bytes de um arquivo local. EF BB BF indica BOM UTF-8.

``` powershell
.\scripts\31-Hex.ps1
```

### [32-Backup.ps1](scripts/32-Backup.ps1)

Salva uma cópia datada na pasta pessoal e calcula SHA-256 dos bytes gravados.

``` powershell
.\scripts\32-Backup.ps1
```

### [33-Hash.ps1](scripts/33-Hash.ps1)

Calcula o SHA-256 de um arquivo local. Compare versões pelo conteúdo em bytes.

``` powershell
.\scripts\33-Hash.ps1
```

### [34-WellKnown-Investigator.ps1](scripts/34-WellKnown-Investigator.ps1)

Resume DNS, TCP, HTTP, tipo de conteúdo, identificação do manifesto, duração e hash dos bytes baixados. Exclui o arquivo temporário.

``` powershell
.\scripts\34-WellKnown-Investigator.ps1
```

### [35-Terminal-ISPF.ps1](scripts/35-Terminal-ISPF.ps1)

Apresenta um painel verde inspirado no ISPF. Não se conecta ao z/OS.

``` powershell
.\scripts\35-Terminal-ISPF.ps1 -Arquivo .\exemplos\bellacosa.json
```

## Publicação opcional no GitHub

Crie um repositório vazio no GitHub. Na pasta deste README, com Git instalado, substitua SEU-USUARIO antes de executar:

``` powershell
git init
git add .
git status
git commit -m "Laboratorio Bellacosa PARMLIB"
git branch -M main
git remote add origin https://github.com/SEU-USUARIO/bellacosa-parmlib.git
git push -u origin main
```

Revise os arquivos antes do commit e escolha a visibilidade e a licença antes de compartilhar. Nenhuma licença foi presumida.
