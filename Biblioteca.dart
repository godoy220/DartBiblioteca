import 'dart:io';

// Classe que representa o Livro
class Livro {
  String titulo;
  String autor;
  bool estaEmprestado = false;
  String? emprestadoPara;
  String? ultimoADevolver;

  Livro(this.titulo, this.autor);

  @override
  String toString() {
    String status = estaEmprestado 
        ? 'Emprestado para: $emprestadoPara' 
        : 'Disponível (Última devolução por: ${ultimoADevolver ?? "Ninguém ainda"})';
    return 'Título: $titulo | Autor: $autor | Status: $status';
  }
}

class Biblioteca {
  List<Livro> acervo = [];

  void adicionarLivro() {
    print('\n--- Adicionar Livro ---');
    stdout.write('Digite o título do livro: ');
    String? titulo = stdin.readLineSync();
    
    stdout.write('Digite o autor do livro: ');
    String? autor = stdin.readLineSync();

    if (titulo != null && autor != null && titulo.isNotEmpty && autor.isNotEmpty) {
      acervo.add(Livro(titulo, autor));
      print(' Livro "$titulo" adicionado com sucesso!\n');
    } else {
      print(' Erro: Título e autor não podem ser vazios.\n');
    }
  }

  void alugarLivro() {
    print('\n--- Alugar Livro ---');
    stdout.write('Digite o título do livro que deseja alugar: ');
    String? titulo = stdin.readLineSync();

    Livro? livro = _buscarLivro(titulo);

    if (livro != null) {
      if (livro.estaEmprestado) {
        print(' O livro "$titulo" já está emprestado para ${livro.emprestadoPara}.\n');
      } else {
        stdout.write('Digite o nome de quem está alugando: ');
        String? nome = stdin.readLineSync();
        
        if (nome != null && nome.isNotEmpty) {
          livro.estaEmprestado = true;
          livro.emprestadoPara = nome;
          print(' Livro "$titulo" alugado para $nome com sucesso!\n');
        } else {
          print(' Erro: O nome não pode ser vazio.\n');
        }
      }
    } else {
      print(' Livro não encontrado no acervo.\n');
    }
  }

  void devolverLivro() {
    print('\n--- Devolver Livro ---');
    stdout.write('Digite o título do livro que deseja devolver: ');
    String? titulo = stdin.readLineSync();

    Livro? livro = _buscarLivro(titulo);

    if (livro != null) {
      if (!livro.estaEmprestado) {
        print(' O livro "$titulo" já consta como disponível.\n');
      } else {
        stdout.write('Digite o nome de quem está devolvendo: ');
        String? nome = stdin.readLineSync();
        
        if (nome != null && nome.isNotEmpty) {
          print(' Livro "$titulo" devolvido por $nome. (Havia sido alugado para ${livro.emprestadoPara})\n');
          livro.estaEmprestado = false;
          livro.ultimoADevolver = nome; 
          livro.emprestadoPara = null; // Limpa o nome de quem estava com o livro
        } else {
          print(' Erro: O nome não pode ser vazio.\n');
        }
      }
    } else {
      print(' Livro não encontrado no acervo.\n');
    }
  }

  // Método auxiliar para listar todos os livros
  void listarLivros() {
    print('\n--- Acervo da Biblioteca ---');
    if (acervo.isEmpty) {
      print('A biblioteca está vazia no momento.');
    } else {
      for (var livro in acervo) {
        print(livro);
      }
    }
    print('----------------------------\n');
  }

  Livro? _buscarLivro(String? titulo) {
    if (titulo == null || titulo.isEmpty) return null;
    try {
      return acervo.firstWhere((l) => l.titulo.toLowerCase() == titulo.toLowerCase());
    } catch (e) {
      return null; // Retorna nulo se o livro não for encontrado
    }
  }
}

void main() {
  Biblioteca biblioteca = Biblioteca();
  bool rodando = true;

  while (rodando) {
    print('=== MENU DA BIBLIOTECA ===');
    print('1. Adicionar Livro');
    print('2. Alugar Livro');
    print('3. Devolver Livro');
    print('4. Listar Livros do Acervo');
    print('5. Sair');
    stdout.write('Escolha uma opção: ');
    
    String? opcao = stdin.readLineSync();

    switch (opcao) {
      case '1':
        biblioteca.adicionarLivro();
        break;
      case '2':
        biblioteca.alugarLivro();
        break;
      case '3':
        biblioteca.devolverLivro();
        break;
      case '4':
        biblioteca.listarLivros();
        break;
      case '5':
        rodando = false;
        print('Encerrando o sistema da biblioteca...\n');
        break;
      default:
        print(' Opção inválida! Digite um número de 1 a 5.\n');
    }
  }
}