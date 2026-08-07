# Pizzaria T3

Aplicativo Flutter para cadastro e gerenciamento de pizzarias, com autenticação
de usuários e persistência de dados na nuvem por meio do Firebase.

## Funcionalidades

- Cadastro, login e encerramento de sessão
- CRUD de pizzarias
- Validação e máscaras de formulário
- Seleção de imagens pela câmera ou galeria
- Firebase Authentication
- Persistência com Cloud Firestore

## Tecnologias

- Flutter e Dart
- Firebase Authentication
- Cloud Firestore
- Image Picker
- Mask Text Input Formatter

## Código da aplicação

O projeto Flutter está em [`flutter_pizzaria_t3/`](./flutter_pizzaria_t3/).
A documentação detalhada, a arquitetura e as instruções de configuração estão
no [README da aplicação](./flutter_pizzaria_t3/README.md).

## Execução rápida

```bash
git clone https://github.com/guilhermelerner/PizzariaT3.git
cd PizzariaT3/flutter_pizzaria_t3
flutter pub get
flutter run
```

É necessário configurar um projeto Firebase com Authentication e Cloud
Firestore antes da execução.
