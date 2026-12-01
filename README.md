# 🎧 Spotify Sync — Sincronizar Playlists

Uma página única (`index.html`) que roda **no seu próprio computador** e conversa direto com a API oficial do Spotify para **comparar duas playlists e unificar as músicas** em uma só, sem duplicar faixas e sem nada ser alterado antes de você confirmar.

Não existe servidor de terceiros no meio: o login é feito pela página oficial do Spotify, e nenhuma senha passa pela página.

---

## ✨ Funcionalidades

### Comparar e sincronizar playlists
- Escolha uma **playlist destino** (só aparecem as que você pode editar: suas ou colaborativas) e uma **playlist de comparação**.
- Ao clicar em **Comparar**, o resultado é dividido em três abas:

| Aba | O que mostra | O que acontece |
|---|---|---|
| **Vão entrar** | Músicas que estão na comparação e faltam na destino | São adicionadas à destino |
| **Só na destino** | Músicas que só existem na destino | Começam como **Manter**; marque **Remover** se quiser tirar (há botões *Manter todas* / *Remover todas*) |
| **Já em ambas** | Músicas presentes nas duas | Nenhuma ação |

- **Aplicar mudanças** mostra um resumo e só altera a playlist depois que você confirma.
- Opção **"considerar igual a mesma música em outro lançamento"**: trata como iguais faixas com mesmo nome e artista (ex.: versão remasterizada ou de coletânea), evitando duplicatas.
- Depois de aplicar, a página oferece **excluir a playlist de comparação**, se você não precisar mais dela. Para evitar acidentes, é preciso digitar o nome da playlist para confirmar.
- Arquivos locais do Spotify são ignorados.

### 🔎 Músicas que faltam
Uma aba para anotar músicas que você não encontrou (nome + artista). A página procura no Spotify de vários jeitos:

- nome e artista exatos;
- nome sem `(feat. …)`, colchetes e sufixos como ` - Remastered`;
- versões **ao vivo** e **remaster**;
- só pelo título (destacado em amarelo quando o artista encontrado é outro).

Cada resultado tem um botão **Adicionar**, que coloca a faixa na playlist escolhida e tira a música da lista. Se nada for achado, aparecem links de busca em lojas oficiais (iTunes / Apple Music, Amazon Música, Bandcamp).

A lista fica salva no navegador. Como músicas novas entram no catálogo com o tempo, use **↻ Atualizar busca** de vez em quando para procurar todas de novo, ou **↻ Procurar** em uma só.

### ▶️ Do YouTube
Uma aba para trazer músicas que você achou no YouTube para o Spotify:

- Cole um ou vários links de vídeo (`youtube.com/watch`, `youtu.be`, `shorts`, `music.youtube.com`).
- A página lê só o título e o canal do vídeo pela API pública de oEmbed do YouTube, tira coisas como `(Official Video)`, `[HD]` e `| ...`, e separa **Artista - Música**.
- Você pode corrigir o nome e o artista antes de procurar de novo.
- A busca é a mesma da aba *Músicas que faltam*; cada resultado tem **Adicionar** para colocar na playlist escolhida.
- Se não achar, dá para mandar a música para a aba *Músicas que faltam* com um clique.

Nada é baixado nem convertido do YouTube: a música entra na playlist pelo próprio Spotify.

### 🖥️ Servidor local leve
- `servidor.ps1` é um servidor mínimo em PowerShell (não precisa de Python nem Node).
- Ouve **somente em `http://127.0.0.1:8888/`**, então não fica acessível por outros computadores da rede.
- Serve apenas o `index.html`; qualquer outro caminho responde 404.
- Pode **iniciar junto com o Windows**, em segundo plano e sem janela.

---

## 📁 Arquivos

| Arquivo | Para que serve |
|---|---|
| `index.html` | A aplicação inteira (HTML + CSS + JavaScript) |
| `servidor.ps1` | Servidor local em `127.0.0.1:8888` |
| `iniciar-servidor-oculto.vbs` | Inicia o servidor sem abrir janela (usado na Inicialização do Windows) |
| `parar-servidor.ps1` | Encerra o servidor que está rodando em segundo plano |
| `LEIAME.md` | Guia rápido de uso |

---

## 🚀 Como configurar

### 1. Criar o app no Spotify (uma vez só)

