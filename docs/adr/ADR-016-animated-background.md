# ADR-016 — Fundo animado e paleta azul-marinho

## Contexto
O mockup `GuiaGo_Mockup_Animado.html` pede uma identidade azul-marinho,
azul eléctrico e verde-esmeralda, com ondas luminosas, brilhos e
partículas em movimento no fundo. O conteúdo (cartões, textos, botões,
formulários, listas) tem de ficar estável.

## Decisão
- `AppAnimatedBackground` (`lib/design_system/components/`): um único
  `AnimationController` repinta um único `CustomPainter` dentro de um
  `RepaintBoundary`. A árvore de widgets não é reconstruída pela animação.
- Aplicado uma só vez, em `MaterialApp.builder` (`app.dart`), atrás de todos
  os ecrãs. Os `Scaffold`/`AppBar` dos ecrãs são transparentes
  (`Colors.transparent`) para o fundo se ver; o `AppTheme` continua opaco
  para qualquer ecrã novo que não o diga.
- O fundo pára sozinho: movimento reduzido do sistema (`disableAnimations`),
  app em segundo plano (`AppLifecycleState`), rota escondida (`TickerMode`).
  Nesses casos pinta um fotograma parado.
- Ciclo de 48 s; todos os movimentos são um número inteiro de ciclos por
  volta, por isso o ciclo repete-se sem salto (testado).
- Desempenho: sem `MaskFilter`/blur; o brilho das ondas é um traço largo e
  fraco sob um traço fino. 3 ondas (48 segmentos), 2 luzes radiais e 26
  partículas.
- Tema claro: mesmo fundo, intensidade 32 % e sem partículas.
- Paleta escura nova (`AppPalette.dark`): marinho `#061126`, superfície
  `#0D1D38`, esmeralda `#16D6A0`, dourado `#FFBD36`, vermelho `#FF626C`.
  Contraste WCAG AA verificado por `app_palette_test`.

## Consequências
- Os testes que comparavam a cor escura literal foram actualizados.
- Verificação no telemóvel (não automatizável): fluidez em Android modesto
  e consumo de bateria — ver `docs/QA_FASE8_CHECKLIST.md` §12.
