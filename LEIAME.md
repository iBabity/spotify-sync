# Sincronizar Playlists — como usar

Uma página só (`index.html`) que roda no seu computador e fala direto com a API do Spotify. Não tem servidor nosso no meio e nenhuma senha passa pela página.

## 1. Criar o app no Spotify (uma vez só)

1. Entre em https://developer.spotify.com/dashboard e clique em **Create app**.
2. Nome e descrição: qualquer um (ex.: "Sincronizar playlists").
3. Em **Redirect URIs** cadastre exatamente: `http://127.0.0.1:8888/`
4. Em **Which API/SDKs**, marque **Web API**. Salve.
5. Abra o app e copie o **Client ID**. (Não precisa do Client Secret.)

Obs.: o Spotify exige que o dono de apps em modo de desenvolvimento tenha conta Premium.

## 2. Rodar a página

No Windows, rode o servidor que já está na pasta:

```
powershell -ExecutionPolicy Bypass -File C:\Projetos\spotify-sync\servidor.ps1
```

(Ou dê dois cliques em `iniciar-servidor-oculto.vbs`; para parar, use `parar-servidor.ps1`.)

Abra **http://127.0.0.1:8888/** no navegador (use `127.0.0.1`, não `localhost`, senão o Spotify recusa).

## 3. Usar

1. Cole o Client ID e clique em **Entrar com Spotify**.
2. Escolha a **playlist destino** (só aparecem as que você pode editar) e a **playlist de comparação**.
3. Clique em **Comparar**. Aparecem três abas:
   - **Vão entrar**: estão na comparação e faltam na destino.
   - **Só na destino**: possíveis exclusões. Cada uma começa como **Manter**; você marca **Remover** se quiser.
   - **Já em ambas**: nada a fazer.
4. **Aplicar mudanças** mostra um resumo e só altera a playlist depois que você confirma.

A opção "considerar igual a mesma música em outro lançamento" trata como iguais faixas com mesmo nome e artista (ex.: versão remasterizada), para não duplicar. Arquivos locais são ignorados.

## 4. Músicas que faltam

Na aba **Músicas que faltam** você anota músicas que não achou (nome + artista) e a página procura no Spotify de vários jeitos:

- nome e artista exatos;
- nome sem "(feat. …)", colchetes e sufixos como " - Remastered";
- versões **ao vivo** e **remaster**;
- só pelo título (marca em amarelo quando o artista é outro).

Cada resultado tem **Adicionar**, que coloca a faixa na playlist escolhida em "Adicionar na playlist" e tira a música da lista. Se nada for achado, aparecem links de busca em lojas oficiais (iTunes / Apple Music, Amazon Música, Bandcamp) para comprar a música.

A lista fica salva no navegador (não some ao fechar a página). Músicas entram no Spotify com o tempo, então use **↻ Atualizar busca** de vez em quando para procurar todas de novo, ou **↻ Procurar** numa só.

## 5. Do YouTube

Na aba **Do YouTube**, cole o link de um vídeo de música (ou vários, um por linha), escolha a playlist e clique em **Procurar no Spotify**. A página lê o título do vídeo, separa música e artista e mostra o que achou no Spotify; clique em **Adicionar** na versão certa. Se o nome vier errado, corrija nos campos e clique em **↻ Procurar**. Se não achar, use **Anotar em Músicas que faltam**. Nada é baixado do YouTube.
