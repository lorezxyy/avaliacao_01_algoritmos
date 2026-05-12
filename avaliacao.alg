algoritmo "cadastros_funcionarios"

var
  funcionarios: vetor [1..10,1..4] de caractere
  opcao, i, total: inteiro
  busca: caractere
  achou: logico

inicio

  total <- 0

  repita

    escreval(" ")
    escreval ("menu")
    escreval ("1 - cadastrar funcionario")
    escreval ("2 - pesquisar funcionario")
    escreval ("3 - exibir funcionarios")
    escreval ("4 - sair")
    escreva ("escolha: ")
    leia (opcao)

    escolha opcao

      caso 1

        se total < 10 entao

          total <- total + 1

          escreva("nome: ")
          leia(funcionarios[total,1])

          escreva("cargo: ")
          leia(funcionarios[total,2])

          escreva("salario: ")
          leia(funcionarios[total,3])

          escreva("data de admissao: ")
          leia(funcionarios[total,4])

          escreval ("funcionario cadastrado")

        senao

          escreval ("quantidade maxima de funcionarios atingidos")

        fimse

      caso 2

        escreva ("escreva o nome do funcionario: ")
        leia(busca)

        achou <- falso

        para i de 1 ate total faca

          se funcionarios [i,1] = busca entao

            escreval ("funcionario encontrado")
            escreval ("nome:", funcionarios[i,1])
            escreval ("cargo:", funcionarios[i,2])

            achou <- verdadeiro

          fimse

        fimpara

        se achou = falso entao

          escreval ("nenhum resultado para a pesquisa.")

        fimse

      caso 3

        se total = 0 entao

          escreval("nenhum funcionario cadastrado.")

        senao

          escreval(" ")
          escreval(" funcionarios ")

          para i de 1 ate total faca

            escreval("nome: ", funcionarios[i,1])
            escreval("cargo: ", funcionarios[i,2])
            escreval("salario: ", funcionarios[i,3])
            escreval("data de admissao:", funcionarios[i,4])
            escreval("------------------")

          fimpara

        fimse

      caso 4

        escreval("encerrando programa...")

      outrocaso

        escreval("opcao invalida!")

    fimescolha

  ate opcao = 4


fimalgoritmo
