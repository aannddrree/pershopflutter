# PetShop Flutter

Projeto acadêmico em Flutter para gerenciamento de produtos de um Pet Shop.

## Funcionalidades

- Tela de login com validação simples
- Menu principal
- Cadastro de produtos
- Listagem de produtos cadastrados
- Integração com API REST mockada, como MockAPI

## Usuário e senha para teste

```txt
Usuário: admin
Senha: 123
```

## Como configurar a API MockAPI

1. Acesse https://mockapi.io/
2. Crie um projeto.
3. Crie um recurso chamado `produtos`.
4. Adicione os campos:
   - nome: String
   - descricao: String
   - preco: String
   - categoria: String
5. Copie a URL do endpoint, por exemplo:

```txt
https://SEU_ID.mockapi.io/produtos
```

6. Abra o arquivo:

```txt
lib/services/api_service.dart
```

7. Troque a URL abaixo pela sua URL do MockAPI:

```dart
static const String baseUrl = 'https://SEU_ID.mockapi.io/produtos';
```

## Como executar

```bash
flutter pub get
flutter run
```

## Estrutura do projeto

```txt
lib/
 ├── main.dart
 ├── models/
 │    └── produto.dart
 ├── services/
 │    └── api_service.dart
 └── screens/
      ├── login_screen.dart
      ├── menu_screen.dart
      └── produtos_screen.dart
```
