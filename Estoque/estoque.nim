import os, json


proc main() =

    let base = getCurrentDir()
    #Mantém o código em loop
    while true:

        
        #Menu principal
        echo "\n\nBem vindo(a) ao sistema de estoque! Siga o menu a seguir:\n\n"
        echo "1. Listar classificações\n2. Selecionar Classificação\n3. Criar Nova Classificação\n4. Renomear Classificação Selecionada\n5. Excluir Classificação Selecionada\n6. Sair do Sistema"

        var escolha = readLine(stdin)
        let pasta = dirExists(base & "/classificações")
        if pasta == false:
            createDir(base & "/classificações")
        #Escolhas do usuário
        if escolha == "1":
            var total = 0
            for arquivo in walkDir(base & "/classificações"):
                echo arquivo.path & "\n"
                total += 1
            if total == 0:
                echo "Nenhuma classificação encontrada!"


        elif escolha == "2":
            echo "\n\nQual Classificação?\n"
            var class = readLine(stdin)
            setCurrentDir(base & "/classificações/" & class)
            echo "\nEntrando..."
           
            while true:
                echo "\n\nMenu da Classificação:\n\n"
                echo "1. Listar Produtos\n2. Cadastrar produto\n3. Excluir produto\n4. Filtrar produto\n5. Voltar\n\n"
                var number = readLine(stdin)
                if number == "1": 
                    var dir = getCurrentDir()
                    var total = 0
                    for arquivo in walkDir(dir):
                        echo arquivo.path & "\n"
                        total += 1
                    if total == 0:
                        echo "Nenhuma classificação encontrada!"
               
                elif number == "2":
                    var produto = %*{"codigo": "",
                    "nome": "",
                    "quantidade": "",
                    "imagem": ""
                    }
                    echo "Preencha os campos abaixo"
                    echo "\nCódigo: "
                    var cod = readLine(stdin)
                    produto["codigo"] = %cod
                    echo "\nNome: "
                    var name = readLine(stdin)
                    produto["nome"] = %name
                    echo "\nQuantidade: "
                    var quant = readLine(stdin)
                    produto["quantidade"] = %quant
                    
                    var dir = getCurrentDir()
                    writeFile(dir & "/" & cod & ".json", $produto)
                    echo "\n\nSalvo com sucesso!\n"

                elif number == "3":
                    echo "\nQual produto deseja excluir? (cod)\nDigite aqui: "
                    var arq = readLine(stdin)
                    var dir = getCurrentDir()
                    removeFile(dir & "/" & arq & ".json" )
                    echo "\nArquivo excluído!\n"
                
                elif number == "4":
                    echo "\nQual produto deseja filtrar?\nInsira o código:  "
                    var cod = readLine(stdin)
                    let caminho = getCurrentDir() & "/" & cod & ".json"
                    echo "\nCódigo do produto: "

                    if fileExists(caminho):
                        let conteudo = readFile(caminho)
                        var produto = parseJson(conteudo)
                        echo produto["nome"].getStr()
                        echo produto["quantidade"].getStr()
                    else:
                        echo "\nProduto não encontrado.\n"

                elif number == "5":
                    break
                else:
                    echo "\nCaractere inválido!\n"

        elif escolha == "3":
            echo "\n\n Escolha o Nome da Classificação: "
            var name = readLine(stdin)
            echo "\nCriando classificação...\n"
            createDir(base & "/classificações/" & name)
            echo "\nClassificação criada!\n"
        elif escolha == "4":
            for arquivo in walkDir(base & "/classificações"):
                echo arquivo.path & "\n"
            echo "\nDigite o nome da pasta que quer renomear: "
            var name = readLine(stdin)
            echo "\nDigite o novo nome da pasta: "
            var newName = readLine(stdin)
            moveDir(base & "/classificações/" & name, base & "/classificações/" & newName)
            echo "Novo nome atribuído!"
        elif escolha == "5":
            echo "\nDigite a classificação que deseja excluir:\n"
            for arquivo in walkDir(base & "/classificações"):
                echo arquivo.path & "\n"
            var class = readLine(stdin)
            removeDir(base & "/classificações/" & class)
        elif escolha == "6":
            echo "\n\nFinalizando...\n\n"
            break
        else:
            echo "\n\nCaractere invádido, tente novamente (apenas o número das opções)!\n\n"

main()
