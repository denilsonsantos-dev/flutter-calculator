# MVVM Calculator Refactoring

## Plano de Refatoração

### Estrutura Final
```
lib/
├── main.dart              # Entry point
├── app.dart               # App configuration
├── models/
│   └── calculator_model.dart    # Pure Model (lógica pura)
├── viewmodels/
│   └── calculator_viewmodel.dart # ViewModel (estado + comandos)
└── views/
    ├── calculator_view.dart     # Main View
    └── components/
        ├── display.dart         # Display component
        ├── keyboard.dart        # Keyboard component
        └── theme_switcher.dart  # Theme toggle button
```

## Tarefas

- [ ] Criar `models/calculator_model.dart` - Lógica pura de cálculo
- [ ] Criar `viewmodels/calculator_viewmodel.dart` - ViewModel com ValueNotifier
- [ ] Criar `views/components/display.dart` - Widget do display
- [ ] Criar `views/components/keyboard.dart` - Widget do teclado
- [ ] Criar `views/components/theme_switcher.dart` - Botão de tema
- [ ] Criar `views/calculator_view.dart` - View principal com Consumer
- [ ] Criar `app.dart` - Configuração do MaterialApp
- [ ] Atualizar `main.dart` - Entry point minimalista
- [ ] Deletar `lib/main.dart` original
- [ ] Testar a aplicação

## Concluído
- [x] Planejar arquitetura MVVM
- [x] Obter aprovação do usuário