1. Acesse o [Spotify Developer Dashboard](https://developer.spotify.com/dashboard) e clique em **Create app**.
2. Nome e descrição: qualquer um (ex.: "Sincronizar playlists").
3. Em **Redirect URIs**, cadastre exatamente:
   ```
   http://127.0.0.1:8888/
   ```
4. Em **Which API/SDKs**, marque **Web API** e salve.
5. Abra o app e copie o **Client ID**. O *Client Secret* **não** é necessário.

> ℹ️ O Spotify exige que o dono de apps em modo de desenvolvimento tenha conta **Premium**. Outras contas só conseguem usar o app se forem adicionadas em *User Management* no painel.

### 2. Baixar o projeto

```powershell
git clone https://github.com/iBabity/spotify-sync.git C:\Projetos\spotify-sync
```

> O `iniciar-servidor-oculto.vbs` aponta para `C:\Projetos\spotify-sync\servidor.ps1`. Se clonar em outra pasta, ajuste esse caminho dentro do arquivo.

### 3. Rodar

Inicie o servidor:

```powershell
powershell -ExecutionPolicy Bypass -File C:\Projetos\spotify-sync\servidor.ps1
```

Ou dê dois cliques em `iniciar-servidor-oculto.vbs` para rodá-lo em segundo plano.

Depois abra **http://127.0.0.1:8888/** no navegador.

> ⚠️ Use `127.0.0.1`, e não `localhost`. O Spotify só aceita o endereço exatamente como foi cadastrado no Redirect URI.

### 4. Usar

1. Cole o **Client ID** e clique em **Entrar com Spotify**.
2. Autorize o acesso na página do Spotify.
3. Escolha a playlist destino e a de comparação, clique em **Comparar**, revise as abas e clique em **Aplicar mudanças**.

---

## 🔁 Iniciar junto com o Windows (opcional)

1. Pressione `Win + R`, digite `shell:startup` e tecle Enter.
2. Copie o arquivo `iniciar-servidor-oculto.vbs` para a pasta que abrir.

A partir daí o servidor sobe sozinho, sem janela, sempre que você entrar no Windows. Basta abrir http://127.0.0.1:8888/ quando quiser usar.

---

## 🔒 Segurança e privacidade

- **Login oficial (OAuth 2.0 com PKCE):** você entra pela página do próprio Spotify. A página nunca vê sua senha e não usa *Client Secret*.
- **Permissões pedidas:** apenas ler e editar playlists (`playlist-read-private`, `playlist-read-collaborative`, `playlist-modify-public`, `playlist-modify-private`). Nada de e-mail, pagamentos ou histórico.
- **Dados ficam no seu navegador:** o Client ID, o token de acesso e a lista de "Músicas que faltam" ficam no armazenamento local do navegador (`localStorage`). Nada disso é gravado em arquivo nem enviado a terceiros, e por isso nada sensível vai para este repositório.
- **Servidor só local:** ouve apenas em `127.0.0.1`, inacessível pela rede.
- **Nada muda sem confirmação:** toda alteração passa por um resumo; excluir playlist exige digitar o nome dela.
- **Sair:** o link de sair na página apaga o token salvo. Para revogar o acesso de vez, vá em [Spotify → Aplicativos](https://www.spotify.com/account/apps/) e remova o app.

---

## 🛑 Como parar ou remover

**Parar o servidor:**

```powershell
powershell -ExecutionPolicy Bypass -File C:\Projetos\spotify-sync\parar-servidor.ps1
```

Se ele estiver rodando numa janela aberta, basta fechá-la ou pressionar `Ctrl + C`.

**Tirar da inicialização do Windows:** abra `shell:startup` e apague a cópia de `iniciar-servidor-oculto.vbs`.

**Remover tudo:**
1. Pare o servidor e tire-o da inicialização (passos acima).
2. Apague a pasta `C:\Projetos\spotify-sync`.
3. Opcional: remova o app em [Spotify → Aplicativos](https://www.spotify.com/account/apps/) e exclua-o no [Developer Dashboard](https://developer.spotify.com/dashboard).
4. Opcional: limpe os dados do site `127.0.0.1:8888` nas configurações do navegador.

---

## 🧩 Problemas comuns

| Sintoma | Solução |
|---|---|
| "INVALID_CLIENT: Invalid redirect URI" | Confira se o Redirect URI no painel é exatamente `http://127.0.0.1:8888/` (com a barra no final) e se você abriu a página por `127.0.0.1`, não `localhost`. |
| Página não abre | O servidor não está rodando. Inicie com `servidor.ps1` ou o `.vbs`. |
| Erro ao iniciar: porta em uso | Já existe um servidor rodando. Use `parar-servidor.ps1` e inicie de novo. |
| Playlist não aparece como destino | Só aparecem playlists suas ou colaborativas, pois as outras não podem ser editadas. |
| Login recusado em outra conta | Adicione a conta em *User Management* no painel do app (modo de desenvolvimento). |
