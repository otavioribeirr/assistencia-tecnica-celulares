# Assistência Técnica de Celulares

## Integrantes
- Otávio Ribeiro
- Isabella Almeida

## Descrição
⭐ Projeto desenvolvido em Flutter e Dart para representar um sistema de assistência técnica de celulares, utilizando classes e conceitos de Programação Orientada a Objetos. ⭐

## Tecnologias utilizadas
- Flutter
- Dart
- Visual Studio Code
- shared_preferences

## Funcionalidades implementadas

- Cadastro de celulares com marca, modelo, IMEI, número de série e estado de conservação.
- Listagem dos celulares cadastrados.
- Edição das informações dos celulares.
- Exclusão de celulares.
- Pesquisa para localizar aparelhos cadastrados.
- Validação dos campos obrigatórios.
- Navegação entre telas utilizando Navigator.
- Visualização dos detalhes de cada celular.
- Armazenamento local dos dados.

## Recursos extras

- **Busca:** permite localizar celulares cadastrados.
- **Edição:** permite modificar as informações de um aparelho.
- **Confirmação de exclusão:** solicita confirmação antes de remover um celular.
- **Validação de campos:** impede o cadastro sem o preenchimento das informações obrigatórias.

## Persistência de dados

Foi utilizada a biblioteca `shared_preferences` para armazenar os celulares localmente. Os dados são convertidos para JSON, permitindo que os registros permaneçam disponíveis mesmo após fechar e abrir novamente o aplicativo no mesmo navegador e endereço.

## Como executar

No terminal, dentro da pasta do projeto, execute:

```bash
flutter pub get
```

Baixa e organiza as dependências do projeto.

```bash
flutter run -d web-server --web-port=8080
```

Executa o projeto Flutter em um servidor local.

Depois, acesse `http://localhost:8080` pelo navegador.

## Utilização de Inteligência Artificial

A Inteligência Artificial foi utilizada principalmente como ferramenta de apoio para orientação na conversão das classes Java para Dart. Além disso, também utilizamos para identificação de erros e esclarecimento de conceitos durante o desenvolvimento de todo o projeto. 🤓