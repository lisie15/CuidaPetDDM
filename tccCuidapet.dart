import 'dart:io';

void main() {
  int menu = 1;

  int totalVendas = 0;
  double valorTotalVendas = 0;

  while (menu != 0) {
    print("\n1 - Atender o cliente");
    print("0 - Sair do sistema");
    menu = int.parse(stdin.readLineSync()!);

    switch (menu) {
      case 1:
        print(
          "Sejam bem-vindos a loja Cuidapet! Em breve teremos um sistema de autoatendimento.",
        );

        String endereco = "Rua Floriano Peixoto";
        int numloja = 432;

        print("\nO endereço da nossa loja é $endereco número $numloja");

        print("\nBem vindo ao autoatendimento do Cuidapet");
        print("\nQual é o seu nome? ");

        String nome = stdin.readLineSync()!;

        if (nome == "cuidapetrestrito") {
          print("\nÁrea restrita dos funcionários");

          print("Nome do cliente: ");
          String cliente = stdin.readLineSync()!;

          print("Valor gasto na loja: ");
          double valor = double.parse(stdin.readLineSync()!);

          print("Forma de pagamento (D(Dinheiro)/C(Cartão)): ");
          String pag = stdin.readLineSync()!;

          valor = aplicarDesconto(valor, pag);

          print("Valor final: R\$ $valor");

          totalVendas++;
          valorTotalVendas += valor;

          break;
        }

        print("\nPrezado(a), $nome. Seja muito bem-vindo(a) á nossa loja.");

        int opcao = -1;

        List<String> carrinho = [];
        List<double> precos = [];

        while (opcao != 0) {
          print("\n1 – Ver promoções");
          print("2 – Solicitar serviço");
          print("3 – Listar carrinho de compra");
          print("4 – Finalizar carrinho de compra");
          print("0 – Sair");
          print("Digite sua opção desejada:");

          opcao = int.parse(stdin.readLineSync()!);

          switch (opcao) {
            case 1:
              print("\nCódigo 101 - Ração Royal Canin R\$ 290,00");
              print("Código 102 - Ração Gato R\$ 492,00");
              print("Código 103 - Bifinho R\$ 23,92");
              print("Código 104 - Fraldas R\$ 38,61");
              print("8 – Adicionar ao carrinho");
              print("0 – Voltar");

              int op = int.parse(stdin.readLineSync()!);

              if (op == 8) {
                if (carrinho.length >= 3) {
                  print("Carrinho cheio!");
                  break;
                }

                print("Digite o código do produto:");
                int cod = int.parse(stdin.readLineSync()!);

                adicionarProduto(cod, carrinho, precos);
              }

              break;

            case 2:
              print("\nCódigo 201 - Banho e tosa - R\$ 55,99");
              print("Código 202 - Tosa higienica - R\$ 12,99");
              print("Código 203 - Hidratação - R\$ 20,99");
              print("8 – Adicionar ao carrinho");
              print("0 – Voltar");

              int op2 = int.parse(stdin.readLineSync()!);

              if (op2 == 8) {
                if (carrinho.length >= 3) {
                  print("Carrinho cheio!");
                  break;
                }

                print("Digite o código do serviço:");
                int cod2 = int.parse(stdin.readLineSync()!);

                adicionarServico(cod2, carrinho, precos);
              }

              break;

            case 3:
              listarCarrinho(carrinho, precos);
              break;

            case 4:
              if (carrinho.isEmpty) {
                print("Carrinho vazio!");
                break;
              }

              double total = calcularTotal(precos);

              print("Forma de pagamento (dinheiro/cartão): ");
              String pagamento = stdin.readLineSync()!;

              total = aplicarDesconto(total, pagamento);

              print("Total a pagar: R\$ $total");

              totalVendas++;
              valorTotalVendas += total;

              carrinho.clear();
              precos.clear();

              print("Carrinho esvaziado com sucesso!");

              break;

            case 0:
              print("Saindo do atendimento...");
              break;

            default:
              print("Opção inválida!");
          }
        }

        print("Voltando ao menu principal...");

        break;

      case 0:
        print("Saindo do sistema...");
        print("Quantidade de vendas: $totalVendas");
        print("Valor total das vendas: R\$ $valorTotalVendas");

        break;

      default:
        print("Opção inválida!");
    }
  }
}

void adicionarProduto(int cod, List<String> carrinho, List<double> precos) {
  if (cod == 101) {
    carrinho.add("Ração Royal Canin");
    precos.add(290);
  } else if (cod == 102) {
    carrinho.add("Ração Gato");
    precos.add(492);
  } else if (cod == 103) {
    carrinho.add("Bifinho");
    precos.add(23.92);
  } else if (cod == 104) {
    carrinho.add("Fraldas");
    precos.add(38.61);
  } else {
    print("Código inválido!");
  }
}

void adicionarServico(int cod, List<String> carrinho, List<double> precos) {
  if (cod == 201) {
    carrinho.add("Banho e tosa");
    precos.add(55.99);
  } else if (cod == 202) {
    carrinho.add("Tosa higienica");
    precos.add(12.99);
  } else if (cod == 203) {
    carrinho.add("Hidratação");
    precos.add(20.99);
  } else {
    print("Código inválido!");
  }
}

void listarCarrinho(List<String> carrinho, List<double> precos) {
  print("\nCarrinho de compras:");

  if (carrinho.isEmpty) {
    print("Carrinho vazio!");
  } else {
    for (int i = 0; i < carrinho.length; i++) {
      print("${carrinho[i]} - R\$ ${precos[i]}");
    }
  }
}

double calcularTotal(List<double> precos) {
  double total = 0;

  for (int i = 0; i < precos.length; i++) {
    total += precos[i];
  }

  return total;
}

double aplicarDesconto(double valor, String pagamento) {
  if (pagamento == "D" || pagamento == "dinheiro") {
    valor = valor * 0.9;
  }

  return valor;
}
