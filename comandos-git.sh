# Comandos Git

git status # Exibe como estão os arquivos gerenciados pelo git
git config --list # Lista a configuração

# Configuração
git config --global core.editor vim
git config --global init.defaultbranch main
# Fim - configuração

git commit -m "texto do commit" # Faz o commit sem precisar abrir editor de texto

# Faz o commit sem precisar abrir editor de texto e sem precisar utilizar o git add
git commit -a -m "texto do commit" 

git log # Exibe todos os commits feitos

git log -p arquivo.txt # Exibe as alterações do arquivo.txt

git checkout XXXXXXXX # O X representa o hash do commit (pode ser visto no git log)
git checkout main #Volta para a branch principal

git reset --soft HEAD~1 # Remove o ultimo commit mantendo as alterações como untracked

# Remove o ultimo commit, voltando o arquivo para o conteúdo anterior (não mantém as alterações)
git reset --hard 

# Cria uma nova branch feature/novo_arquivo
git branch feature/novo_arquivo
git checkout -b feature/novo_arquivo # Cria uma branch nova e aponta para ela

# Aponta para a branch feature/novo_arquivo
git checkout feature/novo_arquivo

# Renomeia a branch
git branch -m feature/novo_arquivo_texto

# Apaga a branch
git branch -d feature/novo_arquivo_texto # Se não tiver feito merge o git não vai deixar precisa forçar
# Força a deleção da branch
git branch -D feature/novo_arquivo_texto

# Faz o merge da branch feature/arquivo_xpto com o main
git merge feature/arquivo_xpto

# Faz todos os passos que foram feitos na branch no destino (onde o HEAD está apontando)
git rebase feature/arquivo_rebase # Não é aconselhavel pois modifica a ordem do histórico de commit

# Cherry Pick serve para aplicar uma correção em uma branch que está em desenvolvimento
# Ex.: Alguém da equipe pegou para resolver mas você precisa aplicar para continuar seu desenvolvimento
# Passo 1: sua branch é criada
git checkout -b feature/arquivo_cherry_pick
# Passo 2: a branch de correção é criada
git checkout -b hotfix
# Passo 3: você já iniciou alguma alteração
git checkout feature/arquivo_cherry_pick
echo "Arquivo novo - cherry pick" >> novo_arquivo.txt
git add .
git commit -m "Adicionando novo arquivo para testar cherry pick"

# Passo 4: A correção foi feita
git checkout hotfix
echo "Arquivo correção" >> correcao.txt
git add .
git commit -m "Adicionando correção"

# Passo 5: Buscar o hash do commit
git log

# Passo 6: Ir para a sua branch que será aplicada a correção
git checkout feature/arquivo_cherry_pick

# Passo 7: Aplicar o cherry-pick através do hash
git cherry-pick e1cbbaa3210c5e6d887970246265b0f578e66f3e


# Criando uma tag no Git
git tag -a v2.0 -m "Versão 2.0"

# Listando as tags
git tag

# Criando tag de um outro commit (utiliza o hash)
git tag -a v1.0 -m "Versão 1.0" e1cbbaa3210c5e6d887970246265b0f578e66f3e

# Removendo uma tag
git tag -d v1.0

# Criando uma branch no repositorio remoto
git checkout -b featureteste
echo "Nova linha repo remoto" >> main.txt
git add .
git commit -m "Teste branch no repositorio remoto"
git push --set-upstream origin featureteste