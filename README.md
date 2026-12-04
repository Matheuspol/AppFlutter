# Vence Quando?

App Flutter para controlar a validade dos alimentos, com leitura de código de barras e alertas por cor.

Veja a [documentação do projeto](docs/DOCUMENTACAO.md).

## Como executar

### APK gerado pelo GitHub

1. Envie o projeto para a branch `main`.
2. Na aba **Actions**, aguarde o fluxo **Gerar APK**.
3. Baixe `vence-quando-apk`, extraia e instale no celular Android.

### Com o Flutter instalado

```
flutter pub get
flutter run
```

Se o projeto ainda não tiver a pasta `android`:

1. Execute `flutter create --platforms=android --project-name vence_quando .`
2. Apague o exemplo `test/widget_test.dart`.
3. Em `android/app/src/main/AndroidManifest.xml`, antes de `<application`, adicione:

```
<uses-permission android:name="android.permission.INTERNET"/>
```

Testes: `flutter test`

## Como usar

Entre com um e-mail que tenha `@` e uma senha de 6 caracteres ou mais (login de demonstração). Toque em **+** para cadastrar e arraste um alimento para a esquerda para excluir.

| Cor | Situação |
|---|---|
| Vermelho | Já venceu |
| Laranja | Vence entre hoje e daqui a 3 dias |
| Verde | Vence daqui a mais de 3 dias |
