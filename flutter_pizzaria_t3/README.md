# Pizzaria T3

Aplicativo Flutter para cadastro e gerenciamento de pizzarias. A aplicação usa
Firebase Authentication para acesso de usuários e Cloud Firestore para manter
os registros sincronizados na nuvem.

## Funcionalidades

- Cadastro, login e encerramento de sessão
- Indicador de força da senha
- Listagem de pizzarias vinculadas ao usuário
- Cadastro, edição e exclusão de registros
- Campos de endereço, telefone e horários de funcionamento
- Seleção de imagem pela câmera ou galeria
- Validação e máscaras de formulário

## Tecnologias

- Flutter e Dart
- Firebase Authentication
- Cloud Firestore
- Image Picker
- Mask Text Input Formatter

## Arquitetura

```text
lib/
├── components/      # Campos, cards e componentes reutilizáveis
├── model/           # Modelo de pizzaria
├── services/        # Autenticação e acesso ao Firestore
├── view/            # Login, cadastro, início e formulário
├── firebase_options.dart
└── main.dart
```

## Como executar

### Pré-requisitos

- Flutter SDK compatível com Dart 3.9 ou superior
- Projeto Firebase configurado
- Plataforma de destino configurada no Flutter

```bash
git clone https://github.com/guilhermelerner/PizzariaT3.git
cd PizzariaT3/flutter_pizzaria_t3
flutter pub get
flutter run
```

> O arquivo `firebase_options.dart` contém a configuração gerada pelo FlutterFire.
> Para usar outro projeto Firebase, execute novamente o FlutterFire CLI e habilite
> Authentication e Cloud Firestore no console do Firebase.

## Verificações

```bash
flutter analyze
flutter test
```

## Contexto

Projeto acadêmico que evolui um CRUD local de pizzarias para uma solução com
autenticação e persistência em nuvem.
