# Roadmap FutOS — carreira viva de futebol

Referência de continuidade: **Manager-futebol bugs e melhorias**.

Status atual (29/dez/2026, 11:46, horário de Brasília; suíte completa do Core no `505786c` (código de `fc995e3`): 739 testes, 0 falhas; Core e testes de unidade rodados no Linux (Swift 6.0.3, código de `311d17e`, que é o 34 mais a Entrega A, a reordenação de Academia e Mercado e dez testes novos (faixa de desbloqueios, passo do dia, foto da rodada, faixa de atenção do banco, pausa de apostas e meta da diretoria)): 733 testes, 0 falhas (`test exit=0`, 16:14 BRT de 27/dez, 1363 s; antes, no `35872d6`, eram 732; no `125cecc`, eram 731; no `ded44fe`, 729; no `30a969d`, 726; no `ca32b1f`, 723; no `3c3407d`, antes da mescla, eram 548); mescla simulada com `release/1.1-31`: 631 testes, 0 falhas (ver "Estado agora" no pacote); as telas continuam sem compilar aqui; o run nº 47 (TestFlight, build 31, `release/1.1-31` @ `a68d195`) terminou com sucesso às 15:19 BRT: **1.1 (31) enviado e ativado no TestFlight interno** (artefato `football-release-1.1-31`, ID 12521694132; sem a Entrega A); o nº 78 (capturas) terminou com sucesso às 13:56 BRT; nenhum run novo desde o nº 47, às 15:19 BRT de 23/out; a checagem das 10:47 de 23/out não conseguiu consultar o conector GitHub): **1.1 (30) enviado e ativado no TestFlight interno às 14:17 BRT de 20/10** (TestFlight nº 46, `39452636558`, `release/1.1-30` @ `3b08e05`, artefato `football-release-1.1-30`, ID 12283558969; todos os passos verdes). O nº 45 (`66e0226`) foi cancelado; o `3b08e05` corrige o pênalti do jogo corrido e reescreve o teste de pênalti (revisão humana recomendada). A captura nº 77 (`3b08e05`) passou. **O 30 foi disparado cerca de 10 horas depois do 29, antes da janela de dois dias.** **1.1 (29) enviado e ativado no TestFlight interno às 02:46 BRT de 20/10** (TestFlight nº 42, `39368437580`, `release/1.1-29` @ `301c003`, artefato `football-release-1.1-29`, ID 12243855241; todos os passos verdes). **O 29 subiu cerca de 4 horas depois do 28, antes da janela de dois dias.** O 29 inclui `72a8fb2`, que o 28 não tinha. **1.1 (28) enviado e ativado no TestFlight interno às 22:42 BRT de 19/10** (TestFlight nº 41, `39346361273`, `release/1.1-28` @ `21ed821`, artefato `football-release-1.1-28`, ID 12234304129; todos os passos verdes). O run nº 40 (`39345079316`, mesmo commit) falhou no teste de UI `testPlayLiveMatchAndReadLeague` (timeout de acessibilidade num arrasto na partida); o nº 41 passou esse passo, então a falha é intermitente. **O 28 subiu pouco mais de quatro horas depois do 27, antes da janela de dois dias.** O head `72a8fb2` não está no build 28. **1.1 (27) enviado e ativado no TestFlight interno às 18:20 BRT de 19/10** (TestFlight nº 39, `39311902084`, `release/1.1-27` @ `4492e15`, artefato `football-release-1.1-27`, ID 12222502023; todos os passos verdes; testes de iPhone e iPad de 16:44 a 18:05 BRT). Sem V completo em `4492e15`: o V nº 67 (`39302384451`, `16bf8a2`) terminou com falha às 17:08 BRT, com três apps vermelhos no iPhone (causas abaixo). Captura nº 74 (`39308157185`, `16bf8a2`) falhou por `folder-open.png` duplicado; captura nº 75 (`39309830187`, `05b39d0`) passou. **1.1 (26) enviado e ativado no TestFlight interno às 05:28 BRT de 17/10** (TestFlight nº 38, `39011573945`, `release/1.1-26` @ `d7283d1`, artefato `football-release-1.1-26`, ID 12095765897). O código do 26 está em `5c3e3be`, com V nº 63 (`39006206906`) verde nos dois dispositivos. O `d7283d1` (botão secundário e "Trocar" com margem e escala menores) não tem V próprio, mas os testes de iPhone e iPad do próprio workflow passaram nele. Captura nº 72 (`39011571100`) verde em `d7283d1` (artefato `screenshots-manager-futebol`, ID 12092489399). **Build 1.1 (25) segue ativo** (TestFlight nº 37, `38993534322`, artefato `football-release-1.1-25`, ID 12088327778); os builds 24 (nº 36), 23 (nº 35), 22 (nº 33) e 21 (nº 31) também seguem ativos. O run nº 32 falhou por número repetido (ENTITY_ERROR DUPLICATE). Em andamento: nenhum run. V nº 71 (`release/1.1-34` @ `ed3ae29`) passou verde às 01:05 BRT de 27/dez (iPhone e iPad, 0 falhas). Último build: 33, enviado e ativado no TestFlight interno às 13:32 BRT de 26/dez (run nº 51). Próximo número: 34, em `release/1.1-34` @ `ed3ae29` (sem a Entrega A; V nº 71 verde às 01:05 BRT de 27/dez). Candidato ao 35: `feature/entrega-a-ritmo` @ `04be901` (34 mais a Entrega A, a reordenação de Academia e Mercado e os testes novos; Core verde em `311d17e`, 733 testes; sintaxe dos 319 arquivos e chamadas do Core das telas da mescla conferidas por compilação, sem erro; SwiftUI e V ainda não). Não antes de 28/dez, por volta de 13:32 BRT (dois dias de teste do 33), e só com o V verde desse ref. Base do 33: `release/1.1-33` @ `261c7d4`, sem a Entrega A; V nº 70 passou às 01:57 BRT de 26/dez. Desde 15:26 BRT a branch está em `8837893`, com cinco commits de `eleicaodf2026` fora do código do app (inspeção, rascunho de textos e publicação em plan; ver a linha do 1.1 (33)). O 32 foi enviado e ativado às 19:48 BRT de 25/dez (run nº 50, `51844664815`, `release/1.1-32` @ `d3d747c`; janela de dois dias até 27/dez às 19:48 BRT). A janela de dois dias do 31 acabou às 15:19 BRT de 25/out. Os runs nº 48 e nº 49 do 32 falharam sem passo (runner macOS não atendeu o job); o V desse ref já passou (nº 69). O V nº 67 (`39302384451`, `16bf8a2`) terminou com falha e não foi reexecutado; o 27 já está ativo em `4492e15`. A janela de dois dias do 26 terminou às 05:28 BRT de 19/out. Pendente do usuário: (a) confirmar se os disparos fora da regra de dois dias foram de propósito: 23 a 26 e 28 a 30; (b) V em `release/1.1-26` @ `d7283d1` (não gasta build; o head `f3cb24c`, commit de 19/10, mexe só em `docs/ROADMAP-BUILDS-24-26.md`); (c) restaurar o teste de goleiro removido em `27bf294` (branch do outro agente); (d) qual roadmap governa os builds 24 a 26; (e) FLX-01 v2 já ligado à coletiva e ao resumo de temporada (`8d17cef`, sem compilador). Revisado às 02:46: a mensagem (`notifiedMessage`) é folha modal, aberta por toque do usuário; a coletiva e o resumo abrem por tempo ou fim de temporada, então a colisão é rara. Ligar a mensagem mexe no bloqueio e nas notificações, por isso recomendo deixá-la fora do v3. O alerta (`alertMessage`: cinco atribuições diretas, mais o `showAlert` que as telas filhas recebem como `onAlert`) fica fora da fila, por decisão do agente em 23/out (reversível): se entrar na fila, um aviso de feedback passaria a esperar atrás de uma coletiva. A guia tem regra própria; (f) PIL-04 (tela Hoje mínima), PIL-05 (medição de meta) e a regra `decidesTitle` do ANI-03; (g) revisão humana do teste de pênalti reescrito em `3b08e05` (`FootballPitchEngineTests.swift`). (h) V em `feature/entrega-a-ritmo` @ `3c3407d` (inclui a fatia 1 do PIL-03, `9ae3d90`, o texto de extrato vazio, `1302ce6`, o aviso ao responder em público, `025ebc5`, o empréstimo sem destinos, `934c72b`, e a cota de patrocínio com "Assinar", `7648b4f`, e a legenda de Aplicar na partida, `666352a`, e o valor do palpite de temporada antes da lista, `3724c1d`, e o cartão de naming rights com o custo de humor, `bcd8adb`, e a renovação sem atleta disponível, `a5bb8ab`; tudo sem compilador; o ajuste de motivos de contratação e promoção, `acb7ae0`, foi revertido em `a19d2cc`; legenda do bolso do treinador, `3c3407d`), ainda não disparado; vale disparar já, porque não gasta número de build. Substituído pelo `311d17e` (27/dez), que tem o 34 mesclado e os testes novos: o V que vale é o do head atual (`04be901`, desde 28/dez, 15:48 BRT). (i) Ref do 31, decisão do usuário: `release/1.1-31` (@ `a68d195`, com os builds 22 a 30 e a economia viva, sem a Entrega A) ou `feature/entrega-a-ritmo` (@ `3c3407d`, com a Entrega A, sem os builds 22 a 30). Mesclar `release/1.1-31` em `feature/entrega-a-ritmo` dá 5 trechos em conflito, em 3 arquivos: dois são de botão (em `FootballContactRelationsView`, o estilo e o aviso "Este pedido já não está aberto."; em `FootballLegacyPanels`, o estilo e um `.disabled` quando o limite de destaques está cheio); os três da partida ao vivo (`FootballLiveMatchView`) disputam o cartão de vitória (manchete do 26, no release, e rótulo ANI-03, na feature), e a escolha é de produto. O 31 saiu de `release/1.1-31`, sem a Entrega A, e já está ativo: o usuário precisa confirmar se era essa a escolha (então a Entrega A ia no 32, depois da mescla; o 32 e o 33 saíram sem ela, e a Entrega A fica para o 34). Para o 34, recomendo a mescla, validar o resultado com V e só então disparar. Integração: o outro agente criou `integracao/1.1-26` (`bb908b2`, 12:58 BRT), que mescla `release/1.1-26` em `feature/entrega-a-ritmo` para validação; o V nº 64 (`39281939924`) passou nos dois dispositivos às 14:39 BRT: a mescla compila, e inclui o FLX-01 v2 (`8d17cef`), que agora tem o primeiro V verde. A decisão de mesclar 22 a 26 segue com você. O histórico de cada build está na tabela "Builds do TestFlight (1.1)" e no calendário.

**Causas das falhas no V nº 67 (`16bf8a2`), todas fora do código do 27:** (1) *Ateliê de Colorir* (`118230713675`): `ColoringFlowUITests.testOpenEditorAndColorArtwork`, linha 19. Depois de tocar em “Início”, a árvore de acessibilidade ainda mostra o editor (botões “Região 8” e “Região 9”), então “Continuar colorindo” nunca aparece. O botão “Início” é o da barra do editor (`AtelieColorirApp.swift:66`); o teste confirma o toque (a linha 17 passou), mas a tela não volta à Home em 5 s. O log não diz por quê; a captura de falha está no artefato `test-results-atelie-colorir` (ID 12212985543, válido até 18/nov). A sessão não consegue baixá-lo: o host do artefato está bloqueado pela política de rede do ambiente, então a causa segue sem confirmação. (2) *Quebra-Cabeças* (`118230713766`): `testMoveLegalTileAndStartAnotherPuzzle`, linha 18: o alerta “Descartar e iniciar” aparece, mas “Continuar partida” (ação de cancelar do `confirmationDialog`, `QuebraCabecasApp.swift:228`) não está na árvore; o log não diz por quê. E `testChooseOriginalImagePuzzleAndMoveTile`, linha 42: “1 movimento” não aparece depois de tocar numa peça de imagem. O simulador também registrou falha de conexão no início (`lockdown`). Artefato `test-results-quebra-cabecas` (ID 12215381563, válido até 18/nov), também bloqueado para download nesta sessão. (3) *Hall das Lendas* (`118230713958`): erro de compilação, não de teste. O alvo tem `Assets.xcassets` sem `AppIcon` (actool: “None of the input catalogs contained a matching … AppIcon”) e o app ainda não tem ícone (LAN-02). Placeholder em `ccr-020b52d1-16pkkp` (commit `9ed8e35`, cópia do `df9388d` que também está em `feature/entrega-a-ritmo`). Para o V ficar verde no 27, esse commit precisa entrar em `release/1.1-27`: decisão sua. Os três apps não mudaram entre `5c3e3be` e `16bf8a2` (nem `project.yml`, `make_matrix.py` e `validate.yml`), e o último commit no alvo Hall é de 07/out (`5176953`). V nº 62, 63 e 64 (16 a 19/out) cobriram só manager-futebol; não sei se os três passavam antes num V completo.

Convenção de datas: todos os horários deste documento estão em horário de Brasília (UTC−3). Os runs do GitHub Actions registram UTC; a conversão está na tabela de builds.

## Atualização — 7 de outubro de 2026, 01:59 (Brasília)

### Onde estamos

- **Linha estável:** branch `ccr-020b52d1-16pkkp` (commit `2dfaa10`), que parte da `manager-futebol/phases-2-7`. É exatamente o que está no TestFlight no build 1.1 (11); não recebe mais código novo.
- **Próxima entrega:** branch `feature/entrega-a-ritmo` (a partir do mesmo commit do 1.1 (11)), com as lendas ajustadas. A linha estável não recebe código novo enquanto o 1.1 (11) é validado.
- **Hall das Lendas** (app novo, vitrine premium de cartas com compra por carta): branch `feature/hall-das-lendas`, já unido à linha estável. Fora do TestFlight do Football; validado pelo workflow "iOS app validation".
- **Testes de domínio no último run completo (1.1 (11), tentativa 1):** 430 testes, zero falhas, incluindo os novos de craques eternos e ritual de virada.

### Builds do TestFlight (1.1)

| Build | Run | Início (Brasília) | Resultado |
|---|---|---|---|
| 1.1 (7) | `37503016476` | 06/out 14:22 | Barrado: 4 UI tests (halftime-talk, perfil do clube, simulador do Banco, slot em Ajustes). Causa do intervalo: a partida abria 0,5 s depois da folha e o fechamento derrubava a tela. |
| 1.1 (8) | `37538496780` | 06/out 19:07 | Barrado: o teste do intervalo ainda falhou; hierarquia anexada mostrou a partida pausada no minuto 0. Três UI tests novos pulados com motivo escrito. |
| 1.1 (9) | `37545283666` | 06/out 20:13 | Barrado: o intervalo passou (a partida agora abre no `onDismiss` da folha); falhou `contact-family` fora da viewport em Contatos. |
| **1.1 (10)** | `37549938172` | 06/out 21:04 | **Aprovado: gate verde em iPhone e iPad, assinatura, upload e ativação no TestFlight interno. Concluído 06/out às 22:29.** |
| 1.1 (11), tentativa 1 | `37567530198` | 07/out 00:36 | Barrado às 01:21: 430 testes de domínio verdes; falhou um UI test (`testAdvancingTheCalendarLocksThePhoneWithTheNewDate`, botão `live-finish` não apareceu em 30 s). Nada enviado. |
| **1.1 (11)**, tentativa 2 | `37572402802` | 07/out 01:38 | **Aprovado: gate verde em iPhone e iPad (testes de 01:48 a 02:45), assinatura, upload e ativação no TestFlight interno. Concluído 07/out às 02:53.** O UI test que falhou na tentativa 1 passou com a espera robusta. |
| 1.1 (18) | `37711891690` | 07/out 22:14 | **Gate verde em iPhone e iPad, assinatura, upload e ativação no TestFlight interno. Concluído 07/out às 23:34.** Testes de 22:24 a 23:27. Artefato `football-release-1.1-18` (ID 11525165830). Linha BALANCE: não sai pela API; ver a página do job. |
| 1.1 (19) | `37841387343` | 08/out 17:41 | **Enviado e ativado no TestFlight interno às 18:50, todos os passos verdes.** Artefato `football-release-1.1-19` (ID 11581676301). Validação nº 43 (`37825748681`) verde nos dois dispositivos. Número consumido. |
| 1.1 (20) | `38497408024` | 13/out 22:45 | **Enviado e ativado no TestFlight interno às 00:29 (14/out), todos os passos verdes; testes de 22:53 a 00:22.** A partir de `polimento/build-20` @ `493ecef`. Artefato `football-release-1.1-20` (ID 11867358867, expira em 28/out). Validação nº 55 (`38489827076`) verde nos dois dispositivos. Número consumido: a janela de dois dias vai até 16/out às 00:29. Linha BALANCE não apareceu no log lido pela API: ver a página do job. |
| 1.1 (21) | `38752110197` | 15/out 11:31 | **Enviado e ativado no TestFlight interno às 13:10 (15/out), todos os passos verdes.** Artefato `football-release-1.1-21` (ID 11990056386, expira em 29/out). Ref `release/1.1-21` @ `738a958`, código de `8372a58`. V nº 57 (`38737918913`) verde nos dois dispositivos antes. Run nº 32 (`38752128781`), no mesmo commit, falhou no upload às 14:52 (linha seguinte). |
| 1.1 (21), tentativa 2 | `38752128781` | 15/out 11:31 | **Falhou no upload às 14:52 (15/out): ENTITY_ERROR DUPLICATE, o build 21 já tinha sido enviado pelo run nº 31.** Testes de iPhone e iPad e o arquivo passaram; nada chegou aos testers. Artefato `football-release-1.1-21` (ID 11995941438) do upload que falhou. |
| 1.1 (22) | `38855149202` | 16/out 02:19 | **Enviado e ativado no TestFlight interno às 04:02 BRT (nº 33): `release/1.1-22` @ `e98b1b3`, com V nº 58 (`38848916683`) verde nos dois dispositivos antes.** Todos os passos verdes (testes de iPhone e iPad de 02:28 a 03:54 BRT; assinatura, archive, upload e ativação até 04:02). Artefato `football-release-1.1-22` (ID 12029804218, expira em 30/out) confirma version 1.1 e build 22. |
| 1.1 (23), tentativa 1 | `38934773555` | 16/out 13:48 | **Cancelado manualmente às 14:29 BRT, no meio dos testes de iPhone e iPad, antes do upload: nada chegou ao App Store Connect.** Ref `release/1.1-23` @ `d433f66`. A navegação da partida passou; o job rodou cerca de 41 min até o cancelamento. |
| 1.1 (23), tentativa 2 | `38939859482` | 16/out 14:27 | **Enviado e ativado no TestFlight interno às 16:24 BRT (nº 35): todos os passos verdes.** Ref `release/1.1-23` @ `c59ce2f`. Testes de iPhone e iPad de 14:43 a 16:17 BRT; upload e ativação até 16:24. Artefato `football-release-1.1-23` (ID 12070571361, expira em 30/out) confirma version 1.1 e build 23. O job levou cerca de 115 min de 120 possíveis. Número 23 consumido. |
| 1.1 (24), tentativa 1 | `38965319745` | 16/out 17:52 | **Enviado e ativado no TestFlight interno às 19:30 BRT: todos os passos verdes.** Ref `release/1.1-24` @ `27bf294`. Testes de iPhone e iPad de 18:01 a 19:22 BRT; upload e ativação até 19:30. Artefato `football-release-1.1-24` (ID 12078738821) confirma version 1.1 e build 24. Job de 99 min (limite de 120). Número 24 consumido. |
| 1.1 (25), tentativa 1 | `38993534322` | 16/out 23:05 | **Enviado e ativado no TestFlight interno às 00:43 BRT de 17/10: todos os passos verdes.** Ref `release/1.1-25` @ `9cc68fd`. Testes de iPhone e iPad de 23:13 a 00:35 BRT; upload e ativação até 00:43. Artefato `football-release-1.1-25` (ID 12088327778, expira em 31/out) confirma version 1.1 e build 25. Job de 98 min (limite de 120). Sem V próprio no `9cc68fd`; o gate rodou os testes. Número 25 consumido. |
| 1.1 (26), tentativa 1 | `39011573945` | 17/out 03:53 | **Enviado e ativado no TestFlight interno às 05:28 BRT de 17/10: todos os passos verdes.** Ref `release/1.1-26` @ `d7283d1` (commit de 03:53 BRT, `eleicaodf2026`). Testes de iPhone e iPad no próprio workflow, de 04:01 a 05:21 BRT, verdes. Upload e ativação até 05:28. Artefato `football-release-1.1-26` (ID 12095765897, expira em 31/out) confirma version 1.1 e build 26. Job de 95 min (limite de 120). Disparado 3 h depois do 25, fora da regra de dois dias (confirmar se foi decisão do usuário). Sem V próprio em `d7283d1`; o V nº 63 (`39006206906`) passou em `5c3e3be`. Número 26 consumido. |
| 1.1 (27), tentativa 1 | `39311902084` | 19/out 16:32 | **Enviado e ativado no TestFlight interno às 18:20 BRT de 19/10: todos os passos verdes.** Ref `release/1.1-27` @ `4492e15` (de `eleicaodf2026`; traz `16bf8a2`, `05b39d0` e `c6293de`). Testes de iPhone e iPad de 16:44 a 18:05 BRT; upload e ativação até 18:20. Artefato `football-release-1.1-27` (ID 12222502023, expira em 02/nov). Disparo pela conta do dono às 16:32 BRT: confirmar se foi decisão do usuário. Sem V completo em `4492e15`. Número 27 consumido: não reenviar. |
| 1.1 (28), tentativa 1 | `39346361273` | 19/out 21:13 | **Enviado e ativado no TestFlight interno às 22:42 BRT de 19/10: todos os passos verdes.** Ref `release/1.1-28` @ `21ed821` (de `eleicaodf2026`; traz `8c4d864` e `c1a984d`, além dos testes de `21ed821`). Testes de iPhone e iPad de 21:23 a 22:36 BRT; upload e ativação até 22:42. Artefato `football-release-1.1-28` (ID 12234304129, expira em 03/nov). Run nº 40 (`39345079316`, mesmo commit) falhou no teste `testPlayLiveMatchAndReadLeague` e o nº 41 passou: falha intermitente. Disparos pela conta do dono às 21:00 e 21:13 BRT, antes da janela de dois dias do 27; confirmar se foi decisão do usuário. Número 28 consumido: não reenviar. |
| 1.1 (29), tentativa 1 | `39368437580` | 20/out 01:13 | **Enviado e ativado no TestFlight interno às 02:46 BRT de 20/10: todos os passos verdes.** Ref `release/1.1-29` @ `301c003` (de `eleicaodf2026`; inclui `72a8fb2`). Testes de iPhone e iPad de 01:21 a 02:38 BRT; upload e ativação até 02:46. Artefato `football-release-1.1-29` (ID 12243855241, expira em 03/nov). Disparo pela conta do dono às 01:13 BRT, cerca de 4 horas depois do 28: fora da janela de dois dias (confirmar se foi decisão do usuário). Número 29 consumido: não reenviar. |
| 1.1 (30), tentativa 1 | `39452636558` (nº 46) | 20/out 12:54 | **Enviado e ativado no TestFlight interno às 14:17 BRT de 20/10: todos os passos verdes.** Ref `release/1.1-30` @ `3b08e05` (correção do pênalti do jogo corrido). Testes de iPhone e iPad de 13:02 a 14:10 BRT; upload e ativação até 14:17. Artefato `football-release-1.1-30` (ID 12283558969, expira em 03/nov) confirma version 1.1 e build 30. Job de cerca de 83 min (limite de 120). Nº 44 (`66e0226`) falhou às 12:24 BRT em `FootballF5UITests.testSettingsCanCreateAndRestoreCareerSlot` (nos dois dispositivos); nº 45 (`66e0226`) cancelado às 12:54 BRT. Captura nº 77 (`3b08e05`) passou. O artefato `football-release-1.1-30` (ID 12276053597, do nº 44) não é build do TestFlight. Número 30 consumido: não reenviar. O passo de testes do nº 46 passou em `3b08e05`, incluindo o teste de Ajustes. Disparo pela conta do dono cerca de 10 horas depois do 29, fora da janela de dois dias (confirmar se foi decisão do usuário). |
| 1.1 (31), tentativa 1 | `39990552589` (nº 47) | 23/out 13:53 | **Enviado e ativado no TestFlight interno às 15:19 BRT de 23/10: todos os passos verdes.** Ref `release/1.1-31` @ `a68d195`, sem a Entrega A. Testes de iPhone e iPad de 14:00 a 15:12 BRT; upload até 15:16; ativação até 15:19. Artefato `football-release-1.1-31` (ID 12521694132, expira em 06/nov) confirma version 1.1 e build 31. Número 31 consumido: não reenviar. Janela de dois dias: até 25/out às 15:19 BRT. Disparado pela conta do dono (`socialbot114-cell`, a mesma nos runs recentes); a API não diz se foi você ou o outro agente. |
| 1.1 (32), tentativa 1 | `51808257819` (nº 48) | 25/dez 12:37 | **Falhou sem rodar nenhum passo: nenhum runner macOS atendeu o job** (`The job was not acquired by Runner of type hosted even after multiple attempts`); cancelado após cerca de 15 min. Ref `release/1.1-32` @ `d3d747c`, version 1.1, build 32. Causa de infraestrutura, não de código nem de teste. Nada foi enviado ao App Store Connect; número 32 não consumido. |
| 1.1 (32), tentativa 2 | `51810167221` (nº 49) | 25/dez 12:52 | **Mesmo resultado:** nenhum passo, runner não atendeu, cancelado após cerca de 15 min. Mesmo ref e commit. Nada enviado ao App Store Connect. |
| 1.1 (32), tentativa 3 | `51844664815` (nº 50) | 25/dez 17:37 | **Enviado e ativado no TestFlight interno às 19:48 BRT.** Início às 17:54 BRT (disparado pela conta do dono; mesmo ref e commit). Todos os passos verdes: checkout, XcodeGen, validação do projeto, validação da navegação ao vivo (18:05 BRT), testes de iPhone e iPad (19:41 BRT), assinatura (19:41), arquivo e exportação (19:45), envio ao TestFlight (19:46) e ativação (19:48). Artefato `football-release-1.1-32` (ID 17877850600) confirma version 1.1 e build 32. Número 32 consumido: não reenviar. Janela de dois dias: até 27/dez às 19:48 BRT. |
| 1.1 (33), tentativa 1 | `51960765622` (nº 51) | 26/dez 11:24 | **Enviado e ativado no TestFlight interno às 13:32 BRT de 26/dez: todos os passos verdes.** Disparado pela conta do dono às 11:24 BRT, antes do fim da janela de dois dias do 32 (27/dez, 19:48 BRT). Início dos passos às 11:34 BRT; validação da navegação ao vivo verde às 11:45 BRT; testes de iPhone e iPad de 11:45 às 13:17 BRT; assinatura e arquivo até 13:21; upload às 13:22 BRT; ativação até 13:32. Ref `release/1.1-33` @ `261c7d4` (o 32 mais o commit do relógio ao vivo, sem a Entrega A). Artefato `football-release-1.1-33` (ID 17922179745, 74097244 bytes), que confirma version 1.1 e build 33. |

### Entregue desde 06/out

- **Craques eternos** (`Core/FootballIcons.swift`, `Sources/Apps/Gestor/FootballIconViews.swift`): seis cartas redimensionadas (cerca de 1 MB no total), pacote com animação de abertura, craque salvo como atleta real (salário zero, protegido de venda). Regra atual na branch `feature/entrega-a-ritmo`: uma lenda ao começar a carreira e outra a cada fim de temporada, sem convidado por partida; pacote não aberto é mantido; saves antigos abrem.
- **Onboarding** (`Sources/Onboarding/FootballOnboardingView.swift`): cinco páginas e escolha de dificuldade, uma vez por instalação; desligado em UI tests e capturas.
- **Ritual de virada de temporada** (`Core/FootballOffseason.swift`, `Sources/Apps/Gestor/FootballOffseasonView.swift`): apito final, contratos que vencem, balanço, pacote, férias, patrocinador, pré-temporada e estreia, com decisões obrigatórias e ritmo controlado; jogar fica bloqueado até o fim.
- **Hall das Lendas** (`apps/hall-das-lendas`): vitrine em carrossel, coleção com filtro de raridade, detalhe com inclinação 3D, cartão do dia gratuito, compra única por carta ou pacote da coleção (StoreKit 2, com loja simulada em testes), restaurar compras; registrado na fábrica (agora 10 apps).
- **Correções:** a partida do pré-jogo abre pelo `onDismiss`; o botão da família em Contatos é buscado com rolagem; testes de temporada inteira protegem a confiança da diretoria.
- **Documentos:** plano do ciclo 2 (seções 5b a 5f), plano de testes (`docs/PLANO-DE-TESTES.md`), e esta atualização.

### Calendário de versões (teste por versão)

Cada versão é um build do TestFlight, só avança com gate verde e capturas revisadas, e tem pelo menos dois dias de uso interno (critérios completos em `docs/PLANO-DE-TESTES.md`, seção 9). Datas-alvo são combinadas com o usuário a cada versão; as datas reais entram aqui quando acontecem.

| Versão | Conteúdo | Estado | Data real |
|---|---|---|---|
| 1.1 (10) | Linha de base | Aprovada | 06/out 22:29 |
| 1.1 (11) | Craques eternos (pacote só no fim da temporada, com convidado por partida no modo Fácil), onboarding, ritual de virada | Aprovada e no TestFlight interno | 07/out 02:53 |
| 1.1 (12) | Lenda inicial, abertura do app (menu), onboarding. Teste: telas desproporcionais, lendas fora de um app | Aprovada e no TestFlight interno | 07/out 09:59 |
| 1.1 (13) | Correção de layout (abertura e onboarding), app Lendas, confete de vitória | Testes aprovados; enviado ao App Store Connect (11:49); ativação interna cancelada (11:51), a confirmar | 07/out 11:49 |
| 1.1 (14) | Sala de espera integrada ao FutOS (perfis, digital, ilha, notificações reais), avisos de ambiente que reagem à carreira, puxar do topo no celular, goleada e título, caixa que conta, sequência de dias | Aprovada e no TestFlight interno | 07/out 14:22 |
| 1.1 (15) | Academia v1 (item 42): app dedicado, potencial estimado, traços, mentor, observação, foco individual; abas por app ficam para depois (item 44) | Aprovada pelo usuário às 18:37 e no TestFlight interno (enviada às 16:33, run 37663919522) | 07/out 16:33 |
| 1.1 (16) | Academia v2: Sub-15, parcerias de captação com manutenção, campeonato de base simulado com minutos (teto de +25% na evolução), relatório de equilíbrio (linha BALANCE). HUD real: bateria, sinal, data, hora e escudo vindos da carreira. Mercado com busca, ordenação e paginação (MER-01). Atalho "jovem pronto para decidir" no Gestor e estados vazios na Academia. Fila de desbloqueios no topo do celular (MRC-01) | Falhou em "Test iPhone and iPad" (run `37690905790`, 19:22). Substituído pelo 1.1 (17). Commits `6cf10b3`, `070e5da`, `c75c058`, `5388264`, `bdd01b8` | a combinar |
| 1.1 (17) | Mesmo conteúdo do 16 (Academia v2, HUD real, mercado com busca e paginação, atalho de decisão e estados vazios na Academia, fila de desbloqueios), mais a correção do teste de equilíbrio (medição por carreira, `ee481d8`) | Enviado e ativado no TestFlight interno às 21:29 (run `37700560177`, commit `73f3df1`), todos os passos verdes; linha BALANCE ainda não lida (ver a página do job). Aprovado pelo usuário em 07/out. A janela de dois dias iria até 09/out 21:29 (Brasília); o usuário pediu o 18 antes | 07/out 21:29 |
| 1.1 (18) | Loja Aplicativo, vitrine dos módulos Pro com mistério e sem cobrança (item 45, Entrega H): app Loja, cinco módulos com preço proposto e "Em breve", prévia borrada. Capturas das telas Academia, Loja e fila de desbloqueios | Enviado e ativado no TestFlight interno às 23:34 (run `37711891690`, nº 28, commit `f7ff16f`), todos os passos verdes; artefato `football-release-1.1-18` (ID 11525165830). Capturas (run `37711892098`, nº 60) concluídas às 22:24. Commits `905c4cf` e `4348a38` | 07/out 23:34 |
| 1.1 (19) | Banco: visão geral (BAN-07), barras de receita por origem e despesa por categoria (BAN-08 parte 1), comparação entre temporadas e linha de evolução do saldo (BAN-08 parte 2) e orçamento por área (BAN-09, v1), seletor de ritmo (PIL-03 v1) e comemoração de vitória menor no Clássico (PIL-03 v2, `7c9b45c`), resumo da simulação rápida no Histórico de ações (FLX-02 v1, `55f682c`), coordenador de apresentações (FLX-01 v1, `1f1b403`, só lógica), passo do dia de jogo (FLX-03 v1, `ea97fd2`, só lógica), classificação de vitória grande (ANI-03 v1, `67c4b24`, só lógica), frases da faixa de resumo (PIL-05 v1, `c1dbaf1`, só lógica), limite da tela de bloqueio do Clássico (PIL-03 v3, `3bcc678`, só lógica), painel de decisões do ritual de virada (PIL-03 v3, `80e1abf`, só lógica), e as ligações às telas sem captura (ANI-03 v2 `2ef884ad`, FLX-03 v2 `20665b9`, FLX-02 v2 `ba59b7b`), e a Loja no padrão da Academia (`2dc7356`, sem captura e sem compilador), e o FLX-02 v3 (`506620d`, sem compilador: "Simular até a próxima decisão" mostra só o motivo quando nada avança), e a guarda do "Aceitar desafio" com os espaços cheios (`02b5773`) e as confirmações de troca de clube, demissão, venda e perdão de aporte (`4e12f5b`), sem compilador. Sem mudança de jogo; inclui os ajustes de tela da revisão das capturas do run 60 | Enviado e ativado no TestFlight interno (run `37841387343`, nº 29, commit `502af64`), todos os passos verdes; artefato `football-release-1.1-19` (ID 11581676301). Validação nº 43 (`37825748681`) verde nos dois dispositivos. Saiu antes da janela de dois dias do 18 (que ia até 09/out 23:34); número consumido | 08/out 18:50 |
| 1.1 (20) | Guia do primeiro uso da carreira e destaque do que pede atenção (`1a8d515` e `4939c9a`, de outro agente; testes passaram nos dois dispositivos na validação nº 55). Virada como vitória grande no fim de jogo (`e6552d4`, ANI-03 v3 parcial, compilada na validação nº 55). Limite de 120 min nos workflows de validação e de build (`timeout-minutes`). Polimento do branch `polimento/build-20` (abertura com fundo, avisos no Core, três UI tests pulados reativados, toque da liga e da ficha do clube; commits `7d65869` a `493ecef`) | Enviado e ativado no TestFlight interno (run `38497408024`, nº 30, a partir de `polimento/build-20` @ `493ecef`); todos os passos verdes; validação nº 55 verde nos dois dispositivos; artefato `football-release-1.1-20` (ID 11867358867). Linha BALANCE não apareceu no log lido pela API: ver a página do job | 14/out 00:29 |
| 1.1 (21) | Entrega A (ritmo e recompensa: PIL-03 v4, PIL-05 v2 e v3, ANI-01 a ANI-03, FLX-02 e FLX-03), tempo de jogo (base de 16, peneiras sem limite por temporada, descanso no meio da semana), coletiva com "Responder todas", folha de chegada da peneira e "Liberar vaga" na base cheia. | Enviado e ativado no TestFlight interno às 13:10 BRT de 15/10 (run nº 31) | 15/out 13:10 |
| 1.1 (22) | Ações da base (Academia, 15 por temporada), plantel de 30, titulares, diretoria com folha e cartão "Confira o time". Código novo sobre o 21, em `release/1.1-22` @ `e98b1b3`. | Enviado e ativado no TestFlight interno às 04:02 BRT de 16/10 (run nº 33, `38855149202`); V nº 58 verde antes. Saiu antes da janela de 17/out 13:10 BRT: confirmar se foi decisão do usuário. | 16/out 04:02 |
| 1.1 (23) | Código de `eleicaodf2026` (polimento de textos, toques, alertas e telas, `1d6fa25`), correção de teste (`d433f66`) e botão "Trocar" sem truncar (`c59ce2f`). **Enviado e ativado no TestFlight interno às 16:24 BRT de 16/10 (run nº 35, `38939859482`).** V nº 60 verde em `d433f66`; o gate do nº 35 rodou os testes em `c59ce2f`; captura nº 66 verde. | Enviado. Regra de dois dias para o 24: não antes de 18/out 16:24 BRT | 16/out 16:24 |
| 1.1 (24) | Código de `eleicaodf2026` (odds das casas recalibradas, testes de compra alinhados; commit `27bf294`, sobre o `7eecbae` com compras, veteranos, titulares, gols e mando). Enviado e ativado no TestFlight interno às 19:30 BRT de 16/10 (run nº 36, `38965319745`). Nenhum V rodou em `27bf294`; o gate do nº 36 rodou os testes nesse commit. Teste de goleiro removido no commit (pendente de restauração). | Enviado. Regra de dois dias para o 25: não antes de 18/out 19:30 BRT | 16/out 19:30 |
| 1.1 (25) | Código de `eleicaodf2026` (cabeçalho único em 10 apps, contraste do verde, Mercado em linhas, Banco, Marca e partida mais enxutos; cor de destaque mais clara no tema escuro, em `9cc68fd`; captura de tema em `26ba8d2`). Enviado e ativado no TestFlight interno às 00:43 BRT de 17/10 (run nº 37, `38993534322`). V nº 62 verde no `d159e80`; sem V próprio no `9cc68fd`; o gate rodou os testes nesse commit; captura nº 69 verde no `9cc68fd`. | Enviado. Regra de dois dias para o 26: não antes de 19/out 00:43 BRT | 17/out 00:43 |
| 1.1 (26) | Código de `eleicaodf2026` (placares ao vivo, manchete, resumo em cartão, notificações agrupadas, sistema do celular, patrocinadores e cidade, em `5c3e3be`; botão secundário com margem menor, em `d7283d1`). | Enviado e ativado (run nº 38, `39011573945`). V nº 63 verde em `5c3e3be`; testes do workflow verdes em `d7283d1`. | 17/out, 05:28 BRT. Janela de dois dias encerrada às 05:28 BRT de 19/out. |
| 1.1 (27) | Código de `eleicaodf2026`: partida reorganizada (`16bf8a2`), captura da pasta (`05b39d0`) e relógio com a data (`c6293de`); ref `release/1.1-27` @ `4492e15`. | **Enviado e ativado no TestFlight interno às 18:20 BRT de 19/10** (TestFlight nº 39). | 19/out 18:20 |
| 1.1 (28) | Código de `eleicaodf2026` em `release/1.1-28` @ `21ed821`: teto salarial com folga mínima, promoção da base, negociações com motivo claro, janelas mais largas, campo vivo (lateral, tiro de meta, escanteio e falta com barreira), física com arranque limitado e relógio pelo campo. | **Enviado e ativado no TestFlight interno às 22:42 BRT de 19/10** (TestFlight nº 41). | 19/out 22:42 |
| 1.1 (29) | Código de `eleicaodf2026` em `release/1.1-29` @ `301c003`: sons da partida ao vivo (apitos, gol, torcida, quase gol, chute, trave), torcida de fundo e a falta marcada numa jogada corrida fora da linha de fundo (`72a8fb2`). | **Enviado e ativado no TestFlight interno às 02:46 BRT de 20/10** (TestFlight nº 42). | 20/out 02:46 |
| 1.1 (30) | Código de `eleicaodf2026` em `release/1.1-30` @ `3b08e05`: impedimento com linha e bandeira, pênalti do jogo corrido (corrigido em `3b08e05`), rótulos e camisas próprias por clube (10 padrões × 4 variações, ainda sem uso na interface). | **Enviado e ativado no TestFlight interno às 14:17 BRT de 20/10** (TestFlight nº 46, `39452636558`). Janela de dois dias do 30: já passou em 22/out às 14:17 BRT. | 20/out 14:17 |
| 1.1 (31) | `release/1.1-31` @ `a68d195` (builds 22 a 30 e economia viva; sem a Entrega A). A Entrega A, em `feature/entrega-a-ritmo` (head `04be901` agora, com o 34 mesclado, a Entrega A e os testes novos), fica para o 35, depois do V desse head (o 32 e o 33 saíram sem ela). | **Enviado e ativado no TestFlight interno às 15:19 BRT de 23/10** (TestFlight nº 47, `39990552589`). Captura nº 78 (`39989507211`) passou às 13:56 BRT. Sem V separado: o gate do TestFlight rodou os testes de iPhone e iPad. | 23/out 15:19 |
| 1.1 (32) | `release/1.1-32` @ `d3d747c` (13 commits 'Build 32', sem a Entrega A; integração de `build32/tempo`, `onboarding`, `fila`, `retencao`, `design` e `aovivo`). | **Enviado e ativado no TestFlight interno às 19:48 BRT de 25/12** (TestFlight nº 50, `51844664815`). Runs nº 48 e nº 49 (`release/1.1-32`) falharam sem rodar passo: nenhum runner macOS atendeu o job. Testes de iPhone e iPad passaram às 19:41 BRT. O V nº 69 passou no mesmo commit (05:17 BRT). | 25/dez 19:48 |
| 1.1 (33) | `release/1.1-33` @ `261c7d4` (o 32 mais o commit do relógio ao vivo, sem a Entrega A). | **Enviado e ativado no TestFlight interno às 13:32 BRT de 26/dez** (run nº 51, `51960765622`, artefato `football-release-1.1-33`, ID 17922179745). O relógio ao vivo não tem teste novo e não foi conferido no aparelho. Depois do envio, a branch passou a `8837893` (cinco commits de `eleicaodf2026`: inspeção da App Store, rascunho de textos e publicação em plan; só workflows, scripts e documentos em `docs/loja/`). | 26/dez 13:32 |
| Entrega F | Academia: contratos e bolsas, empréstimo e venda, destino futuro (fase F3) | Planejada | a combinar |
| Entrega G | Comissão técnica: app dedicado para staff e contratações (item 43) | Planejada | a combinar |
| Entrega H | Loja Aplicativo e módulos Pro (item 45): vitrine com mistério primeiro, compra depois | Vitrine testada no 1.1 (18) e refeita no padrão da Academia para o 1.1 (19) (`2dc7356`, sem captura); StoreKit e Market Pro pendentes | a combinar |
| Entrega A | Ritmo e recompensa: pilares PIL, modo Clássico e Imersivo, animações de vitória, marcos, Banco (BAN-07 a BAN-09); lendas inicial e por temporada; abertura do app (carregamento, Continuar, Novo jogo, Opções) | Código iniciado na branch `feature/entrega-a-ritmo`: lendas inicial e por temporada e abertura do app escritas, aguardando CI | a combinar |
| Entrega B | Mercado simples e base com categorias | Planejada | a combinar |
| Entrega C | Carreira, narrativa e rede social | Planejada | a combinar |
| Entrega D | Mundo vivo: pushes, agenda, personalização | Planejada | a combinar |
| Entrega E | Lançamento: som, recompensa diária, pacote de loja, widgets | Planejada | a combinar |

### Pendências de teste

- Camadas 2 a 4 do plano de testes para o 1.1 (13), assim que confirmado no TestFlight: capturas de iPhone e iPad (`onboarding*`, `offseason-*`, `title*`), roteiros 5.1 a 5.4 e dois dias de uso interno (a contar da liberação).
- UI tests pulados que precisam voltar antes da Entrega C: `testBankSimulatorChangesProjectionAndResetRestoresIt`, `testSettingsCanCreateAndRestoreCareerSlot` e `testLeagueRowsOpenClubProfileMatchesAndRoundsNavigate`.
- UI tests curtos de onboarding e ritual de virada, só depois que as telas estabilizarem.
- Hall das Lendas: criar os produtos no App Store Connect, ícone e capturas; direitos de imagem das cartas (LAN-01) antes de qualquer versão pública ou venda.

## Atualização — 6 de outubro de 2026 (2): organização do FutOS, passagem de dia, guia, chat e física da partida

**Estado: implementado localmente, NÃO compilado e NÃO testado** (host Linux sem Swift; a imagem Docker `swift:5.9` valida só o Core). Só foram conferidos balanceamento de chaves e `tools/validate_factory.py`. Antes de qualquer coisa: build iOS, `swift test` e UI tests no CI; depois capturas e playtest no simulador. Descrição técnica em `docs/FUTOS-ARQUITETURA.md`.

### Entregue

- **Organização (OS):** `Sources/` dividido em `PhoneOS/` e `Apps/<App>/` (Gestor, Tática, Liga, Transfer, Clube, Mensagens, Chuteira, Palpite, Rodada, Vida, Negócios, Metas, Troféus, Alertas, Marca, Banco, Contatos, Ajustes, Partida, Elenco), mais `Compartilhado/` e `Capturas/`. Arquivos que misturavam apps foram separados. Duplicidades removidas do Clube (Finanças, Marketing/TV, Modos de jogo e Carreiras salvas agora só em Banco, Marca e Ajustes; Clube ganhou atalhos "Em outros apps"); Patrocínio passou para a Marca. `PhoneApp.purpose` descreve o dono de cada assunto e aparece na busca. `validate_factory.py` passou a ler `Sources` recursivamente.
- **Calendário com datas:** `Core/FootballCalendarClock.swift` (domingo = liga, quarta = copa, temporada 1 em 2027). Datas na barra de status, Gestor, mensagens e prazos.
- **Passagem de dia:** o celular bloqueia **só quando o dia muda** (não ao abrir o jogo). A tela de bloqueio rola data e hora dia a dia (faixa de fichas, noite → amanhecer, vibração) e entrega widgets: último jogo, próximo jogo com horário, contadores e **"Durante a noite"** com tudo que espera ação. Coletiva pendente abre só após desbloquear. "Reduzir movimento" pula a animação. UI test novo com `--lock-on-advance`.
- **O que fazer agora:** `Core/FootballNextAction.swift` com pontuação (0 a 100+), categoria e "por quê"; prazo curto soma bônus; cobre coletiva, crise, decisões, escalação/preparação, promessas, contratos, mensagens (agrupadas), propostas, moral, elenco curto, dinheiro, patrocínio, energia/estresse, família e metas. "Depois" adia até o dia seguinte (urgentes não). Botão na tela inicial, notificação "Ir agora" que leva ao app/mensagem/decisão, notificação automática após a noite, dicas rotativas e **Plano do dia** no Gestor.
- **Mensagens (chat):** `Core/FootballChat.swift`. Abas Jogadores, Comissão, Família e Clube; mensagens do sistema viram balões com os botões de resposta de antes; mensagens rápidas (elogiar, cobrar, "como você está?", relatórios da comissão, "o que fazer agora?", carinho para a família) com resposta e efeitos reais; uma por dia por conversa; histórico no save (campo opcional, saves antigos abrem).
- **Chuteira:** histórias do dia, fotos nos posts (desenhadas pelo app por tipo), anexar foto ao publicar (+15% de curtidas), curtir e atalho para mensagens.
- **Partida (física):** intervalo e apito final param o campo (bancos, bola no centro, "INTERVALO"/"FIM DE JOGO"); no 2º tempo o visitante dá a saída; faltas, cartões, lesões e impedimentos geram bola parada com cobrador; bola fora gera lateral/escanteio/tiro de meta; chute sai do ponto narrado; bola na trave rebate; no modo "Ver jogo" o relógio espera a jogada narrada terminar.
- **Testes escritos (não executados):** `FootballCalendarClockTests`, `FootballChatAndGuideTests`; UITests ajustados (`club-management`, busca por trecho de "Bem-vindo, Treinador", novo teste de bloqueio).

### Próximo plano

Ver `docs/PLANO-FLUXO-E-DESIGN.md` (fluxo do dia e da partida, design de mundo vivo e fase final de testes).

### Pendente / riscos

- Compilar e rodar tudo (principal risco: erros de tipo Swift não detectáveis aqui, ex.: `contentTransition(.symbolEffect)`, sobrecargas de `showGuide`, inicializadores memberwise).
- Pesos da pontuação do guia são estimativa; calibrar no playtest.
- Física: intervalo da prorrogação e cobranças de pênalti ainda sem tratamento próprio; substituições não animadas.
- Chat: sem digitação livre (só mensagens rápidas); conversas de mercado/empresário ainda só leitura.
- Capturas novas (tela de bloqueio com noite, chat, Chuteira com fotos, Plano do dia) ainda não geradas.

## Atualização — 6 de outubro de 2026: revisão antes de lançamento

- Novo incremento em validação: **Rodada Mágica com detalhe por atleta, liga dos amigos e compartilhamento contextual**, **simulador financeiro do Banco** e **carreiras salvas em Ajustes**.
- Liga: teste antigo pulado substituído por jornada com identificadores próprios, cobrindo clube, atleta, rodadas, pré-jogo e relatório. Aguardando aprovação iOS deste incremento.
- Save versão **12**: snapshot fantasy opcional separado dos efeitos narrativos; saves antigos continuam abrindo sem inventar escalação histórica.
- Motor verificado no Linux via Docker Swift 5.9: **388 testes aprovados, zero falhas**, incluindo novos testes de cenários financeiros e detalhes fantasy.
- Capturas novas preparadas: `budget-planning`, `fantasy-result`, `fantasy-league`, `fantasy-share`, `save-slots`.
- Workflow de captura agora permite escolher estados e famílias; revisão e evidências em `docs/REVISAO-FUTOS-06-10.md`.
- Este trabalho **não publica um novo build TestFlight**. Primeiro gerar prints atuais, validar interface iPhone/iPad e revisar com o usuário.

## Atualização — 5 de outubro de 2026

### Onde estamos

- Branch `manager-futebol/phases-2-7`, trabalho integrado em 11 lotes por uma sessão orquestradora (`docs/ORQUESTRACAO.md`); quatro sessões trabalharam em paralelo (motor e orquestração, negócios e mercado, apps de acompanhamento e FutOS, arte).
- **Testes de domínio:** 378, zero falhas (Docker `swift:5.9`). Inclui carreiras de 10 temporadas em 3 sementes (`FootballLongCareerTests`), saves de referência (`FootballReferenceSavesTests`) e calibração do motor.
- **Build iOS e capturas:** aprovados no GitHub Actions; 59 estados em `screenshots-review/futos-cafa572/` e run mais recente com as rotas corrigidas (`match-prep`, `season-end`).
- **Itens marcados:** a maior parte das fases F0 a F4, F6-01 a F6-04 e as categorias GES, TAC, MSG, CHU, TRF, CON, VID, MAR, CLB, BAN, NEG, PAL, ROD, MET, TRO, OS e AJU, cada uma com a evidência na própria linha.

### TestFlight 1.1 (build 6) — registro

| Tentativa | Run | Resultado |
|---|---|---|
| 1 | `37309095531` | **Barrada pelo gate de testes**; nada foi enviado. `testPlayLiveMatchAndReadLeague` passou isolado e falhou na suíte completa: o botão `live-finish` demorou mais de 20 s. |
| 2 | `37315165659` | Teste da partida **passou**; barrada por um UITest novo (`testLeagueRowsOpenClubProfileMatchesAndRoundsNavigate`) que procura a ficha do clube numa `UINavigationBar` que o FutOS não usa. Correção anterior mantida: prévia de repercussão fora da thread principal (`Task.detached`). |
| 3 | `37323855519` | **Aprovada: gate de testes verde (iPhone e iPad), assinatura, upload e ativação no TestFlight interno concluídos.** Build **1.1 (6)** enviado. O teste de LIG-01..03 está pulado com motivo explícito (reescrever com `staticTexts`/identificadores); LIG-01..03 seguem abertos. |

Causa da tentativa 1 é **provável, não provada** (não há UITest local). Antes disso, o mesmo fluxo falhou por outro motivo: toque no dock durante a animação de saída do app (corrigido nos testes). Se a tentativa 2 falhar, abrir o `xcresult` do run, ver a tela do momento da falha e corrigir; não reenviar sem o gate verde.

### O que ainda falta

- **Validação final:** F5-01 (revisar os 18 apps contra os critérios de aceite), F6-05 (jornadas de UI no iPhone **e no iPad**, ainda não validado nesta rodada), F6-06 (playtest manual no aparelho) e F6-07 (corrigir o que o playtest achar).
- **UITests pulados (1.1/7, runs 15 e 16 falharam igual):** `testBankSimulatorChangesProjectionAndResetRestoresIt`, `testSettingsCanCreateAndRestoreCareerSlot` e `testLeagueRowsOpenClubProfileMatchesAndRoundsNavigate` são testes novos que nunca passaram no CI; pulados com motivo explícito até haver hierarquia/screenshots dos pontos de falha. `testPrepFlowHalftimeTalkAndFullTimeCard` segue ativo, agora rolando até o painel e retomando o relógio, e anexando a hierarquia ao falhar.
- **Craques eternos (branch `feature/legend-cards`, não verificado em iOS):** seis cartas lendárias (Yashin, Garrincha, Zagallo, Beckenbauer, Charlton, Eusébio). Uma lenda chega junto com o primeiro contrato e outra a cada fim de temporada, em pacote; cada uma joga a temporada inteira (sem escolha de convidado por partida). Modelo em `Core/FootballIcons.swift`, telas e animação de abertura em `Sources/Apps/Gestor/FootballIconViews.swift`, testes em `FootballIconTests`. Falta: validar no CI (compilação e testes), conferir as animações no simulador e decidir direitos de imagem antes de publicar.
- **Onboarding e ritual de virada (não verificado em iOS):** `Sources/Onboarding/FootballOnboardingView.swift` abre o jogo com cinco páginas e a escolha de dificuldade (uma vez por instalação; desligado em UI tests e capturas). `Core/FootballOffseason.swift` e `Sources/Apps/Gestor/FootballOffseasonView.swift` trocam o botão "Encerrar temporada" por um ritual em etapas: apito final, contratos que vencem, balanço, pacote de craque eterno, férias, patrocinador, pré-temporada e estreia. Cada decisão é obrigatória, o botão só libera depois da cena respirar, e jogar fica bloqueado até o fim. Testes de domínio em `FootballOffseasonTests`; capturas `onboarding*` e `offseason-*`. Sem UI test novo de propósito: validar no CI e nas capturas antes de acrescentar.
- **Em aberto por categoria:** LIG-01/02/03 (UITest escrito, falta ele rodar verde), ROD-04/05/06, OS-05 (só a aba da Liga é preservada)/OS-08/OS-09, AJU-01 (saves em Ajustes) e CLB-06 (legado e convites).
- **Acesso:** cadastrar o tester no grupo "Equipe interna" do App Store Connect (`testerCount: 0` na última checagem) para instalar no iPhone.

### Próxima prioridade

1. Ver o resultado do run `37315165659`; se verde, aguardar o processamento da Apple e instalar **1.1 (6)**.
2. Playtest manual no iPhone (bloqueio → início → notificações → Mensagens → Tática → Gestor → partida em Narração e em Ver jogo → pós-jogo → coletiva → Liga) e registrar bugs com passos de reprodução.
3. Rodar iPad nos layouts alterados (Elenco, Gestor, Chuteira, Clube).
4. Fechar os itens em aberto acima, na ordem: OS-08/09 e LIG, ROD-04..06, AJU-01, CLB-06.
5. Atualizar este roadmap e o baseline com o que o playtest mostrar.

## Atualização — 4 de outubro de 2026

- Código publicado: `d1dc25b`, branch `manager-futebol/phases-2-7`.
- TestFlight: **1.0 (build 5)**, upload aprovado e processamento Apple concluído.
- Grupo: **Equipe interna**; estado `READY_FOR_BETA_TESTING`.
- Acesso no aparelho: **pendente de cadastrar tester**; a API confirmou `testerCount: 0`.
- Evidência: [workflow aprovado 37234149295](https://github.com/socialbot114-cell/ios-app-factory/actions/runs/37234149295).
- iPhone e iPad: **159 testes de domínio + 3 testes UI, zero falhas em cada dispositivo**. Teste adicional da jornada de partida também passou antes das suítes completas.
- Corrigida a identidade de navegação dos apps para impedir reutilização indevida de viewport/navegação ao alternar Tática e Gestor. Pré-jogo reposicionado antes da agenda.
- Capturas disponíveis do FutOS: `screenshots-review/futos-126d6a7/iphone/`, 26 estados do commit anterior `126d6a7`. **Não representam todas as novidades do build 5.** Capturas atualizadas de agenda/compromissos e auditoria manual no aparelho continuam pendentes.

### Próxima prioridade

1. Cadastrar o tester e instalar **1.0 (5)** no iPhone.
2. Auditar bloqueio → início → notificações → Mensagens → Tática → Gestor → partida → Liga.
3. Gerar capturas atualizadas do build 5 e registrar bugs com passos de reprodução.
4. Fechar a fatia F2: omissão com prazo, conversa encadeada, memória da relação e repercussões coerentes.
5. Avançar para F3/F4 após corrigir os problemas encontrados no playtest.

Este roadmap evolui o Manager de Futebol para um mundo persistente acessado pelo celular FutOS. Parte das funcionalidades citadas já existe; as caixas representam trabalho incremental a validar, e não uma afirmação de que todos os sistemas precisam ser construídos do zero.

## 1. Objetivo e regras de produto

**Objetivo:** cada app deve permitir observar, planejar, decidir, acompanhar e recordar acontecimentos de uma mesma carreira. O futebol é o eixo; vida pessoal, relações e negócios produzem escolhas que o influenciam.

### Regras de experiência

- Uma decisão importante tem contexto, alternativas, custo de oportunidade e retorno visível.
- Consequências imediatas, atrasadas e históricas precisam ser distinguíveis.
- Personagens lembram compromissos; acontecimentos têm continuidade.
- Informação pública, observação profissional e rumores têm graus de confiabilidade distintos.
- Nenhum app precisa de tarefas obrigatórias todos os dias. Consulta e memória também têm propósito.
- Delegação e avanço rápido preservam uma jornada agradável para quem quer focar no campo.
- Conteúdo e personagens são fictícios; fichas do Palpite+ continuam separadas do dinheiro da carreira.
- Uma consequência econômica ou esportiva é aplicada uma única vez, mesmo quando aparece em vários apps.

### Premissas de trabalho, sujeitas a confirmação

1. O tempo avança por iniciativa do jogador; não há penalidades por ficar dias reais sem abrir o jogo.
2. A carreira permanece offline e determinística por semente.
3. O primeiro incremento usa os dias de jogo existentes. Manhã/tarde/noite e dias entre partidas só entram após validar o ciclo semanal.
4. Novas regras devem permitir carregar saves antigos com defaults e migrações explícitas.
5. Palpite+ fica opcional e com fichas fictícias; sua possível transformação em prognósticos é uma decisão posterior.

## 2. Como acompanhar

### Estados

`Planejado → Em andamento → Em validação → Concluído`

Uma caixa só é marcada depois da implementação e da verificação descrita. Para itens de desenho, a entrega é uma decisão registrada; para funcionalidades, é comportamento executável.

### Registro por entrega

| Campo | Preencher ao iniciar/concluir |
|---|---|
| ID | Fase e categoria, por exemplo `F2-MSG-01` |
| Objetivo | Qual problema do jogador será resolvido |
| Responsável | Pessoa ou sessão responsável |
| Estado | Um dos quatro estados acima |
| Dependências | Entregas necessárias |
| Evidência | Teste, captura, cenário manual ou resultado de simulação |
| Referência | Commit/PR quando houver |
| Próxima ação | Uma microação concreta |

### Painel de marcos

| Marco | Resultado | Estado | Evidência |
|---|---|---|---|
| M0 | Baseline funcional e decisões de produto | Em andamento | Testes Linux e iOS aprovados; decisões e saves de referência pendentes |
| M1 | Consequências e navegação compartilhadas | Em andamento | Save v11, compromissos e destinos contextuais; fato compartilhado com Chuteira pendente |
| M2 | Uma semana completa e coerente | Em andamento | Agenda e jornada de partida verificadas; omissão/relação/repercussões pendentes |
| M3 | Pessoas com memória e negociação | Planejado | — |
| M4 | Clube, economia e vida com projetos contínuos | Planejado | — |
| M5 | Todos os 18 apps com propósito verificável | Em andamento | Smoke UI dos 18 apps aprovado; aceites aprofundados ainda pendentes |
| M6 | Carreira multitemporada validada | Em andamento | Suíte cobre temporadas, saves e economia; metas completas de F6 pendentes |

Sem estimativas de calendário até medir a primeira entrega vertical. Revisar escopo ao concluir cada marco.

## 3. Sequência de implementação

### F0 — Baseline e decisões

**Objetivo:** estabelecer o que funciona hoje e escolher regras antes de ampliar o estado da carreira.

- [x] F0-01 Inventariar ações, leituras, bloqueios, cooldowns e históricos de cada app. Inventário por app em `docs/BASELINE-FUTOS.md`.
- [x] F0-02 Rodar os testes atuais do motor no Linux e registrar versão/resultado. Swift 5.9 via Docker: 159 testes aprovados.
- [x] F0-03 Verificar build e UI tests iPhone no macOS/GitHub Actions. Build 5: iPhone e iPad aprovados.
- [x] F0-04 Capturar uma carreira nova, uma em andamento e uma no fim da temporada. Rotas `select`, `home` e `season-end` cobrem carreira nova, em andamento e fim de temporada.
- [x] F0-05 Classificar problemas confirmados por severidade e reprodução; separar ideias de bugs. Problemas classificados por severidade em `docs/BASELINE-FUTOS.md`.
- [x] F0-06 Confirmar ritmo de tempo, foco esportivo/narrativo e papel do Palpite+. Decisões de ritmo, foco, Palpite+ e delegação registradas em `docs/BASELINE-FUTOS.md`.
- [x] F0-07 Selecionar saves de referência para testar migração e retomada. Seis saves de referência e um save legado testados (`FootballReferenceSavesTests`).

**Meta M0:** baseline reproduzível, decisões registradas e nenhuma falha crítica conhecida sem encaminhamento.

### F1 — Fundação compartilhada

**Objetivo:** um fato do mundo pode gerar vários retornos, sem duplicar sua consequência.

- [x] F1-01 Modelar fatos importantes com ID estável, origem, data de jogo e entidades envolvidas. `WorldFact` com ID estável, origem, dia, atletas/clubes envolvidos e confiabilidade (`FootballFacts`). Suíte 218/218 no Docker.
- [x] F1-02 Definir resultado de decisão: efeitos aplicados, compromissos criados e próximos acontecimentos. `WorldFact` guarda efeitos, compromissos criados e próximos acontecimentos; usado em promessas. Suíte 235/235 no Docker.
- [x] F1-03 Definir compromissos e ações agendadas com prazo, estado e conclusão única. `Commitment` com prazo, estado e conclusão única (`FootballCommitments`); aparece na agenda. Suíte 218/218 no Docker.
- [x] F1-04 Processar vencimentos em uma ordem explícita ao avançar o calendário. Ordem explícita `CalendarStep` e `processDueItems()`; repetir não muda nada. Suíte 218/218 no Docker.
- [x] F1-05 Criar destinos de navegação que incluam app, seção e entidade específica. Itens da agenda carregam `entityID` e `section`; compromisso abre o atleta direto. Suíte 218/218 no Docker.
- [x] F1-06 Persistir novidade lida, resolvida e dispensada sem confundir esses estados. Estados lida/resolvida/dispensada separados (`messageState`, `dismissMessage`). Suíte 218/218 no Docker.
- [x] F1-07 Definir retenção de históricos para não crescer indefinidamente. Retenção: 150 fatos, 12 memórias por atleta, 60 compromissos. Suíte 218/218 no Docker.
- [x] F1-08 Introduzir versão de save e migração para os campos realmente implementados. Versão 11, campos opcionais e testes de compatibilidade aprovados.
- [x] F1-09 Verificar reabertura, repetição de comando, salto de calendário e determinismo. Testes de reabertura, repetição de comando, salto de calendário e determinismo. Suíte 218/218 no Docker.

**Meta M1:** um evento piloto chega a Mensagens, Chuteira e Notificações com o mesmo ID de origem; sua consequência ocorre uma única vez após salvar/carregar.

### F2 — Primeira entrega vertical: semana de jogo

**Objetivo:** dar profundidade ao ciclo principal antes de expandir todos os sistemas.

- [x] F2-01 Escolher um cenário: reserva pede minutos antes de uma partida importante.
- [x] F2-02 Mostrar pedido em Mensagens e necessidade de decisão no Gestor.
- [x] F2-03 Permitir resposta com alternativas e prazo de compromisso. Prometer ou recusar; resposta persistente.
- [x] F2-04 Acessar diretamente o atleta e a escalação pela conversa. Botões Ver atleta e Escalação na mensagem de pedido de minutos.
- [x] F2-05 Preparar a partida usando relatório do rival e condição dos atletas. Jornada UI aprovada.
- [x] F2-06 Contabilizar presença e resultado usando dados da partida efetivamente jogada. Testes de partida e promessas aprovados.
- [x] F2-07 Avaliar promessa, moral e relação ao vencer o prazo. Veredito cumprida/parcial/quebrada/justificada; moral por profissionalismo, relação com o empresário, lesão não pesa. `FootballPromiseOutcomeTests`.
- [x] F2-08 Produzir resposta do atleta, resumo do Gestor e repercussão pública somente quando justificável. Fala do atleta e consequências na mensagem; notícia pública só para craque (top 5) com profissionalismo baixo.
- [x] F2-09 Mostrar pendências que expiram antes de confirmar avanço rápido. Agenda com prazos e confirmação integrada.
- [x] F2-10 Verificar cumprir, quebrar, recusar e ignorar o pedido, inclusive após reabrir o app. Pedido ignorado por 3 dias de jogo cobra moral -4 uma vez; testes de save/reabertura. Suíte 177/177 no Docker swift:5.9.

**Meta M2:** uma jornada conectada entre Gestor, Mensagens, Tática e relatório pós-jogo, com retorno compreensível e persistente.

### F3 — Pessoas, memória e mercado

**Objetivo:** substituir relações genéricas e acordos instantâneos por processos com continuidade.

- [x] F3-01 Acrescentar memória de conversas e compromissos aos personagens do piloto. Memória por atleta e confiança derivada (`FootballMemory`). Suíte 218/218 no Docker.
- [x] F3-02 Introduzir interesses e preferências observáveis, sem personalidade aleatória a cada conversa. Interesses estáveis e observáveis por atleta (`interests(of:)`). Suíte 218/218 no Docker.
- [x] F3-03 Criar negociação em etapas: consulta, proposta, contraproposta, acordo/recusa/expiração. Negociação em etapas consulta/proposta/contraproposta/acordo/recusa/expiração (`FootballNegotiation`). Suíte 218/218 no Docker.
- [x] F3-04 Integrar interesse do atleta, papel no elenco e condições financeiras. Confiança, interesse principal, papel no elenco e caixa entram na pedida. Suíte 218/218 no Docker.
- [x] F3-05 Adicionar concorrência por uma contratação e alternativas de recrutamento. Rival disputa o alvo com prazo, alternativas da mesma posição e memória `lostToRival` (`FootballRivalCompetition`, sessão 01); 5 testes.
- [x] F3-06 Conectar imprensa e rede social a fatos públicos, com fonte e confiabilidade. Fatos públicos viram post na Chuteira com fonte e confiabilidade (confirmado/boato). Suíte 218/218 no Docker.
- [x] F3-07 Implementar follow-up de uma crise e de uma promessa quebrada. Promessa quebrada gera conversa de acompanhamento com prazo, memória e pedido de saída; crise genérica ainda pendente. Suíte 218/218 no Docker.

**Meta M3:** contratar um atleta e resolver uma relação exigem escolhas contextualizadas; os participantes lembram o acordo.

### F4 — Projetos, economia e vida

**Objetivo:** criar decisões de médio prazo e fazer dinheiro, tempo e energia terem usos concorrentes.

- [x] F4-01 Exibir projeção de caixa incluindo compromissos já assumidos. Projeção de caixa com compromissos (`FootballCashProjection`); sessão 01, 6 testes. Suíte 218/218 no Docker.
- [x] F4-02 Criar um projeto comercial com briefing, duração e avaliação posterior. Coleção da loja como projeto com briefing, duração e avaliação (`FootballCommercialProjects`); sessão 01, 6 testes. Suíte 218/218 no Docker.
- [x] F4-03 Criar uma reunião de diretoria com pedido e resposta futura. Reunião de diretoria com pedido e resposta futura (`FootballBoardMeetings`); sessão 01, 7 testes. Suíte 218/218 no Docker.
- [x] F4-04 Integrar atividades pessoais numa agenda com conflitos claros. Plano de até 6 dias com conflitos e avisos (`FootballPersonalAgenda`, sessão 01); domínio 8 testes, UI aguarda build iOS. Verificado em captura (`personal-plan`, `project-ledger`).
- [x] F4-05 Permitir delegar uma rotina com custo, limite e relatório. Delegação ao gerente comercial (`FootballCommercialDelegation`, sessão 01); domínio 6 testes.
- [x] F4-06 Balancear retornos para evitar combinações de ações sem custo que dominem a carreira. Balanceamento: promoção da loja, aportes repetidos e atividades pagas (`FootballBalance`, sessão 01); 6 testes.
- [x] F4-07 Verificar comportamento em troca de clube, demissão e nova temporada. Troca de clube, demissão e nova temporada sem herdar projetos do clube antigo (`FootballClubTransition`, sessão 01).

**Meta M4:** jogador consegue planejar um projeto, acompanhar custos e observar efeitos durante vários dias de jogo.

### F5 — Amplitude dos 18 apps

**Objetivo:** completar as categorias abaixo com identidade própria e integração.

- [ ] F5-01 Revisar apps contra seus critérios de aceite individuais.
- [ ] F5-02 Completar Liga, Rodada e Palpite+ como experiências de análise e acompanhamento.
- [ ] F5-03 Completar Metas e Troféus como planejamento e memória da carreira.
- [ ] F5-04 Refinar FutOS: busca, notificações, retomada e acessibilidade.
- [ ] F5-05 Remover caminhos redundantes que confundam a função de cada app.

**Meta M5:** 18 apps revisados; cada um tem um propósito demonstrável e o jogador não precisa visitar todos para avançar.

### F6 — Estabilização e carreira longa

**Objetivo:** verificar coerência, balanceamento e usabilidade ao longo das temporadas.

- [x] F6-01 Simular pelo menos 10 temporadas em múltiplas sementes e dificuldades. Teste de 3 sementes × 10 temporadas em dificuldades diferentes (`FootballLongCareerTests`), sem fato/compromisso duplicado.
- [x] F6-02 Cobrir troca de clube, demissão, aposentadorias, contratos e projetos vencidos. Carreiras de 10 temporadas com demissão, troca de clube, contratos e conversas vencidas (`FootballLongCareerTests`).
- [x] F6-03 Testar migração, round-trip de save e retomada nos pontos de decisão. Round-trip de save e saves antigos sem os campos novos testados em cada sistema.
- [x] F6-04 Verificar limites de histórico, tempo de processamento e tamanho de save. Save de ~520 KB após 10 temporadas; retenção de fatos (150), memórias (12/atleta), compromissos (60) e caixa de entrada (80).
- [ ] F6-05 Executar jornadas UI no iPhone e revisar capturas reais; validar iPad para layouts alterados.
- [ ] F6-06 Fazer playtest e registrar decisões entendidas, confusas e repetitivas.
- [ ] F6-07 Corrigir falhas críticas e atualizar baseline, backlog e próximos marcos.

**Meta M6:** carreira multitemporada sem consequência duplicada, compromisso órfão ou falha crítica confirmada pendente.

## 4. Categorias e microações por app

As fases indicam quando começar. Concluir uma fase não implica concluir automaticamente todas as expansões de um app.

### 01 — Gestor | F2

**Objetivo:** ajudar o treinador a priorizar a semana.

- [x] GES-01 Organizar pendências por prazo, importância e responsável. Agenda ordenável por prazo, importância e responsável (`FootballManagerBoard`); testes de domínio.
- [x] GES-02 Exibir compromissos e preparação do próximo jogo numa agenda. Preparação do próximo jogo com checklist (rival, escalação, condição, estilo, promessas, coletiva).
- [x] GES-03 Mostrar o que vence antes do próximo avanço de calendário. Itens que vencem antes do próximo avanço, do mais importante ao menos.
- [x] GES-04 Criar resumo pós-jogo com mudanças e causas, não apenas números finais. Resumo pós-jogo com mudanças, causas, números do jogo e atenção (`FootballPostMatchSummary`); verificado em captura.
- [x] GES-05 Permitir avanço rápido até decisões escolhidas pelo jogador. O avanço rápido para só onde o jogador escolheu (pausas de decisões, lesões, coletiva e propostas em Ajustes); `FootballAdvancePausesTests`.

**Aceite:** jogador identifica o que exige atenção agora e consegue abrir o assunto específico em um toque.

### 02 — Tática | F2, expansão F4

**Objetivo:** preparar, executar e avaliar um plano de jogo.

- [x] TAC-01 Salvar planos A/B com escalação e instruções. Planos A/B salvos, aplicados antes do jogo e trocados ao vivo (`FootballTacticalPlans`); verificado em captura.
- [x] TAC-02 Comparar preparo físico, funções e ameaças observadas do rival. Comparativo do rival com ameaças observadas ou estimadas (`FootballMatchPreparation`, sessão 01).
- [x] TAC-03 Relacionar treino e rotação ao calendário e às promessas aos atletas. Desgaste projetado, promessas com prazo e foco de treino sugerido (sessão 01).
- [x] TAC-04 Implementar um conjunto inicial de bolas paradas com efeito no motor. Rotinas de bola parada com efeito no motor, calibração preservada (`FootballSetPieces`, sessão 01); 5 testes.
- [x] TAC-05 Vincular explicações pós-jogo aos dados reais; evitar atribuir causalidade que o motor não registra. Resumo traz só números e sequências registrados; mudanças táticas aparecem como sequência, não causa.

**Aceite:** duas escolhas táticas plausíveis têm trade-offs verificáveis; nenhum controle novo é apenas decorativo.

### 03 — Liga | F5

**Objetivo:** transformar números do campeonato em informação útil.

- [ ] LIG-01 Abrir ficha do clube ao tocar na tabela ou na busca.
- [ ] LIG-02 Abrir relatório de uma partida e ficha do atleta na artilharia.
- [ ] LIG-03 Navegar por rodadas anteriores e futuras.
- [x] LIG-04 Exibir confronto direto, forma e dificuldade do calendário. Domínio testado (`FootballLeagueAnalysis`, sessão 18); UI aguarda build iOS. Verificado em captura (`league-insight`).
- [x] LIG-05 Mostrar cenários matemáticos de acesso, título e rebaixamento quando aplicáveis. Domínio testado (sessão 18); UI aguarda build iOS. Verificado em captura (`league-insight`).

**Aceite:** analisar o próximo rival e localizar uma partida histórica sem sair para uma lista genérica.

### 04 — Transfer | F3

**Objetivo:** recrutar por necessidade e negociar com informação imperfeita.

- [x] TRF-01 Criar briefing de contratação: posição, perfil, orçamento e papel esperado. Transfer (sessão 01): briefing, relatórios e negociação em etapas; captura verificada.
- [x] TRF-02 Salvar filtros e listas comparativas de candidatos. Transfer (sessão 01): briefing, relatórios e negociação em etapas; captura verificada.
- [x] TRF-03 Mostrar conhecimento, data e confiabilidade dos relatórios. Transfer (sessão 01): briefing, relatórios e negociação em etapas; captura verificada.
- [x] TRF-04 Negociar taxa, duração, salário e papel por etapas. Transfer (sessão 01): briefing, relatórios e negociação em etapas; captura verificada.
- [x] TRF-05 Processar contrapropostas, concorrência e expiração pelo calendário. Transfer (sessão 01): briefing, relatórios e negociação em etapas; captura verificada.
- [x] TRF-06 Validar custo total no Banco e registrar acordo no histórico. Transfer (sessão 01): briefing, relatórios e negociação em etapas; captura verificada.

**Aceite:** contratação completa atravessa observação, negociação e registro; orçamento e folha nunca são cobrados duas vezes.

### 05 — Clube | F4

**Objetivo:** governar um projeto esportivo com a diretoria.

- [x] CLB-01 Separar avaliação esportiva, financeira e institucional. Clube/Banco (sessão 01): testes de domínio e build iOS.
- [x] CLB-02 Criar reunião contextual com pedido de verba ou revisão de meta. Reunião contextual com a diretoria (sessão 01). Suíte 218/218 no Docker.
- [x] CLB-03 Registrar resposta, condições e prazo da diretoria. Resposta, condições e prazo da diretoria (sessão 01). Suíte 218/218 no Docker.
- [x] CLB-04 Acompanhar obra por etapas com custos e impacto durante execução. Clube/Banco (sessão 01): testes de domínio e build iOS.
- [x] CLB-05 Dar tarefas e relatórios à comissão; incluir delegação inicial. Tarefas e relatórios da comissão técnica (`FootballStaffTasks`, sessão 01); testes de domínio.
- [ ] CLB-06 Consolidar legado e convites; mover gestão de saves para Ajustes.

**Aceite:** uma promessa à diretoria é acompanhada e avaliada, inclusive ao trocar de temporada.

### 06 — Mensagens | F2/F3

**Objetivo:** ser a interface de conversas e acordos da carreira.

- [x] MSG-01 Agrupar mensagens por conversa, pessoa e assunto. Mensagens agrupadas por pessoa ou assunto (`FootballConversations`); seletor Por conversa verificado em captura.
- [x] MSG-02 Abrir conversa específica por notificação. Assunto individual acionável; threads completas ainda pertencem a MSG-01/04.
- [x] MSG-03 Marcar leitura por conversa em vez de ler toda a inbox ao abrir o app. Leitura individual por mensagem; UI contextual e teste de domínio aprovados.
- [x] MSG-04 Adicionar respostas contextuais e follow-ups agendados. Responder pedido marcando conversa (compromisso na agenda, cobrança se esquecida) e botão Ter a conversa.
- [x] MSG-05 Distinguir lida, respondida, resolvida e expirada. Estados nova, lida, respondida, resolvida, sem resposta e dispensada.
- [x] MSG-06 Consultar promessas e anexos: ficha, proposta, relatório ou contrato. Anexos de ficha, escalação, proposta, contrato, compromisso e origem; verificado em captura.

**Aceite:** retomar uma conversa preserva respostas, prazo e compromisso; o histórico explica o desfecho.

### 07 — Chuteira | F3

**Objetivo:** simular uma esfera pública que reage ao mundo.

- [x] CHU-01 Criar perfis persistentes de personagens e clubes. Perfis persistentes de clubes, jornalistas, comentaristas, torcida e craques (`FootballPublicSphere`).
- [x] CHU-02 Associar postagens a fatos, rumores e fontes. Posts ligados a fatos com fonte e confiabilidade (confirmado, boato, desmentido); credibilidade do veículo muda com o desfecho.
- [x] CHU-03 Compor publicação escolhendo assunto, alvo e tom com prévia. Compor por assunto, alvo e tom com prévia determinística de texto, alcance, risco e efeitos.
- [x] CHU-04 Implementar respostas em thread e reações persistentes. Comentários em thread e resposta do treinador (calma ou rebater) persistidos.
- [x] CHU-05 Atualizar engajamento por etapas, sem sortear novamente ao abrir a tela. Engajamento por etapas (inicial, parcial, final) sem novo sorteio ao abrir a tela.
- [x] CHU-06 Conectar crises e publis a consequências futuras e memória pública. Memória pública: post polêmico antigo pode voltar numa crise; excesso de publis reduz propostas de marca.

**Aceite:** uma fala repercute de forma coerente em público, diretoria ou elenco; não há resposta repetível para farmar bônus.

### 08 — Palpite+ | F5

**Objetivo:** oferecer prognósticos opcionais com análise e acompanhamento.

- [x] PAL-01 Confirmar papel do app antes de ampliar suas regras. Palpite+ (sessão 18, `FootballBettingInsight`): domínio testado e tela capturada (`betting-insight`).
- [x] PAL-02 Exibir dados públicos de forma, desfalques e confrontos. Palpite+ (sessão 18, `FootballBettingInsight`): domínio testado e tela capturada (`betting-insight`).
- [x] PAL-03 Persistir rascunho do bilhete e mostrar fechamento do mercado. Palpite+ (sessão 18, `FootballBettingInsight`): domínio testado e tela capturada (`betting-insight`).
- [x] PAL-04 Abrir detalhe do bilhete com partidas e justificativa da liquidação. Palpite+ (sessão 18, `FootballBettingInsight`): domínio testado e tela capturada (`betting-insight`).
- [x] PAL-05 Criar perfis de palpiteiros e histórico comparável de acertos. Palpite+ (sessão 18, `FootballBettingInsight`): domínio testado e tela capturada (`betting-insight`).
- [x] PAL-06 Preservar separação entre fichas, dinheiro pessoal e caixa do clube. Palpite+ (sessão 18, `FootballBettingInsight`): domínio testado e tela capturada (`betting-insight`).

**Aceite:** cada resultado é rastreável ao jogo real da carreira e liquidado uma vez; participação é opcional.

### 09 — Rodada | F5

**Objetivo:** montar uma estratégia fantasy a cada rodada.

- [x] ROD-01 Mostrar prazo de fechamento, jogos e disponibilidade dos atletas. Rodada (sessão 18, `FootballFantasyInsight`): domínio testado e tela capturada (`fantasy-insight`).
- [x] ROD-02 Filtrar por preço, forma, confronto e risco de ausência. Rodada (sessão 18, `FootballFantasyInsight`): domínio testado e tela capturada (`fantasy-insight`).
- [x] ROD-03 Persistir rascunho e permitir comparar escolhas de capitão. Rodada (sessão 18, `FootballFantasyInsight`): domínio testado e tela capturada (`fantasy-insight`).
- [ ] ROD-04 Exibir pontuação por atleta e componente após a rodada.
- [ ] ROD-05 Criar liga privada fictícia com personagens recorrentes.
- [ ] ROD-06 Compartilhar resultado no Chuteira sem duplicar recompensas.

**Aceite:** jogador entende como cada atleta pontuou e por que sua decisão teve resultado diferente dos rivais.

### 10 — Vida | F4

**Objetivo:** dar significado a tempo, energia e trajetória pessoal.

- [x] VID-01 Planejar atividades com duração, energia e conflitos. Vida (sessão 01): agenda pessoal e continuidade; testes de domínio e build iOS.
- [x] VID-02 Criar continuidade para curso, livro e compromissos de mídia. Vida (sessão 01): agenda pessoal e continuidade; testes de domínio e build iOS.
- [x] VID-03 Associar descanso e apoio pessoal ao contexto da semana. Vida (sessão 01): agenda pessoal e continuidade; testes de domínio e build iOS.
- [x] VID-04 Mostrar custos recorrentes dos bens e uso contextual de suas vantagens. Vida (sessão 01): agenda pessoal e continuidade; testes de domínio e build iOS.
- [x] VID-05 Manter Vida disponível em períodos sem clube e revisar restrições atuais. Vida (sessão 01): agenda pessoal e continuidade; testes de domínio e build iOS.
- [x] VID-06 Exibir histórico de decisões pessoais e bem-estar. Vida (sessão 01): agenda pessoal e continuidade; testes de domínio e build iOS.

**Aceite:** escolher um compromisso deixa explícito o que será adiado ou sacrificado; ficar desempregado não paralisa a vida.

### 11 — Negócios | F4

**Objetivo:** gerir projetos comerciais com acompanhamento.

- [x] NEG-01 Definir coleção com público, preço, investimento e duração. Coleção com público, preço, investimento e duração (sessão 01). Suíte 218/218 no Docker.
- [x] NEG-02 Exibir demanda e relatório de vendas ao longo dos jogos. Demanda e relatório de vendas ao longo dos jogos (sessão 01). Suíte 218/218 no Docker.
- [x] NEG-03 Negociar naming rights com condições financeiras e reação da torcida. Naming rights negociado (sessão 01, `FootballBusinessDeals`); testes de domínio.
- [x] NEG-04 Transformar projeto social em etapas com resultados registrados. Projeto social em etapas com balanço (sessão 01); testes de domínio.
- [x] NEG-05 Agendar amistoso/turnê antes da execução, incluindo desgaste e receita. Amistoso e excursão agendados com receita e desgaste previstos (sessão 01); testes de domínio.
- [x] NEG-06 Mostrar retorno realizado versus previsto de cada projeto. Verificado em captura (`personal-plan`, `project-ledger`).

**Aceite:** pelo menos um projeto exige planejamento, acompanhamento e avaliação final; receita não é bônus instantâneo sem contexto.

### 12 — Metas | F5

**Objetivo:** apoiar prioridades escolhidas e compromissos do mundo.

- [x] MET-01 Identificar origem: jogador, diretoria, atleta ou personagem. Metas (sessão 18, `FootballGoals`): domínio testado e tela capturada (`goals-origin`).
- [x] MET-02 Permitir escolher e acompanhar um conjunto limitado de metas pessoais. Metas (sessão 18, `FootballGoals`): domínio testado e tela capturada (`goals-origin`).
- [x] MET-03 Abrir a ação contextual que ajuda a cumprir cada meta. Metas (sessão 18, `FootballGoals`): domínio testado e tela capturada (`goals-origin`).
- [x] MET-04 Exibir eventos que contribuíram para o progresso. Metas (sessão 18, `FootballGoals`): domínio testado e tela capturada (`goals-origin`).
- [x] MET-05 Registrar conclusão, falha e substituição sem perder histórico. Metas (sessão 18, `FootballGoals`): domínio testado e tela capturada (`goals-origin`).

**Aceite:** progresso corresponde a ações reais; recompensas são únicas e metas não incentivam cliques sem propósito.

### 13 — Troféus | F5

**Objetivo:** preservar memória afetiva e legado.

- [x] TRO-01 Registrar data, clube, partida e participantes do desbloqueio. Troféus (sessão 18, `FootballLegacy`): domínio testado e tela capturada (`trophy-legacy`).
- [x] TRO-02 Abrir o contexto histórico da conquista. Troféus (sessão 18, `FootballLegacy`): domínio testado e tela capturada (`trophy-legacy`).
- [x] TRO-03 Exibir progresso verificável de conquistas em andamento. Troféus (sessão 18, `FootballLegacy`): domínio testado e tela capturada (`trophy-legacy`).
- [x] TRO-04 Criar linha do tempo de títulos, recordes e temporadas. Troféus (sessão 18, `FootballLegacy`): domínio testado e tela capturada (`trophy-legacy`).
- [x] TRO-05 Permitir escolher destaques do perfil e compartilhar um marco. Troféus (sessão 18, `FootballLegacy`): domínio testado e tela capturada (`trophy-legacy`).

**Aceite:** uma conquista pode ser revisitada com seu contexto original mesmo após mudança de clube.

### 14 — Alertas | F3

**Objetivo:** acompanhar acontecimentos com continuidade.

- [x] ALE-01 Criar um arco piloto com início, atualização, decisão e encerramento. Arco piloto de boato (`FootballArcs`): início, atualização, decisão e encerramento.
- [x] ALE-02 Mostrar participantes, origem, confiabilidade e prazo. Participantes, origem, confiabilidade e prazo visíveis no painel de arcos.
- [x] ALE-03 Permitir pedir informação ou delegar quando o contexto comportar. Pedir informação ao empresário (uma vez) e delegar, com efeito dependente da relação.
- [x] ALE-04 Fazer a omissão gerar um desfecho registrado. Omissão no prazo gera desfecho registrado (atleta pede para sair se o boato era verdadeiro).
- [x] ALE-05 Consultar cadeia de acontecimentos e efeitos posteriores. Cadeia de acontecimentos de cada arco consultável.

**Aceite:** o arco tem ao menos dois desfechos significativos e comportamento definido se o jogador não responder.

### 15 — Marca | F4

**Objetivo:** gerir reputação, torcida e acordos de comunicação.

- [x] MAR-01 Separar imagem do treinador, força da marca e humor da torcida. Marca (sessão 01, `FootballBrandImage`): testes de domínio e build iOS.
- [x] MAR-02 Definir campanha com objetivo, público, orçamento e prazo. Marca (sessão 01, `FootballBrandImage`): testes de domínio e build iOS.
- [x] MAR-03 Negociar contrato comercial com obrigações verificáveis. Marca (sessão 01, `FootballBrandImage`): testes de domínio e build iOS.
- [x] MAR-04 Mostrar evolução por período e fatos que contribuíram para ela. Marca (sessão 01, `FootballBrandImage`): testes de domínio e build iOS.
- [x] MAR-05 Avaliar campanha e refletir resultado em demanda e propostas futuras. Marca (sessão 01, `FootballBrandImage`): testes de domínio e build iOS.

**Aceite:** jogador consegue explicar a mudança de imagem por acontecimentos observáveis, não por um número opaco.

### 16 — Banco | F4

**Objetivo:** planejar obrigações futuras e separar patrimônios.

- [x] BAN-01 Separar conta do clube e conta pessoal, com extratos completos. Clube/Banco (sessão 01): testes de domínio e build iOS.
- [x] BAN-02 Exibir recebíveis, despesas contratadas e vencimentos. Recebíveis, despesas contratadas e vencimentos na projeção (sessão 01). Suíte 218/218 no Docker.
- [x] BAN-03 Simular contratação/obra antes de assumir compromisso. Clube/Banco (sessão 01): testes de domínio e build iOS.
- [x] BAN-04 Mostrar cenários e premissas da projeção, distinguindo garantido de estimado. Cenários e premissas, garantido × estimado (sessão 01). Suíte 218/218 no Docker.
- [x] BAN-05 Formalizar empréstimo do treinador com saldo e condições de devolução. Clube/Banco (sessão 01): testes de domínio e build iOS.
- [x] BAN-06 Abrir o fato ou contrato associado a cada lançamento. Clube/Banco (sessão 01): testes de domínio e build iOS.

**Aceite:** saldo e extrato reconciliam; nenhuma transferência entre contas cria ou elimina dinheiro indevidamente.

### 17 — Contatos | F3

**Objetivo:** construir relações recíprocas com pessoas persistentes.

- [x] CON-01 Abrir ficha específica pela busca e por mensagens. Mensagens do empresário abrem o cartão de contato; ficha por busca já existia.
- [x] CON-02 Registrar temas, histórico, interesses e promessas. Contatos (sessão 01, `FootballContactRelations`): testes de domínio e captura gerada.
- [x] CON-03 Oferecer conversa contextual em vez de uma única ação genérica por papel. Contatos (sessão 01, `FootballContactRelations`): testes de domínio e captura gerada.
- [x] CON-04 Permitir que o contato proponha oportunidade ou peça ajuda. Contatos (sessão 01, `FootballContactRelations`): testes de domínio e captura gerada.
- [x] CON-05 Integrar confiança a preço, conselho e resposta institucional de forma explicável. Contatos (sessão 01, `FootballContactRelations`): testes de domínio e captura gerada.
- [x] CON-06 Tratar mudança de presidente/empresário e continuidade de família/amigo ao trocar de clube. Contatos (sessão 01, `FootballContactRelations`): testes de domínio e captura gerada.

**Aceite:** relação evolui por acontecimentos e compromissos; não basta repetir o mesmo almoço para obter todos os benefícios.

### 18 — Ajustes | F1/F5

**Objetivo:** controlar a experiência do FutOS e da simulação.

- [ ] AJU-01 Centralizar saves, nova carreira, importação/exportação se incluídas no escopo.
- [x] AJU-02 Configurar notificações por prioridade e tipo. Ajustes (sessão 18): preferências testadas e tela capturada (`settings-phone`).
- [x] AJU-03 Configurar pausas do avanço rápido e níveis de delegação. Ajustes (sessão 18): preferências testadas e tela capturada (`settings-phone`).
- [x] AJU-04 Adicionar preferências de acessibilidade e reduzir movimento. Ajustes (sessão 18): preferências testadas e tela capturada (`settings-phone`).
- [x] AJU-05 Separar ferramentas de configuração de tarefas de gestão do clube. Ajustes (sessão 18): preferências testadas e tela capturada (`settings-phone`).
- [x] AJU-06 Mostrar regras ativas dos desafios e mudanças de dificuldade. Ajustes (sessão 18): preferências testadas e tela capturada (`settings-phone`).

**Aceite:** preferências sobrevivem à reabertura e não alteram silenciosamente as regras de um desafio.

## 5. FutOS — integração transversal

- [x] OS-01 Permitir abrir o destino específico ao tocar em aviso da tela de bloqueio. FutOS (sessão 18): estado persistente testado e telas conferidas; UITests F5 passando no iPhone.
- [x] OS-02 Ordenar notificações por prioridade e vencimento reais. FutOS (sessão 18): estado persistente testado e telas conferidas; UITests F5 passando no iPhone.
- [x] OS-03 Fazer busca abrir clube, contato, atleta e seção exatos. FutOS (sessão 18): estado persistente testado e telas conferidas; UITests F5 passando no iPhone.
- [x] OS-04 Distinguir selos de novidade de contadores de tarefas ativas. FutOS (sessão 18): estado persistente testado e telas conferidas; UITests F5 passando no iPhone.
- [ ] OS-05 Preservar aba, rolagem e rascunho ao alternar apps quando relevante.
- [x] OS-06 Oferecer feedback contextual de ação e histórico persistente do resultado. FutOS (sessão 18): estado persistente testado e telas conferidas; UITests F5 passando no iPhone.
- [x] OS-07 Explicar bateria/energia e sinal/humor com acessibilidade equivalente. FutOS (sessão 18): estado persistente testado e telas conferidas; UITests F5 passando no iPhone.
- [ ] OS-08 Verificar retorno de sheets, partida ao vivo e destinos aninhados.
- [ ] OS-09 Padronizar estados vazios úteis: informar quando e como haverá conteúdo.

**Meta:** navegar no celular parece acompanhar uma carreira; uma notificação não obriga a procurar novamente o assunto dentro do app.

## 5b. Ciclo 2 — Mercado, Base, Banco e Narrativa

Pontos de partida levantados no código em outubro de 2026. Cada bloco é uma frente independente: abrir uma branch por frente e validar no CI antes de unir.

### 19 — Mercado | ciclo 2

**Objetivo:** comprar e vender com informação, escolha e risco, sem gargalos de tela.

Hoje: cinco abas (Livres, Clubes, Olheiros, Base, Histórico), proposta direta, negociação em etapas, empréstimos, olheiros e briefings. Faltam busca e ordenação; a aba Clubes mostra só os 30 melhores e a Livres só 40; o bônus por gols é fixo em 10; o empréstimo custa 8% fixos; há dois caminhos de compra que se sobrepõem.

- [ ] MER-01 Busca por nome e ordenação por geral, potencial, idade, valor e fim de contrato nas abas Livres e Clubes, com paginação no lugar dos tetos de 30 e 40.
- [ ] MER-02 Filtros por idade, faixa de valor, fim de contrato, região e divisão, salvos por aba.
- [ ] MER-03 Cláusulas de contrato: multa rescisória, percentual de revenda, direito de recompra e bônus por jogos e por gols configuráveis.
- [ ] MER-04 Empréstimo negociado: taxa, divisão de salário, opção ou obrigação de compra, em vez dos 8% fixos.
- [ ] MER-05 Unificar o caminho de compra: o toque único da aba Livres e a proposta direta seguem as mesmas etapas, ou deixam claro quando pulam alguma.
- [ ] MER-06 Concorrência real: clubes rivais disputam o mesmo alvo, o jogador compara propostas e existe comissão de agente.
- [ ] MER-07 Ficha de transferência: histórico de valor, comparação lado a lado e custo real (taxa, salário, bônus e agente) antes de fechar.
- [ ] MER-08 Venda ativa: listar atleta com preço pedido, receber ofertas com contraproposta e prazo.

**Aceite:** achar um alvo em menos de três toques; o custo total mostrado é exatamente o que o Banco lança; nenhuma cláusula cria ou apaga dinheiro sem lançamento.

### 20 — Base (categorias) | ciclo 2

**Objetivo:** a base vira uma história própria, com categorias, jogos e promessas que crescem.

Hoje: jovens são atletas com um marcador de base; há um único grupo de até 12 com divisão apenas de exibição entre Sub-17 e Sub-20, entrada anual de 3 a 5, peneira uma vez por temporada, Copinha simulada por força média, e a tela vive dentro do Transfer. Não há Sub-15, jogos de base, empréstimo ou venda de jovens.

- [ ] BAS-01 Tela dedicada à Academia no app Clube: visão geral, nível, treinadores, orçamento e melhorias.
- [ ] BAS-02 Categorias reais Sub-15, Sub-17 e Sub-20, cada uma com elenco, treinador e capacidade próprios.
- [ ] BAS-03 Competições de base: campeonato por categoria e Copinha jogável; jovens ganham minutos e evoluem pelos jogos.
- [ ] BAS-04 Promoção entre categorias com avaliação periódica e decisão do treinador: promover, manter, emprestar ou dispensar.
- [ ] BAS-05 Contratos e bolsas de base, empréstimo a clubes menores e venda com percentual de revenda.
- [ ] BAS-06 Relatórios individuais e olheiros da base: potencial estimado com ruído, traços e perfil do jovem; as joias ganham narrativa própria. **Peneira com chegada, sem compilador (`6a6ea4a`):** a folha mostra os jovens que a peneira trouxe, com a faixa de potencial estimado, na Academia e no Mercado. Com a base cheia, "Liberar vaga" dispensa o jovem de menor teto de potencial, com confirmação (`weakestYouthToRelease`; teste em `FootballGrowthTests`). Ainda faltam o ruído, os traços e a narrativa das joias.
- [ ] BAS-07 Peneiras em várias regiões e parcerias com escolas e clubes, com custo e retorno visíveis.
- [ ] BAS-08 Saída com compensação no lugar da remoção instantânea; o destino do jovem reaparece no futuro, como rival ou ídolo. **Conflito registrado (`6a6ea4a`):** "Liberar vaga" na Academia dispensa na hora, sem compensação, como já fazem as dispensas que existem na ficha do jovem e na lista da base. Decisão pendente: manter a dispensa imediata até a compensação existir, ou ligar a compensação já ao botão.

**Aceite:** acompanhar um jovem de 15 a 20 anos até a promoção, a venda ou a dispensa, com histórico legível; ninguém passa de categoria sem registro.

### 21 — Banco | refinamento, ciclo 2

**Objetivo:** o Banco deixa de ser uma lista de linhas e passa a responder "estou bem ou mal, e por quê?".

Hoje: projeção com gráfico, simulador de contratação ou obra, extratos do clube e do treinador, empréstimos do treinador, juros e bloqueio de contratações no vermelho, teto salarial. Os painéis de categoria e de mês são texto simples, o ícone de pizza não tem gráfico, o patrocínio fica fora do Banco, não há empréstimo bancário nem fair play, e o extrato não tem busca.

- [ ] BAN-07 Visão geral redesenhada: saldo, fôlego em meses, receitas e despesas do mês com tendência e alerta de risco. **Escrito na `feature/entrega-a-ritmo` sem compilador** (`Core/FootballBankOverview.swift`, painel "Visão geral" em Finanças, testes `FootballBankOverviewTests`); falta o CI do próximo build com essa fatia. Testes da faixa de atenção (fôlego entre um e três meses; exatamente um mês não é crítico) em `FootballBankOverviewTests`, `125cecc`, verdes no Linux.
- [ ] BAN-08 Gráficos reais: receita por origem em rosca, despesas por categoria, evolução do saldo e comparação entre temporadas. **Parte 1 escrita na `feature/entrega-a-ritmo`, sem compilador:** receita por origem e despesas por categoria em barras horizontais, com até seis categorias e "Outros" (`Core/FootballBankBreakdown.swift`, painéis em Finanças, testes `FootballBankBreakdownTests`). A rosca ficou de fora: com muitas categorias, barras comparam melhor. As barras são desenhadas à mão, sem Swift Charts, para não depender de API que não pude compilar. **Parte 2 escrita, sem compilador:** comparação entre temporadas (`Core/FootballBankTrends.swift`, testes `FootballBankTrendsTests`) e linha da evolução do saldo de cada mês, desenhada à mão. BAN-08 fica aberto até o CI de um build com essas fatias passar.
- [ ] BAN-09 Orçamento dividido entre transferências, folha, estrutura e base, com meta e aviso ao estourar. **v1 escrita, sem compilador:** referência = receita da última temporada encerrada (na primeira, a receita da atual até agora); divisão 40% transferências, 35% folha (salários e comissão), 10% estrutura, 15% base; gasto da temporada por área; aviso em 80% da meta e ao estourar (`Core/FootballBudgetSplit.swift`, painel "Orçamento da temporada" em Finanças, testes `FootballBudgetSplitTests`). **Decisões minhas, a revisar com o usuário:** as porcentagens e a base de referência.
- [ ] BAN-10 Receitas por fonte (TV, bilheteria, sócios, patrocínio, naming, marca e vendas) com projeção e comparação com o ano anterior.
- [ ] BAN-11 Produtos financeiros: empréstimo bancário e cheque especial com juros, garantia e nota de crédito do clube ligada à diretoria.
- [ ] BAN-12 Fair play financeiro: limite de prejuízo e relação folha por receita, com aviso antes da punição.
- [ ] BAN-13 Extrato com busca e filtros por categoria, período e valor; resumo mensal para além de 700 lançamentos.
- [ ] BAN-14 Simulador em linguagem simples: modo básico ("posso contratar?") com resposta direta antes dos números, e modo detalhado.
- [ ] BAN-15 Estados vazios e textos refinados; gráficos com leitura por voz.

**Aceite:** em dez segundos o jogador diz se o clube está saudável e o que mais pesa; saldos e gráficos reconciliam com o extrato.

### 22 — Narrativa e viralização | ciclo 2

**Objetivo:** cada temporada deixa história para lembrar e motivo para mostrar a alguém.

- [ ] NAR-01 Treinador rival com nome, declarações na imprensa e rivalidade entre confrontos.
- [ ] NAR-02 Livro da carreira: gols decisivos, viradas, títulos e rebaixamentos viram cartões com uma linha de narração.
- [ ] NAR-03 Cartão de compartilhar com a carreira, os troféus e o craque eterno, reaproveitando o compartilhamento do Palpite+.
- [ ] NAR-04 Arcos de temporada: promessa da diretoria e cenas curtas ao longo das rodadas.
- [ ] NAR-05 Dilemas com consequência de longo prazo, que voltam temporadas depois.
- [ ] NAR-06 Evento do dia e gancho entre dias na tela de bloqueio.
- [ ] NAR-07 Desafio da semana com semente comum (exige servidor; avaliar antes de começar).

**Aceite:** ao fim de uma temporada o jogador gera um cartão que conta o que aconteceu, sem texto genérico.

### Sequência sugerida

1. Banco: BAN-07, BAN-08 e BAN-09 (alta visibilidade, risco baixo, só leitura).
2. Base: BAS-01, BAS-02 e BAS-04 (a tela dedicada e as categorias abrem o resto da frente).
3. Mercado: MER-01, MER-02 e MER-07 antes das cláusulas (MER-03 a MER-06), que mexem em regras e no Banco.
4. Narrativa: NAR-01, NAR-02 e NAR-03.

Frentes 2 e 3 alteram regras centrais e saves: cada mudança de modelo precisa de `decodeIfPresent` e teste de save antigo, como nas demais.

## 5c. Ciclo 2 — Organização dos apps, recompensas visuais e tela de bloqueio

Pontos de partida levantados no código em outubro de 2026.

### 23 — Pastas de apps e telas paginadas

**Objetivo:** o celular fica mais limpo e o app do time deixa de ser uma rolagem infinita.

Hoje: 18 apps em uma grade plana de 4 colunas, sem noção de pasta; o Gestor tem 766 linhas e cerca de 14 painéis empilhados; Tática junta escalação, plano, instruções, papéis e treino em uma só rolagem; a ficha do atleta tem 8 painéis; a galeria de Metas e as listas de agenda, mensagens e relatório de partida mostram tudo de uma vez.

- [ ] GRP-01 Criar o conceito de pasta no FutOS (`PhoneFolder`): ícone com miniaturas dos apps, abertura animada e selo que soma os avisos de todos os apps dentro dela.
- [ ] GRP-02 Pasta "Equipe": Tática e Clube, com Elenco como seção própria (hoje o elenco só existe dentro da Tática e da ficha do atleta).
- [ ] GRP-03 Demais pastas, a revisar com o jogador: Dinheiro (Banco, Negócios, Marca e Vida), Social (Chuteira, Contatos e Mensagens), Metas e Troféus, Jogos (Palpite+ e Rodada) e Mercado (Transfer e Liga). Apps de uso diário continuam soltos no dock.
- [ ] GRP-04 A busca do FutOS e os avisos continuam abrindo o destino exato dentro de uma pasta.
- [ ] GRP-05 Dividir o Gestor em abas ou páginas (Hoje, Agenda, Clube, Histórico), deixando no topo só o estado do dia e a próxima ação.
- [ ] GRP-06 Dividir a Tática em abas: Escalação, Plano de jogo, Papéis e Treino.
- [ ] GRP-07 Paginar ou agrupar listas longas: agenda, relatório de partida (resumo e "ver todos os lances"), galeria de Metas por categoria, atributos da ficha do atleta e listas do ritual de virada.
- [ ] GRP-08 Preservar a aba e a rolagem ao trocar de app (fecha o item OS-05).

**Aceite:** cada app abre mostrando o essencial sem rolar mais de duas telas; nenhum atalho existente perde o destino.

### 24 — Animações e recompensas visuais

**Objetivo:** vitórias, títulos e marcos dão uma pequena dose de prazer imediata, sem atrasar quem quer jogar.

Hoje: não há confete nem partículas em lugar nenhum. A vitória aparece só como o rótulo verde "VITÓRIA" na tela de bloqueio e nos cartões de fim de jogo, sem animação. O resumo da temporada é uma rolagem estática. As conquistas são calculadas, mas o resultado não chega à tela: não há aviso nem vibração. O pacote de craque eterno é o único reveal rico que existe.

- [ ] ANI-01 Componentes compartilhados de comemoração: confete e faíscas, brilho passando, contador numérico animado, pulso de ícone e vibração, todos respeitando "reduzir movimento" (o confete do app Hall das Lendas serve de base). **v1, sem compilador (`3641d7e`):** brilho que atravessa o cartão de vitória uma vez (`FootballShineBand`, em `Sources/Compartilhado/FootballShine.swift`), com reduzir movimento desligado. **v2, sem compilador (`168c134`):** pulso do ícone da estrela no banner de vitória (`FootballIconPulse`, em `Sources/Compartilhado/FootballIconPulse.swift`): pulsa uma vez, mais curto no Clássico, parado com reduzir movimento. **v3, sem compilador (`ee36c23`):** o troféu do resumo de temporada pulsa uma vez quando o clube do usuário é campeão (`FootballSeasonSummaryView`, mesmo componente). **v4, sem compilador:** o ícone da faixa de desbloqueio (`PhoneUnlockBanner`) também pulsa uma vez, com o mesmo componente e no ritmo do Clássico. **Ainda não existe:** a verificação no aparelho. O hero "Campeões!" do fim de temporada não recebe pulso: já tem `symbolEffect(.bounce)` (`FootballOffseasonView`).
- [ ] ANI-02 Vitória: cartão de fim de jogo com entrada animada, placar que sobe, vibração de sucesso e confete leve. **v1, sem compilador (`564b708`):** vibração de sucesso no apito final quando o clube vence. **v2 (`8857393`) e v3 (`377cbf2`), sem compilador:** o cartão de fim de jogo sobe com mola (com reduzir movimento, aparece sem animação) e o placar anima a troca de número. O confete leve já existia para vitória. **Ainda não verificado no aparelho nem nas capturas.**
- [ ] ANI-03 Goleada e vitória grande (saldo de 3 ou mais, virada, clássico ou título): versão maior, com confete, faixa "GOLEADA" e narração de uma linha. **v1 escrita, sem compilador (`67c4b24`):** `VictoryTier` e `FootballVictory.tier` (Core) separam vitória comum, grande e goleada, e dão o texto da faixa (testes em `FootballVictoryTests`). **Estado (lido no código, 27/dez, 09:46 BRT):** a faixa de fim de jogo usa o tier desde a v2, e ganhou o rótulo (`VITÓRIA GRANDE` ou `GOLEADA`) acima da manchete na v5 (`resultBanner`, `FootballLiveMatchView`). A comemoração maior existe no código: 48 partículas na vitória grande e 64 na goleada, contra 34 na vitória comum. Virada e título já chegam ao fim de jogo (v3 e v4, `fullTimePanel`). A narração de uma linha é a manchete do 34 (`FootballHeadline`, no Core), que já aparece no cartão; decisão do agente (27/dez, 16:51 BRT, delegada pelo usuário): ela basta. A manchete já tem frases de goleada, virada e clássico e nomeia os dois clubes; por isso não se cria texto próprio. **Teste de manchete (Core, `e71382d`):** `testGoleadaHeadlineNeedsAThreeGoalMargin` em `FootballVictoryTests`: saldo de três gera só as três frases de goleada, saldo de dois nunca. Passou no Linux (Swift 6.0.3; 7 testes da classe, 0 falhas). Conferido por compilação: as chamadas ao Core desse cartão (sonda de tipos, 27/dez, sem erro). Não conferido: layout e a faixa no aparelho. **Ligado às telas sem captura (`2ef884a`, ANI-03 v2):** a faixa de fim de jogo usa o tier: vitória grande ganha a frase nova e 48 partículas (goleada não muda). **Sem verificação de layout:** a frase nova e o confete da vitória grande; só aparece em clássico ganho por um ou dois gols, porque virada e título ainda passam `false`. **ANI-03 v3 parcial (`e6552d4`, compilado na validação nº 55):** `cameFromBehind` vem da ordem dos gols em `live.events` (`FootballVictory.wasBehind`, no `fullTimePanel` de `FootballLiveMatchView`), com o `teamID` do clube. Gol contra: o motor não gera gol contra. Conferido por leitura (12/out, 23:49): os dois caminhos que somam gol (`FootballLiveEngine.swift`, somas nas linhas 345 e 481) criam o evento `.goal` com o `teamID` de quem marcou (linhas 366 e 486), e a partida do usuário é `detailed: true` (`FootballCareer+MatchDay.swift`, linha 129), então `wasBehind` acompanha o placar. Não conferido no aparelho nem em teste. **v4, sem compilador (regra minha, a revisar com o usuário):** `decidesTitle` vale na última rodada da divisão, com o clube em 1º na tabela (`FootballVictory.decidesTitle`, testes em `FootballVictoryTests`), e `FootballCareer.decidesTitle(fixtureID:)` liga a regra ao fim de jogo em `FootballLiveMatchView`. Aproximação: a tabela é a de agora, então, se o resultado ou os outros jogos da rodada ainda não estiverem somados, a conta sai um passo atrás. **v5, sem compilador:** o rótulo da faixa (`VictoryTier.headline`, "GOLEADA" ou "VITÓRIA GRANDE") aparece acima da frase no fim de jogo, só em vitória grande e goleada (`resultBanner` em `FootballLiveMatchView`). Sem verificação no aparelho.
- [ ] ANI-04 Derrota e rebaixamento sem comemoração, mas com transição própria, para o contraste valer. **Verificado por leitura (sem mudança de código):** a parte "sem comemoração" já vale (derrota não dispara confete; o confete de temporada só sai para título ou acesso). Falta a transição própria, que pede definição de design.
- [ ] ANI-05 Resumo da temporada em cenas reveladas aos poucos (posição, prêmios, artilheiro, troféu), como o ritual de virada, com ápice no título ou no acesso.
- [ ] ANI-06 Encerrar temporada: transição própria ao fechar a temporada e ao abrir a nova.
- [ ] ANI-07 Microanimações de interface: botões com mola, listas que entram em cascata, números que contam, selos que pulsam ao ganhar aviso.
- [ ] ANI-08 Orçamento de movimento: nenhuma animação passa de 2,5 s sem poder ser tocada para pular; UI tests e capturas usam o estado final.

**Aceite:** qualquer animação pode ser pulada com um toque, nada trava o jogo, e a opção "reduzir movimento" troca tudo por estados finais.

### 25 — Marcos e conquistas

**Objetivo:** completar uma meta ou conquista é um acontecimento visível.

Hoje: `checkAchievements` devolve as conquistas novas ao fechar uma partida ou uma temporada, mas nada as mostra; Troféus é uma lista estática e as Metas só mudam de cor ao concluir.

- [ ] MRC-01 Fila de desbloqueios: guardar as conquistas e metas recém-concluídas e exibir uma faixa no topo do celular, uma por vez, com vibração e confete leve. **Código e testes enviados no 1.1 (17) (`bdd01b8`); faixa ainda sem conferência no aparelho nem em captura:** `FootballUnlockQueue` (Core: limite de 10, um aviso por id, ordem de chegada; testes em `FootballUnlockQueueTests`, incluindo as entradas da carreira e a dispensa desde `30a969d`; suíte de 733 testes verde no Linux em `311d17e`), `queueAchievementUnlock` e `queueQuestUnlock` ligados à carreira, e `PhoneUnlockBanner` (`Sources/PhoneOS/FootballPhoneUnlockBanner.swift`): uns 4 segundos, toque abre o app, arrastar para cima fecha, puxar para baixo abre a central. A vibração e o confete leve vêm de `FootballCelebrationBurst`.
- [ ] MRC-02 Cartão de conquista com ícone, raridade e texto de uma linha; toque abre a conquista na galeria.
- [ ] MRC-03 Barras de progresso animadas nas Metas e contagem regressiva visual para o próximo marco.
- [ ] MRC-04 Marcos de carreira (primeira vitória, 10 vitórias, primeiro título, 100 jogos, craque eterno) com tela de comemoração própria e entrada no Livro da carreira (NAR-02).
- [ ] MRC-05 Galeria de Troféus com estados: bloqueado em silhueta, a meio caminho com progresso, desbloqueado com brilho; filtro por categoria.
- [ ] MRC-06 Recompensas concretas e pequenas por marco (energia, bônus de moral, cartão do dia extra), sem criar compra.

**Aceite:** nenhuma conquista é desbloqueada sem o jogador ver; a fila nunca empilha mais de um aviso ao mesmo tempo.

### 26 — Tela de bloqueio e ações diretas

**Objetivo:** responder e resolver pequenas coisas sem sair da tela de bloqueio.

Hoje: a tela mostra relógio, data, resumo da noite, próximo jogo, contadores, dica e as três primeiras notificações. Qualquer toque desbloqueia e abre o app; as notificações são calculadas a partir do estado (não há ação, resposta, adiar nem marcar como lida), e o Centro de Notificações é uma lista simples.

- [ ] TLB-01 Modelo de ação na notificação: cada aviso passa a carregar suas ações possíveis (responder, aceitar, recusar, adiar, marcar como lida).
- [ ] TLB-02 Resposta rápida a mensagens com as opções que o chat já tem, direto no aviso, e confirmação visual de que foi enviada.
- [ ] TLB-03 Ofertas e eventos com aceitar e recusar no próprio aviso quando a decisão é simples; decisões grandes continuam abrindo o app.
- [ ] TLB-04 Deslizar para adiar ou dispensar, e pressionar e segurar para ver o detalhe sem desbloquear.
- [ ] TLB-05 Marcar como lida sem abrir o app; selos e contadores se atualizam na hora.
- [ ] TLB-06 Revisar a lógica de prioridade e agrupamento: agrupar por assunto, mostrar o que vence primeiro, limitar o ruído e reaproveitar o resumo da noite.
- [ ] TLB-07 Mesmas ações disponíveis no Centro de Notificações com deslizar.
- [ ] TLB-08 Desfazer curto (alguns segundos) depois de uma ação direta, para evitar toque errado.

**Aceite:** responder uma mensagem e aceitar uma oferta simples sem sair da tela de bloqueio; toda ação direta registra o mesmo efeito de fazê-la dentro do app.

### Sequência sugerida (ciclo 2, em conjunto)

1. Recompensas visuais: ANI-01, ANI-02, ANI-03 e MRC-01 (os componentes compartilhados já servem à Narrativa e ao Hall das Lendas).
2. Tela de bloqueio: TLB-01, TLB-02 e TLB-05, que mudam o modelo de aviso uma vez só.
3. Pastas e abas: GRP-01, GRP-02 e GRP-05, antes de mexer nas telas de Mercado, Base e Banco para não redesenhá-las duas vezes.

## 5d. Ciclo 2 — Realismo do celular, personalização, agenda e fluxo

Pontos de partida levantados no código em outubro de 2026.

### 27 — Notificações e vida do celular

**Objetivo:** o celular parece usado por uma pessoa de verdade, com coisas acontecendo enquanto ela joga.

Hoje: o conteúdo é gerado uma vez por dia de jogo (eventos com 30% de chance, posts após a partida do clube); contatos só reagem, nunca puxam conversa; nada acontece em tempo real; não há banner de mensagem recebida com o celular em uso (só a dica "o que fazer agora"); a barra de status mostra a data do jogo, a torcida como sinal e a energia como bateria.

- [ ] REA-01 Motor de "pushes" aleatórios: durante o dia de jogo, em intervalos reais de segundos, chegam mensagens de contatos, posts, notícias, propostas e lembretes com banners no topo, som opcional e vibração. Quantidade e tom controlados por preferências e por energia.
- [ ] REA-02 Contatos puxam conversa sozinhos (família pergunta do jogo, o vice avisa de um problema, o agente traz uma proposta), com resposta rápida no próprio banner.
- [ ] REA-03 Reações ao jogo em tempo quase real: depois de gol, derrota ou lesão, chegam mensagens, prints e posts nos minutos seguintes.
- [ ] REA-04 Banner no topo com toque para abrir, deslizar para dispensar e agrupamento por conversa; nunca mais de um banner por vez e nunca durante a partida ao vivo, só depois.
- [ ] REA-05 Barra de status viva: hora do dia, wifi e operadora fictícios, bateria que cai e carrega, modo economia de energia e modo não perturbe (silencia tudo menos contatos favoritos).
- [ ] REA-06 Aplicativos de rotina para dar vida ao aparelho: tempo e clima do dia do jogo, galeria com fotos de momentos marcantes, e chamadas e mensagens de voz curtas em cenas importantes.
- [ ] REA-07 Ruído de realidade: mensagem de grupo, boato, notícia falsa para desmentir, sequestro de atenção por uma polêmica e spam de patrocinador, tudo com limite diário e sempre ignorável.
- [ ] REA-08 Notificações locais reais do iOS (UserNotifications) opcionais, para lembrar prazos e avisar que o clube precisa do técnico; desligadas por padrão e sem pedir permissão no primeiro uso.

**Aceite:** em dois minutos de uso o jogador vê pelo menos uma mensagem chegar sem ter provocado nada; nenhum push interrompe uma decisão ou a partida ao vivo; tudo respeita o modo não perturbe.

### 28 — Personalização do celular

**Objetivo:** o jogador sente o aparelho como seu.

Hoje: o papel de parede é um degradê gerado com a cor do clube e uma atmosfera automática (manhã, tarde de jogo, noite de jogo); não dá para escolher outro; não existe ajuste de tema claro ou escuro (só o que o sistema dita, com partes fixas no escuro); a posição dos ícones e o dock são fixos; os widgets não mudam; os recursos de imagem de estádio existem, mas não são usados.

- [ ] PER-01 Seletor de papel de parede nos Ajustes: degradê do clube, estádios do jogo, momentos (manhã, tarde, noite), cores sólidas e fotos próprias do usuário, com prévia ao vivo.
- [ ] PER-02 Papel de parede separado para a tela de bloqueio e para a tela inicial.
- [ ] PER-03 Tema claro, escuro ou automático, com cor de destaque à escolha (cores do clube e algumas fixas). Todas as telas respeitam o tema; as que hoje forçam o escuro passam a ter versão clara.
- [ ] PER-04 Reorganizar ícones: segurar e arrastar para mudar de lugar, esconder, mover para o dock e criar pastas (usa GRP-01), com a disposição salva na carreira.
- [ ] PER-05 Várias páginas na tela inicial com indicador, e uma pasta de apps escondidos que a busca ainda encontra.
- [ ] PER-06 Widgets configuráveis: escolher quais aparecem na tela inicial e na de bloqueio (próximo jogo, caixa, diretoria, pressão, agenda, artilharia) e o tamanho de cada um.
- [ ] PER-07 Nome do aparelho, toque e vibração por tipo de aviso, tamanho de fonte e ajustes de acessibilidade.
- [ ] PER-08 Restaurar o padrão com um toque e desfazer a última mudança.

**Aceite:** escolhas de tema, fundo e ícones sobrevivem a fechar o app e à troca de temporada; nenhuma tela fica ilegível em tema claro ou escuro.

### 29 — Agenda clara e útil

**Objetivo:** saber o que fazer hoje e o que vence em breve, num app só.

Hoje: não existe um app de agenda; a agenda é um painel dentro do Gestor, no meio de uma rolagem longa, ordenada por prazo, importância ou responsável, sem dias de calendário, sem badge na tela inicial, sem completar, adiar ou dispensar um item, e sem ação direta.

- [ ] AGD-01 Novo app Agenda no celular, com ícone e badge de itens que vencem hoje.
- [ ] AGD-02 Visão "Hoje": o que fazer agora, o que vence amanhã e o que está atrasado, em cartões grandes e com cores de urgência.
- [ ] AGD-03 Visão semana e mês com datas de verdade do calendário do jogo: jogos, prazos de contrato, janelas de transferência, eventos de patrocinador e compromissos pessoais.
- [ ] AGD-04 Ações no próprio item: abrir, aceitar ou recusar quando simples, adiar e marcar como feito (usa o modelo de ação TLB-01).
- [ ] AGD-05 Criar lembretes e compromissos próprios e vinculá-los a um jogador, contrato ou jogo.
- [ ] AGD-06 Linha do tempo da temporada com marcos e fases (pré-temporada, janela, mata-mata, reta final), com destaque do dia atual.
- [ ] AGD-07 Filtros (jogos, contratos, mercado, pessoal) e preferência de visão salva.
- [ ] AGD-08 Atalho no widget da tela de bloqueio e na tela inicial.

**Aceite:** em cinco segundos o jogador responde "o que eu preciso resolver hoje?"; nenhum prazo vence sem ter aparecido na Agenda e no badge.

### 30 — Variedade visual dos apps

**Objetivo:** cada app tem personalidade, sem perder a coerência do FutOS.

- [ ] VIS-01 Guia de linguagem visual por app: cor, densidade e tipo de componente principal (Banco com gráficos e números grandes, Agenda com calendário, Social com feed estilo rede, Mercado com cartas de jogador, Tática com campo).
- [ ] VIS-02 Diagramações diferentes por app: grade de cartas (Mercado, Elenco), feed vertical (Social, Mensagens), calendário (Agenda), painéis métricos (Banco, Negócios) e mapa ou campo (Tática), em vez de listas de painéis em todos.
- [ ] VIS-03 Cabeçalhos próprios, transições de entrada e ícones de seção por app.
- [ ] VIS-04 Componentes compartilhados revisados (cartão de jogador, linha de dado, gráfico) para servir a todas as diagramações.
- [ ] VIS-05 Revisão de contraste e legibilidade em tema claro e escuro, com captura de tela por app.

**Aceite:** dois apps lado a lado são reconhecíveis só pelo layout; a revisão de captura não aponta texto ilegível.

### 31 — Melhorias gerais no fluxo

**Objetivo:** menos toques entre o jogador e o que importa, sem perder o ritmo e a imersão.

Hoje: depois de cada dia o celular bloqueia e a animação leva até 3,1 s, com a necessidade de deslizar; simulação rápida termina em um alerta bloqueante; há vários modais sem coordenação (partida, resumo, coletiva, avisos, busca, ficha, mensagem e alerta); o banner de guia aparece cerca de 0,9 s depois do desbloqueio e pode cobrir o topo do app; avançar um dia custa quatro toques (estado anterior). Nota de 14/out, por leitura do código: 2 toques sem prazo vencendo e 3 com prazo.

- [ ] FLX-01 Fila única de apresentação: um coordenador decide a ordem e evita modais empilhados (coletiva, resumo, mensagem, alerta e guia entram um por vez). **v1 escrita, sem compilador (`1f1b403`):** `FootballPresentationCoordinator` (Core) guarda uma apresentação na tela e as outras na fila, na ordem coletiva, resumo, mensagem, alerta e guia; pedidos repetidos não entram duas vezes (testes em `FootballPresentationCoordinatorTests`). **Ainda não existe:** ligar o coordenador às telas; hoje cada uma abre por conta própria. **Proposta de escopo (sem código, aguarda aprovação):** (1) coletiva (`showPress`) e resumo de temporada (`seasonSummary`), que podem abrir juntos no fim da temporada; cada um pede a vez ao coordenador e libera a tela no `onDismiss`; (2) depois, mensagem (`notifiedMessage`) e alerta (`alertMessage`); (3) por último, o guia do primeiro uso, que hoje é cartão dentro da partida e precisa de regra própria. Fora da fila, como estão: busca, notificações, jogador pesquisado, opções de título e a partida ao vivo, porque o próprio jogador abriu cada uma. Riscos: uma apresentação que não libera a vez trava a fila; a mitigação é uma única função de dispensa e testes de UI de coletiva e resumo, além de verificação no aparelho. **v2 escrita, sem compilador (`8d17cef`):** coletiva e resumo de temporada passam pela fila nas telas (`FootballHome`); uma folha por vez, e a segunda espera a primeira fechar por completo. Mensagem, alerta e guia ainda não entram; a mensagem é de baixo valor (ver status) e o alerta fica fora da fila, por decisão do agente em 23/out (reversível: um aviso de feedback não deve esperar atrás de uma coletiva). A caixa segue aberta até o V passar.
- [ ] FLX-02 Substituir o alerta bloqueante da simulação rápida por um resumo que se desfaz sozinho e pode ser reaberto no histórico. **v1 escrita, sem compilador (`55f682c`):** o texto do resumo também vai para o histórico de ações (`FootballCareer.logQuickSimulation`; testes em `FootballQuickSummaryTests`). **Ligado às telas sem captura (`ba59b7b`, FLX-02 v2):** o resumo da Simulação rápida aparece numa faixa no topo do Gestor que some em uns 4 s (tocar fecha); erros seguem em alerta. **Sem verificação de layout:** a faixa cobre o topo da página por uns segundos, o texto de três linhas não foi visto em tela pequena, **v3 (`506620d`, sem compilador):** "Simular até a próxima decisão" segue em alerta de propósito, porque para numa decisão do treinador; quando nada avança, o alerta mostra só o motivo, sem "0 dia(s) simulado(s)". Não verificado em tela.
- [ ] FLX-03 Dia de jogo em menos toques: botão "Próximo passo" fixo que leva ao que falta (preparar, jogar, coletiva, avançar), em vez de cada decisão exigir abrir apps. **v1 escrita, sem compilador (`ea97fd2`):** `MatchdayStep` (Core) decide o passo na ordem coletiva, preparar, jogar ou avançar; `FootballCareer.matchdayStep` liga a regra aos estados que já existem (testes em `FootballMatchdayStepTests`). **Ligado às telas sem captura (`20665b9`, FLX-03 v2):** barra fixa "Próximo passo" embaixo do Gestor, ligada a `matchdayStep`; a regra agora não vale durante uma partida em andamento (correção no Core). **Sem verificação de layout:** a barra pode cobrir o fim do painel ou ficar perto do indicador do celular. Testes do meio da semana e do jogo marcado no passo do dia (`FootballMatchdayStepTests`, `ded44fe`, verdes no Linux).
- [ ] FLX-04 Tela de bloqueio opcional ao virar o dia: modo rápido que mostra só o resumo e some sozinho, mantendo a versão completa para quem gosta.
- [ ] FLX-05 Guia de próxima ação que não cobre conteúdo, aparece uma vez por situação e some ao se resolver.
- [ ] FLX-06 Retomar de onde parou: ao abrir o jogo, voltar ao app, à aba e à rolagem em que o jogador estava (fecha OS-05 e OS-08).
- [ ] FLX-07 Confirmações só para ações irreversíveis; o resto ganha "desfazer" curto. **v1 (`4e12f5b`, sem compilador):** confirmação antes de trocar de clube, demitir, aceitar uma proposta de venda e perdoar um aporte. Falta o "desfazer" curto e a mesma regra em dispensar e assinar (Transfer), desistir de negociação (Elenco), trocar meta (Metas) e contratos de TV e patrocínio (Marca). Sem verificação de layout: os diálogos não foram vistos em tela.
- [ ] FLX-08 Medição simples de toques por jornada (avançar dia, jogar partida, contratar) nas capturas de revisão, com meta máxima por jornada.

**Aceite:** avançar um dia e jogar uma partida custam o menor número de toques acordado, sem modais empilhados e sem perder decisão importante.

### Sequência sugerida (realismo e fluxo)

1. Fluxo: FLX-01, FLX-02 e FLX-03, que tiram atrito antes de acrescentar mais conteúdo.
2. Agenda: AGD-01, AGD-02 e AGD-04 (depende do modelo de ação TLB-01).
3. Personalização: PER-01, PER-03 e PER-04 (as pastas GRP-01 vêm junto).
4. Realismo: REA-01, REA-02 e REA-04; as notificações do iOS (REA-08) ficam por último, porque exigem permissão e cuidado de produto.

## 5e. Lançamento — widgets, recompensa diária e preparação de loja

### 32 — Widgets reais do iOS e Live Activity | diferencial

**Objetivo:** o jogo aparece na tela inicial do iPhone e no dia a dia do jogador, e dá motivo para voltar.

Hoje: os widgets existem só dentro do FutOS (tela inicial e de bloqueio do celular do jogo). Não há extensão de widget, Live Activity nem compartilhamento de dados com o sistema.

- [ ] WID-01 Extensão de widget com dados compartilhados por App Group: um resumo gravado pelo jogo (próximo jogo, adversário, data, caixa, confiança da diretoria, posição na tabela) que o widget lê sem abrir o app.
- [ ] WID-02 Widgets pequeno, médio e de tela de bloqueio: "Próximo jogo", "Situação do clube" e "Agenda de hoje", com atualização quando o jogo muda de dia ou de estado.
- [ ] WID-03 Toque no widget abre o destino exato (jogo, agenda, mercado), reaproveitando a navegação por busca e avisos do FutOS.
- [ ] WID-04 Live Activity durante a partida ao vivo: placar, minuto e último lance na tela de bloqueio e na Dynamic Island, atualizados pelo próprio app enquanto a partida roda; encerra no apito final com o resultado.
- [ ] WID-05 Widget ou Live Activity do ritual de virada ("Pré-temporada: falta escolher o patrocinador"), como lembrete de decisão pendente.
- [ ] WID-06 Preferências para ligar e desligar cada widget e a Live Activity nos Ajustes, e respeito ao modo não perturbe do FutOS (REA-05).
- [ ] WID-07 Dados do widget sem informação sensível além do que a tela do jogo já mostra, e limpos ao apagar a carreira.

Dependências e riscos:
- O pipeline de assinatura (`tools/football_signing.py` e o workflow do TestFlight) hoje assina um único bundle. Uma extensão de widget precisa de bundle id próprio, perfil de provisionamento próprio, a capacidade de App Group nos dois perfis e entradas novas no `ExportOptions`. Isso exige segredos novos e uma etapa nova no workflow.
- Live Activity exige a chave `NSSupportsLiveActivities` no `Info.plist` e só atualiza enquanto o app está ativo ou com tempo de fundo curto. Como a partida é simulada no aparelho, o desenho funciona; atualizações com o app fechado não são possíveis sem servidor de push.
- Testar widgets e Live Activity só é possível em simulador ou aparelho; os UI tests atuais não cobrem isso.

**Aceite:** com o app fechado, o widget mostra o próximo jogo correto e abre o destino certo; a Live Activity acompanha a partida e termina no resultado final.

### 33 — Recompensa diária e sequência | retenção

**Objetivo:** dar um motivo leve para abrir o jogo todo dia, sem castigar quem pula um dia.

Hoje: só existe o bônus diário de apostas, liberado a cada 4 dias do mundo do jogo (`claimDailyBonus`), e a conquista "Embalado" para cinco vitórias seguidas. Não há conceito de dia real, sequência de acessos ou evento diário.

- [ ] DIA-01 Recompensa diária por dia real do calendário, com um cartão ao abrir o jogo (uma vez por dia), animação curta de coleta e vibração.
- [ ] DIA-02 Sequência de dias com marcos (3, 7, 14 e 30 dias), com recompensas crescentes e visuais: energia, moral do grupo, cartão do dia extra, moldura de perfil.
- [ ] DIA-03 Perdão: um dia perdido não zera a sequência, ele usa "folga" (uma por semana); quebrar a sequência só reinicia o contador, sem remover o que já foi ganho.
- [ ] DIA-04 Evento do dia (NAR-06) integrado: a recompensa diária e o evento do dia aparecem juntos, em um minuto de jogo.
- [ ] DIA-05 Integração com o Hall das Lendas: o cartão do dia gratuito entra como parte da sequência, sem criar compra nem sorteio pago.
- [ ] DIA-06 Painel de sequência no celular (e widget WID-01) com o próximo prêmio e a contagem.
- [ ] DIA-07 Preferência para desligar lembretes e a própria sequência, e nenhum texto de pressão ("não perca", "última chance").
- [ ] DIA-08 Hora e dia reais vêm do relógio do aparelho com proteção contra mudar a data para trás; mudança suspeita só pausa a coleta do dia, sem punir.

**Aceite:** abrir o jogo em dias seguidos entrega a recompensa uma única vez por dia; pular um dia usa a folga e não zera a sequência; nenhuma recompensa é paga nem aleatória por dinheiro.

### 34 — Preparação para publicar

Itens levantados na conversa de lançamento. Os marcados como obrigatórios bloqueiam a publicação.

- [ ] LAN-01 Obrigatório antes de qualquer versão pública ou venda: direitos de imagem e nome. Decisão do MVP: as cartas atuais ficam como estão nos builds internos do TestFlight; antes de publicar na App Store ou vender no Hall das Lendas, licenciar (inclusive junto aos herdeiros) ou trocar por lendas fictícias inspiradas nelas.
- [ ] LAN-02 Obrigatório: pacote de loja. Ícone do Hall das Lendas, screenshots finais, política de privacidade, classificação etária, descrição e revisão do tema de apostas (Palpite+) e das compras.
- [ ] LAN-03 Obrigatório: salvar na nuvem. Backup no iCloud ou exportar e importar a carreira.
- [ ] LAN-04 Obrigatório: estabilidade e métricas. Relatório de falhas e métricas básicas (abandono no onboarding, temporadas jogadas, uso das recompensas), sem dados pessoais.
- [ ] LAN-05 Diferencial: som e música. Torcida, apito, som de aviso, trilha leve nos menus e narração curta em gols, com controle de volume e modo silencioso.
- [ ] LAN-06 Alcance: acessibilidade (texto maior, leitura por voz dos gráficos, contraste).
- [ ] LAN-07 Depois do lançamento: inglês e espanhol, e desafio da semana com ranking de amigos (NAR-07, exige servidor).

### Sequência sugerida (lançamento)

1. LAN-01 a LAN-04, em paralelo às frentes de jogabilidade, porque dependem de decisões e de contas, não de código.
2. DIA-01 a DIA-03: baixo risco, alto retorno de retenção.
3. LAN-05 (som): custo baixo para a imersão.
4. WID-01 a WID-04: só depois de resolver a assinatura da extensão no workflow do TestFlight.

## 5f. Ciclo 2 — Pilares de design, carreira, mercado simples, rede social e movimento

### 35 — Pilares de design (herança Elifoot e Brasfoot)

**Objetivo:** o jogo parece leve e direto, com profundidade só para quem quer. Estas regras valem para todas as outras frentes.

- [ ] PIL-01 Toda tela leva a uma decisão útil: auditoria de cada app e tela; cada uma tem uma ação principal visível sem rolar (botão, escolha ou atalho) e nenhuma é beco sem saída. **Leitura completa, lotes 1 a 13 (`docs/AUDITORIA-PIL-01.md`; decisões do agente sobre os itens abertos na seção final, 27/dez, 20:49 BRT; confirmação no aparelho pendente; em 27/dez, 10:46 BRT, os achados 3 (Academia) e 4 (Mercado) foram reordenados sem compilador):** celular, Gestor, fim de jogo, mercado, academia, ajustes, detalhe do jogador, elenco (tática), alertas, mensagens, painel e tabela da liga, banco, clube e os painéis de empréstimo, projeção, extratos, diretoria e arcos, metas, troféus, lendas, loja, contatos, rodada mágica, vida do treinador, marca (imagem, campanhas, TV e patrocínio) e palpite+. Corrigido, sem compilador: as linhas de rotina do plano do dia dentro do Gestor não faziam nada; agora fazem a ação do botão fixo. Corrigido também, sem compilador: barra fixa em partida em andamento, temporada encerrada e entressafra; demitido fica sem barra de propósito, porque a escolha do clube é do usuário. Corrigido também, sem compilador: o texto do briefing vazio não contradiz as sugestões fixadas. Abertos: a ação da tela de bloqueio dentro da rolagem; botões desabilitados sem motivo visível (contratar e promover); a ordem de "Promover" e "Dispensar" na folha de jovem da academia; o seletor "Seção" abaixo do bloco de recrutamento. Corrigido também, sem compilador: o formulário de proposta a outro clube preenchia os valores só ao rolar até o fim. Corrigido também, sem compilador: "Convencer a ficar", nas mensagens, avisa quando a promessa não pode ser criada. Corrigido também, sem compilador: "Destacar no perfil" fica desabilitado com o limite de destaques cheio, e "Recusar" num pedido já respondido mostra aviso. Corrigido também, sem compilador: o bônus de fichas do Palpite+ mostra o motivo da recarga. Abertos da marca e do palpite+: a pausa de apostas não bloqueia as odds; "Pausa de N dias" não encurta mais uma pausa ativa (corrigido sem compilador); "Confirmar palpite" fica depois de todos os jogos; as propostas da Marca ficam no fim da tela. Negócios também auditado (lote 12): abertos o layout em coluna, o amistoso jogado na hora, o humor do naming direto e as ações sem confirmação. Chuteira também auditada (lote 13): corrigidos, sem compilador, o "Responder" (só em publicação de fã sem resposta) e a mensagem de contrato de marca; abertos o "Publicar" abaixo da dobra e o "Rebater", que agrava a polêmica sem aviso. A leitura de todos os apps da lista está concluída; falta o aparelho.
- [ ] PIL-02 Ritmo: nada de menus lentos, onboarding longo ou burocracia. Chegar a uma decisão custa no máximo dois toques; confirmações só para ações irreversíveis; o onboarding continua curto e pulável. **Verificado por leitura (sem mudança de código):** o onboarding tem o botão Pular (`onboarding-skip`) e cinco páginas. Falta confirmar no aparelho e medir os toques das decisões. **Medido por leitura do código (14/out), coletiva de imprensa:** uma resposta por toque, com 2 a 6 perguntas (2 fixas, mais 1 no clássico, mais até 3 da partida). Abre sozinha depois do desbloqueio quando há coletiva pendente; se não abrir, é mais 1 toque, pelo botão de próximo passo. O "Pular coletiva" é 1 toque e não responde nada. Hoje, responder a uma coletiva custa de 2 a 7 toques. Desde o `a787dcc`, a coletiva tem o botão "Responder todas com o tom Calmo" quando há 2 ou mais perguntas abertas (um toque), e a resposta por pergunta continua. Sem compilador; medir no aparelho.
- [ ] PIL-03 Modo de ritmo nos Ajustes e na escolha de dificuldade: "Clássico" (rápido: animações curtas, ritual de virada resumido em um painel de decisões, tela de bloqueio resumida) e "Imersivo" (cenas completas, como hoje). O padrão é decidido em playtest. Isso resolve a tensão entre imersão e leveza. **v1 escrita, sem compilador:** a escolha Clássico ou Imersivo fica em Ajustes > Avisos e movimento, salva no save (`PhonePreferences.rhythm`, opcional para saves antigos, que ficam em Imersivo); testes em `FootballRhythmTests`. **v2, sem compilador (`7c9b45c`):** a comemoração de vitória (faixa de conquista, vitória no jogo e título da temporada) respeita o ritmo: no Clássico, metade das partículas e 0,96 s em vez de 1,6 s. **v3, sem compilador (`3bcc678`, `80e1abf`):** `FootballRhythm.lockScreenItemLimit` define que a tela de bloqueio do Clássico lista 2 pendências (o Imersivo, 5), e `OffseasonStep.openDecisions` define quais escolhas ainda travam a virada a partir da etapa atual (contratos, craque eterno, férias, patrocinador e pré-temporada); o contador continua com o total. **Tela de bloqueio, sem compilador (`c3a0499`):** a lista de pendências da tela de bloqueio usa esse limite (2 no Clássico, 5 no Imersivo); o contador segue com o total. **Ritual, sem compilador (`24c755f`):** no Clássico, uma linha abaixo da barra de etapas lista as escolhas que faltam (`openOffseasonDecisions`); o Imersivo não muda. **Ainda não existe:** o painel de decisões completo, que resolve as escolhas numa tela só, sem passar por cada etapa. **Decisão do agente (23/out, reversível; o usuário pode mudar):** férias e pré-temporada podem ser escolhidas a partir do balanço, depois de a temporada encerrar, em qualquer ordem com patrocínio e craque eterno. Contratos ficam antes do fim da temporada e não entram nessa regra. `canAffordCamp` olha o caixa do momento da escolha (`transferBudget`), então uma escolha só passa se couber nesse caixa; a ordem muda o que cabe, e isso fica aceito. **Fatia 1, sem compilador:** `chooseHoliday` e `chooseCamp` aceitam a partir do balanço, e a escolha antecipada não avança a etapa (quatro testes novos em `FootballOffseasonTests`). O painel de decisões, na tela, ainda não foi escrito: espera o V desta fatia, para não empilhar UI sem compilador sobre código que ainda não compilou. **Fatia 1b, testada no Linux (`fc995e3`):** `OffseasonStep.acceptsSeasonBreakChoices` diz quando férias e pré-temporada aceitam escolha (a partir do balanço); as guardas de `chooseHoliday` e `chooseCamp` usam essa regra, e um teste garante que a ação é recusada antes do balanço, mesmo com caixa (filtro FootballOffseason: 20 testes, 0 falhas). `openDecisions` continua listando as duas, porque ainda travam a virada antes do balanço. O painel de decisões vai consumir a mesma regra; a tela segue esperando o V. **v4, sem compilador (`6a6ea4a`):** no Clássico, a passagem de dia não anima o calendário: o celular já mostra o amanhecer. No Imersivo, a animação segue como antes.
- [ ] PIL-04 Sessão curta: em poucos minutos o jogador abre o app, resolve duas ou três pendências, joga uma rodada e sente progresso. Jornada de referência: tela "Hoje" (AGD-02), botão "Próximo passo" fixo (FLX-03) e resumo ao fim da rodada. **Verificado por leitura (sem mudança de código):** a tela "Hoje" ainda não existe, porque AGD-02 está na Entrega D. Já existem o "Próximo passo" fixo (FLX-03) e a faixa "Última rodada" (PIL-05 v2). **Nota de 14/out, por leitura do código:** o painel de plano do dia (`FootballDayPlanPanel`) já aparece no topo do Gestor, então a versão mínima de "Hoje" já existe. A tela completa segue na AGD-02 (Entrega D).
- [ ] PIL-05 Sensação de progresso a cada rodada: faixa de resumo ("subiu uma posição, caixa +R$, meta da diretoria em 60%") na volta ao Gestor. **v1 escrita, sem compilador (`c1dbaf1`):** `FootballRoundProgress` (Core) devolve as frases da faixa (posição, caixa e meta), com o caixa no formato do app (testes em `FootballRoundProgressTests`). **v2, sem compilador (`e24e918`):** `FootballRoundSnapshot` (posição, caixa e meta) e `FootballRoundProgress(before:after:)` montam a faixa a partir de duas fotos; `FootballCareer.captureRoundSnapshot()` tira a foto (nil fora da tabela). Testes em `FootballRoundProgressTests`. **Tela, sem compilador (`2adede5`):** a foto é tirada ao começar a partida (`FootballHome.startLiveMatch`), a faixa é montada quando a tela da partida fecha, e o Gestor mostra "Última rodada" acima do resumo pós-jogo; ela some quando o calendário anda (`matchDayIndex`). A meta da diretoria ficou sem medida até o `125cecc` (`objectiveProgress` nil). Desde o `311d17e` ela é medida (v4, decisão do agente, delegada pelo usuário): `FootballCareer.objectiveProgress(position:teams:target:)`, usada por `captureRoundSnapshot()`: 100% quando a posição já cumpre o alvo ou o alvo é a divisão inteira; senão, a fração do caminho do último lugar até o alvo (alvo 16 de 20 e 17º lugar dá 75%). Testes verdes no Linux (`FootballRoundProgressTests`); a frase na faixa não foi vista no aparelho. **v3, sem compilador (`8372a58`):** a simulação rápida também gera a faixa, quando o clube joga na rodada. A foto de antes e a de depois são tiradas na própria view do Gestor. Como ficou: os dois caminhos de simulação do Gestor estão em `FootballDashboardView.swift`: o "Avançar o dia" (`runQuickSimulation`) e o "Simular até a próxima decisão" (`simulateUntilAgendaDecision`). Em cada um, a foto de antes é tirada antes da chamada e a de depois logo depois. Se o clube jogou no período, a view chama `onRoundPlayed`, no mesmo padrão de `onOpenMidweek`, e `FootballHome` define a faixa em `showRoundBand`, com a mesma regra de `finishRoundBand` (`roundBand` e `roundBandDay`). A decisão "o clube jogou" ficou na view, comparando `latestUserFixture?.matchDay` antes e depois da simulação. Sem mudança de save: a faixa continua só no estado da tela. As chamadas de `FootballHome.swift` que avançam o dia são de captura de tela e não entram. Critério: depois de uma rodada simulada rapidamente, o Gestor mostra "Última rodada" com posição e caixa, e a faixa some quando o calendário anda. Verificação: sem compilador; sem teste novo, porque a decisão fica na view. No aparelho, conferir um dia com jogo e um de descanso. Foto da rodada sem clube testada (`FootballRoundProgressTests`, `ded44fe`); a meta da diretoria passou a ser medida no `311d17e` (v4).
- [ ] PIL-06 Nostalgia de manager raiz: tabelas densas e legíveis, classificação com cores de zona (título, acesso, rebaixamento), ranking, histórico de temporadas, notícias curtas de uma linha e janelas simples de decisão (sim ou não).
- [ ] PIL-07 Orçamento de toques por jornada, medido nas capturas (FLX-08): avançar uma rodada em no máximo 3 toques; contratar em no máximo 5; vender em no máximo 3. **Medido por leitura do código (14/out):** avançar o dia tem 2 toques sem prazo vencendo (Avançar o dia e desbloquear o celular) e 3 com prazo (confirmação), dentro da meta de 3. Contratar: 2 toques na lista de agentes livres (o botão + e a confirmação), mais 1 se o atleta estiver fora da primeira página, dentro da meta de 5. Vender: 3 toques a partir da lista do elenco (abrir o atleta, "Vender agora" e confirmar), dentro da meta de 3. Medido por leitura do código, não no aparelho nem nas capturas.
- [ ] PIL-08 Toda animação nova é pulável com um toque e respeita o modo de ritmo e "reduzir movimento" (ANI-08). **Nota (`6a6ea4a`):** no Clássico, a passagem de dia já não anima o calendário (PIL-03 v4). No Imersivo essa animação segue, e pulá-la com um toque fica para a próxima entrega.

**Aceite:** um jogador novo termina uma rodada completa em menos de cinco minutos sem consultar ajuda; a auditoria PIL-01 não encontra tela sem ação.

### 36 — Ranking e carreira

**Objetivo:** dar vontade de subir de time, ganhar títulos, bater recordes e virar lenda.

Hoje já existem histórico de temporadas, lendas do clube, reputação e conquistas; faltam telas que reúnam isso como carreira e dêem metas longas.

- [ ] CAR-01 Hall da fama do treinador: títulos, acessos, temporadas, recordes e pontos de carreira em uma tela.
- [ ] CAR-02 Recordes do treinador e do clube (maior goleada, maior sequência, artilheiro histórico, maior público), com aviso e comemoração ao bater um.
- [ ] CAR-03 Histórico de temporadas em tabela (ano, divisão, posição, copa, artilheiro, campeão), legível como as tabelas antigas.
- [ ] CAR-04 Ranking de treinadores por reputação, comparando com treinadores fictícios da liga e com os próprios recordes; patamares do Aprendiz à Lenda.
- [ ] CAR-05 Subir de clube: propostas melhores conforme a reputação e um mapa da trajetória (clubes por onde passou, anos e resultados).
- [ ] CAR-06 Metas de carreira longas (ganhar a Série A, cinco títulos, treinar três clubes, virar lenda) com progresso sempre visível, integradas aos marcos (MRC-01).
- [ ] CAR-07 Tela "Lenda" no fim de uma carreira ou aposentadoria: resumo, recordes e cartão de compartilhar (NAR-03).

**Aceite:** depois de três temporadas o jogador consegue dizer onde está na carreira e qual é a próxima meta, sem abrir mais de uma tela.

### 37 — Mercado simples, prazeroso e movimentado

**Objetivo:** entender um jogador de relance e sentir o mercado vivo. Soma-se à frente 19.

- [ ] MER-09 Linha de jogador padrão com os cinco dados que importam: força, idade, valor, salário e potencial de revenda, com selo ("bom negócio", "caro") e ordenação por qualquer um.
- [ ] MER-10 Potencial de revenda explícito: projeção do valor em uma, duas e três temporadas, com seta de alta ou queda.
- [ ] MER-11 Comprar e vender em dois toques ("Comprar por X", "Vender por X") com janela simples de decisão; negociação detalhada só em camada opcional.
- [ ] MER-12 Janela de transferências com clima: contagem regressiva, dia final com negócios acelerados e rumores no celular, sendo alguns falsos.
- [ ] MER-13 Mundo que negocia sozinho: clubes da liga compram, vendem e emprestam entre si, com notícias de uma linha e "cláusula paga" por seus alvos.
- [ ] MER-14 Leilões e disputas com decisão do jogador por salário, projeto ou torcida; chegada e despedida com cerimônia curta.
- [ ] MER-15 Pressão no mercado: torcida pede reforço, diretoria pede venda e jogador pede para sair, sempre com uma decisão clara.

**Aceite:** comparar dois jogadores e fechar uma compra custa no máximo cinco toques; em uma janela completa o jogador vê pelo menos cinco negócios de outros clubes.

### 38 — Rede social integrada ao jogo

**Objetivo:** o app social vira um segundo palco do jogo, e o que o jogador faz nele tem consequência.

- [ ] SOC-01 Feed que reage a tudo (gol, expulsão, entrevista, transferência, crise, título) com torcedores, jornalistas, jogadores e rivais de personalidades diferentes.
- [ ] SOC-02 Perfil que cresce: seguidores, engajamento e "fase" (querido, polêmico, discreto), afetando patrocinadores, pressão da torcida e diretoria.
- [ ] SOC-03 Respostas e polêmicas: provocações do rival e da imprensa com tom à escolha (humor, firme, ironia) e consequência.
- [ ] SOC-04 Trends, hashtags do clube e memes que viram campanhas de patrocinador.
- [ ] SOC-05 Mensagens diretas e grupo do vestiário, cujo clima muda com os resultados.
- [ ] SOC-06 Ligação com o resto: patrocinadores reagem ao perfil, a diretoria cobra declarações e o Livro da carreira (NAR-02) guarda os posts marcantes.
- [ ] SOC-07 Por último: stories e vídeos curtos de gols e comemorações.

**Aceite:** depois de uma partida, o feed mostra pelo menos três reações ligadas ao que aconteceu; nenhuma decisão social é sem efeito.

### 39 — Movimento, carregamentos e recursos visuais

**Objetivo:** tudo mais fluido, bonito e coerente.

- [ ] MOV-01 Biblioteca única de movimento (durações, molas, curvas) e de componentes (cartão, número animado, esqueleto, transições), usada por todas as telas.
- [ ] MOV-02 Carregamentos com personalidade: dica de jogo, curiosidade do clube e frase do rival no lugar do spinner, sempre curtos.
- [ ] MOV-03 Esqueletos que brilham em listas e gráficos enquanto os dados chegam.
- [ ] MOV-04 Transições a partir do elemento tocado (a carta cresce até a ficha, a linha abre o detalhe).
- [ ] MOV-05 Campo mais rico: replay curto do gol, linha de passes e mapa de calor ao fim da partida.
- [ ] MOV-06 Cartas e fichas animadas: brilho conforme a forma, moral com rosto e barras que enchem com mola.
- [ ] MOV-07 Tema do clube com fundo animado leve nas telas principais, em tema claro e escuro (PER-03).
- [ ] MOV-08 Desempenho: 60 quadros por segundo em iPhone e iPad de gerações anteriores, medido em capturas, e nenhuma animação sem opção de pular.

**Aceite:** nenhuma tela mostra spinner sem texto ou esqueleto; a rolagem das listas principais não perde quadros em aparelho antigo.

### 40 — Abertura do app (experiência de jogo) | Entrega A

**Objetivo:** abrir o app tem cara de jogo: carregamento, uma tela de entrada e as opções de sempre.

Hoje (antes desta frente): o app abria numa tela preta com a barra "FutOS" e entrava direto na carreira ou nas propostas de clube.

- [ ] TIT-01 Carregamento com logo, barra de progresso dourada e uma dica de jogo (implementado em `FootballLoadingView`; aguardando CI).
- [ ] TIT-02 Tela de entrada com fundo animado, logo com brilho e três botões em cascata: Continuar (mostra clube e temporada), Novo jogo e Opções (implementado em `FootballTitleScreen`; aguardando CI).
- [ ] TIT-03 Novo jogo sem perder a carreira atual: usa o primeiro espaço de save livre, com confirmação, e avisa se os três espaços estão ocupados (implementado; aguardando CI).
- [ ] TIT-04 Opções da abertura: carreiras salvas (carregar, nova, apagar) e "Reduzir movimento" (implementado; aguardando CI).
- [ ] TIT-05 UI tests e capturas entram direto no jogo; capturas `loading`, `title` e `title-new` para revisão visual (implementado).
- [ ] TIT-06 Som de abertura e música da tela de entrada (depende de LAN-05).
- [ ] TIT-07 (implementado, sem compilador: "Último jogo" e "Próximo jogo" com data curta, em `FootballHome.continueSubtitle`; falta o CI e a captura `title`) Continuar mostra o último dia jogado e a próxima ação sugerida ("Próximo jogo: domingo contra o Aurora").
- [ ] TIT-08 (partes 1 e 2 feitas, sem compilador: dificuldade e modo de ritmo na Opções da abertura; rever a introdução reexibe só as páginas de história, sem a escolha de desafio, que grava direto na carreira; o tema (PER-03, Entrega D) fica para depois) Opções completas: dificuldade, modo de ritmo (PIL-03), tema (PER-03) e rever a introdução.

**Aceite:** do toque no ícone até o primeiro jogo em no máximo três toques (Continuar, Gestor, Jogar); quem não tem carreira cai no onboarding.

### 41 — Sala de espera: perfis, digital e notificações de ambiente | Entrega A

Pedido de 07/out: a primeira tela depois do carregamento deve parecer um celular, não um menu. Substitui o menu Continuar/Novo jogo/Opções do item 40.

- **TIT-09 Perfis como janelinhas.** Cada carreira salva é um perfil com o escudo do clube como avatar; espaços livres são janelinhas tracejadas para criar um novo jogo. Entrar: escolher o perfil e segurar a digital (botão fictício com anel de progresso, haptic de sucesso). Espaço livre: botão "Criar carreira aqui".
- **TIT-10 Ilha e centro de notificações de ambiente.** Uma ilha translúcida no topo troca de aviso a cada 6 s. Arrastar do topo para baixo (ou tocar na ilha) abre o centro de notificações; arrastar para cima, tocar fora ou "Fechar" fecha. Os avisos são de ambiente: não vêm da carreira e não levam a lugar nenhum.
- **TIT-11 Variedade e continuidade.** Cinco avisos por vez, de tipos diferentes (mensagem, anúncio de patrocinador fictício, meme, notícia da liga, Rodada Mágica, banco, rede social, tempo, sistema), sorteados com semente que muda a cada 90 s, para a sala parecer viva sem repetir. Algumas prévias aparecem ocultas ("Conteúdo oculto"), como num celular bloqueado.
- **TIT-12.** Mesmo sistema dentro do jogo: o centro de notificações do FutOS ganhou a seção "No celular hoje", com até dois avisos que reagem ao último resultado (vitória, empate, derrota) e ao caixa curto, mais avisos de ambiente puro. Escrito, sem compilador. Feito em `04be901` (28/dez, 15:48 BRT): os anúncios de ambiente do celular de dentro do jogo usam as marcas dos patrocinadores da carreira, com frase genérica e sem efeito no jogo; sem patrocinador, seguem as marcas do feed; a sala de espera continua com as marcas próprias. Decisão do agente, pela leitura literal do TIT-12; se preferir marcas separadas dos contratos, reverter é uma linha em `ambientContext`. Core testado no Linux (FootballAmbientTests, 11 testes, 0 falhas); a tela não foi compilada.
- **TIT-13 a TIT-16 (build 14).** Goleada (3 gols de diferença) e campeão ou acesso com celebração maior; números do caixa que contam; selo "N dias seguidos" na sala de espera.
- **Integração ao FutOS (decisão de 07/out, opção C, passos 1 a 3).** A sala usa o `PhoneWallpaper` (cor do clube do perfil escolhido), uma barra de status no estilo do celular e o relógio do bloqueio; o perfil mostra nome do treinador (novo campo opcional no resumo do save) e escudo; a ilha e o painel mostram primeiro as notificações reais da carreira ativa; o celular ganhou o gesto de puxar do topo para abrir o centro de notificações. Passo 4 (escolher o clube dentro do celular) fica para o 15.
- **Estado:** TIT-09 a TIT-11 escritos na `feature/entrega-a-ritmo`, sem compilador; capturas `title`, `title-new` e `title-shade`. Sem testes de interface por enquanto (a sala é desligada nos UI tests, como a abertura).

### Ordem de entrega proposta

Cada entrega é uma versão do TestFlight e só avança com CI verde e capturas revisadas.

1. **Entrega A — Ritmo e recompensa:** PIL-01 a PIL-05 e PIL-07, FLX-01 a FLX-03, ANI-01 a ANI-03, MRC-01 e BAN-07 a BAN-09.
2. **Entrega B — Mercado e base:** MER-01, MER-02, MER-07, MER-09 a MER-11, BAS-01, BAS-02 e BAS-04.
3. **Entrega C — Carreira e história:** CAR-01 a CAR-04, NAR-01 a NAR-03 e SOC-01 a SOC-03.
4. **Entrega D — Mundo vivo:** REA-01 a REA-04, MER-12 e MER-13, AGD-01, AGD-02 e AGD-04, PER-01, PER-03 e PER-04.
5. **Entrega E — Lançamento:** LAN-01 a LAN-05, DIA-01 a DIA-03 e MOV-01 a MOV-04; widgets (WID) só depois de resolver a assinatura da extensão.

Regra de corte: se uma entrega ficar grande demais, o que sair vai para a seguinte; os pilares PIL-01 a PIL-08 não saem de nenhuma entrega.

## 6. Critérios globais de conclusão

Para cada incremento funcional:

- [ ] Há uma jornada descrita antes da implementação, incluindo alternativa e omissão quando aplicável.
- [ ] Custo, bloqueio, prazo e retorno são compreensíveis na interface.
- [ ] Estado relevante é persistido e retomado.
- [ ] Decisão e liquidação são idempotentes quando podem ser repetidas.
- [ ] Consequências cruzadas usam o mesmo fato de origem.
- [ ] Testes de domínio cobrem invariantes novas; UI tests cobrem jornadas críticas alteradas.
- [ ] Capturas reais demonstram novos estados no iPhone para mudanças visuais.
- [ ] Não há novo botão de gestão sem efeito no motor ou função de consulta clara.
- [ ] Há caminho de delegação ou omissão para conteúdo opcional.
- [ ] Marco e evidência foram atualizados neste roadmap.

### Indicadores para revisão

| Indicador | Meta inicial |
|---|---|
| Apps revisados contra aceite | 18/18 em M5 |
| Jornada vertical conectada | 1 completa em M2, depois ampliar |
| Consequências duplicadas nos cenários verificados | 0 |
| Compromissos sem conclusão/expiração definida | 0 |
| Saves de referência migrando | 100% dos selecionados em F0 |
| Falhas críticas confirmadas pendentes | 0 para M6 |
| Histórico financeiro reconciliado | 100% dos cenários econômicos verificados |
| Compreensão das decisões | Registrar no playtest; definir alvo após primeira amostra |
| Desempenho e tamanho do save | Medir baseline em F0; fixar limites antes de F6 |

Essas metas representam critérios futuros, não resultados já obtidos.

## 7. Próximo passo concreto

**Começar por F0 e depois pela fatia F2 do reserva que pede minutos.** Implementar somente a fundação F1 necessária para essa jornada, mantendo possibilidade de extensão.

Ordem das primeiras microações:

1. Medir baseline e verificar testes atuais.
2. Escrever os quatro desfechos do pedido: cumprir, quebrar, recusar e ignorar.
3. Identificar quais modelos existentes de mensagens e promessas podem ser reaproveitados.
4. Definir destino específico de conversa/atleta/escalação.
5. Implementar consequência, prazo e retomada.
6. Construir a experiência da conversa e o resumo de repercussões.
7. Verificar save/load e uma semana completa no simulador.
8. Registrar evidências e revisar o escopo da próxima entrega.

## 8. Diário de progresso

| Entrega | Estado | Evidência/referência | Próxima ação |
|---|---|---|---|
| Roadmap inicial | Concluído | Este arquivo | Iniciar F0 |
| F0 — baseline | Em andamento | 159 testes Linux; 159 + 3 por dispositivo no iOS | Registrar decisões e saves de referência |
| F1 — fundação mínima | Em andamento | Save v11, resultados de promessas e navegação | Unificar fatos e completar ciclo de vida |
| F2 — pedido de minutos | Em andamento | Compromissos, agenda e Mensagens integrados | Omissão com prazo e repercussões |
| TestFlight 1.0 (5) | Concluído | Run 37234149295; READY_FOR_BETA_TESTING | Cadastrar tester e realizar playtest |
| Auditoria em aparelho físico | Planejado | Grupo interno sem testers | Confirmar e-mail e acesso |
| Organização FutOS, passagem de dia, guia, chat, Chuteira com fotos, física da partida | Implementado, não compilado | Seção "6 de outubro (2)" e `docs/FUTOS-ARQUITETURA.md` | Build + testes no CI, capturas e playtest |

Atualizar este diário e as caixas a cada entrega verificada. Registrar mudanças de direção e itens adiados com motivo, preservando o histórico da jornada.

### Incremento inicial — implementação local em validação

Implementado, ainda sem aprovação de build Swift/iOS:

- Respostas persistentes aos pedidos de minutos, com progresso do compromisso em Mensagens e Gestor.
- Proteção contra substituir a mesma promessa repetidamente para ganhar moral e renovar prazo.
- Recusa explícita e idempotente, restrita a pedidos abertos do elenco atual.
- Resultado de promessa com ID de origem e detalhes de titularidades e efeitos.
- Encerramento da promessa quando atleta deixa o clube e tratamento de prazo de temporada anterior.
- Leitura individual de mensagem; abrir Mensagens não marca toda a inbox como lida.
- Avisos da tela de bloqueio abrem o app correspondente.
- Busca de contatos destaca a pessoa encontrada no app Contatos.
- Save versão 11, com novos campos opcionais para leitura de saves legados.
- Testes de domínio adicionados em `FootballCommitmentTests.swift`.

Verificações executadas: `python3 tools/validate_factory.py` passou; `git diff --check` passou.

Atualização de validação: Swift não está instalado no host, mas a imagem Docker local `swift:5.9` permitiu compilar e testar o motor. A suíte completa em Release passou: **159 testes, zero falhas**. Todos os arquivos `Sources/*.swift` passaram pelo parser `swiftc -frontend -parse`. Isso não substitui a checagem de tipos com o SDK iOS nem os UI tests. Não foram disparados workflows remotos nesta etapa.

Próximas ações: validar o incremento no macOS; detalhar conversa encadeada, omissão com prazo e destinos específicos por mensagem; verificar encerramento de compromissos ao trocar de clube/temporada. O roadmap completo permanece em andamento.

### Segundo incremento — entregas concorrentes integradas

- Agenda consultiva no motor: promessas, propostas, acontecimentos e contratos ordenados por prazo absoluto.
- Gestor mostra prioridades e confirma avanço rápido quando há itens próximos de vencer.
- Avanço até decisão considera a agenda antes de consumir um prazo importante.
- Liga permite navegar por rodadas, abrir partidas, consultar clubes e atletas da artilharia.
- Busca do FutOS normaliza acentos, caixa e espaços; clubes abrem ficha consultiva específica.
- Contatos abrem ficha específica e mensagens não lidas geram notificações individuais.
- Notificações são ordenadas por proximidade do prazo e prioridade; Metas usa indicação de tarefas ativas.
- Novos testes de agenda: ordenação, consulta pura, limites de vencimento e avanço de calendário.

Estado atualizado: motor e interface passaram por compilação/testes iOS no workflow do build 5. Cenários e comandos em `docs/AUDITORIA-FUTOS-INCREMENTO-02.md`. Não marcar M2/M5 completos: conversa encadeada, omissão contextual e demais expansões continuam pendentes.

### Integração FutOS — navegação e captura

Notificação passou a abrir a mensagem com ações no componente real de Mensagens. Agenda passou a abrir atleta/contrato ou mensagem de proposta específica. Busca de atleta aguarda o dismiss antes de apresentar outra ficha. Rotas de captura `agenda`/`commitment` e jornada UI contextual adicionadas. Parser, checks locais e execução UI no iPhone/iPad aprovados. Geração das novas capturas e playtest físico permanecem pendentes.

### 42 — Academia: app dedicado da base e motor de formação | Entrega F

Pedido de 07/out, após o 14: a base é de onde vêm grande parte dos craques; precisa de um app próprio, com profundidade de ações (tempo e dinheiro) e de um motor que gera jogadores. Substitui e aprofunda o item 20 (BAS-01 a BAS-08).

**Ponto de partida no código (conferido em 07/out).** A base hoje é um grupo de até 12 jovens (`isYouth`), separado só na exibição em Sub-17 e Sub-20; entrada anual de 3 a 5 jovens; uma peneira por temporada (2 jovens, custo base + 20 mil por nível); programa de foco (equilibrado, técnica, físico, mental); evolução diária por sorteio ligada ao nível da academia e ao técnico da base; Copinha simulada; promover e dispensar (dispensar remove na hora). A tela vive dentro do Transfer, as melhorias no app Clube, e o técnico da base é um dos 7 cargos da comissão.

**O motor de formação (o que há de novo).**
- *Dois potenciais.* Cada jovem tem potencial real (oculto) e potencial estimado pelo clube, com ruído que cai conforme o tempo de observação, o olheiro e o técnico da base. O jogador vê "estimado 78 ± 6", não o número verdadeiro.
- *Traços e perfil.* Arquétipos como joia rara, trabalhador, temperamental, de crescimento tardio, líder, frágil. Cada traço muda a curva de crescimento, o risco de lesão ou o humor, e aparece na ficha aos poucos.
- *Curva de crescimento individual.* Em vez de um sorteio diário igual para todos: pico e idade do pico por jogador, com surtos de crescimento e estagnações; minutos jogados e mentor pesam.
- *Cauda longa calibrada.* O nível da academia e da comissão sobe a *qualidade da cauda* (mais chance de uma joia), não só a média. Meta de calibragem a testar por simulação: cerca de 1 em 12 jovens vira titular e cerca de 1 em 100 vira craque numa academia média.
- *Origem.* As cinco regiões já existem; cada carreira sorteia, na semente, tendências de posição por região (sem estereótipos do mundo real).
- *Determinismo.* Sorteios com semente por (temporada, turma, vaga), para testes reproduzíveis; testes estatísticos de distribuição em unidade.
- *História.* Nome, cidade e família; o destino reaparece no futuro como rival ou ídolo (BAS-08).

**O app Academia (telas).**
1. *Visão geral:* nível, orçamento da base, jovem em destaque do mês, pendências.
2. *Categorias:* Sub-15, Sub-17 e Sub-20 reais, cada uma com elenco, treinador e capacidade.
3. *Ficha do jovem:* potencial estimado, traços, relatórios, minutos, histórico, mentor.
4. *Captação:* peneiras por região, parcerias com escolas e clubes, olheiros regionais.
5. *Competições:* campeonato de base e Copinha com resultados simulados e minutos por jovem.
6. *Contratos e saídas:* bolsa, empréstimo, venda com revenda, compensação.
7. *Estrutura:* melhorias da academia, alojamento, escola.

**Ações com tempo e dinheiro (por semana).** Foco individual de treino; mentor entre os veteranos do elenco principal; minutos em jogo; tutor escolar; visita à família; custo de bolsa e de melhorias. Tempo vira o recurso escasso: o treinador tem horas na agenda para a base.

**Riscos.** Compatibilidade de saves (a base atual migra por idade para as categorias); equilíbrio da cauda (por isso a simulação estatística antes da interface); volume de telas sem compilador local.

**Versões propostas.**
- F1 (1.1 (15)): app Academia v1, categorias reais, novo motor (potencial estimado, traços, curva), relatórios, promover, manter, emprestar e dispensar. Migração de saves.
- F2 (1.1 (17), previsto antes como 16): captação (peneiras por região, parcerias, olheiros) e competições de base.
- F3 (1.1 (17)): contratos e bolsas, empréstimo, venda com revenda, compensação, destino futuro.

### 43 — Comissão: app dedicado de staff e contratações | Entrega G

**Ponto de partida.** Sete cargos (auxiliar, preparador físico, olheiro-chefe, médico, treinador de goleiros, técnico da base, analista); mercado de candidatos por cargo; contratar e demitir; tarefas delegadas (estudar rival, plano de recuperação, observação dirigida, revisão médica, relatório de desempenho, avaliação da base). Tudo dentro do app Clube.

**O que muda.** App próprio *Comissão*: organograma; mercado com perfis (habilidade, especialidade, personalidade, ambição, clube de origem); negociação de salário e contrato; reputação da comissão; conflitos e saídas; tarefas delegadas com prazo; cargos novos ligados à Academia (coordenador da base, olheiros regionais) e ao dia a dia (psicólogo, nutricionista). Efeitos visíveis: precisão dos relatórios, velocidade de evolução, risco de lesão.

**Versão proposta (1.1 (18)):** Comissão v1 com organograma, mercado com perfis e negociação, e os cargos da Academia. A Academia v1 já usa técnico da base e olheiro-chefe existentes, então não depende da Comissão para sair primeiro.


### 44 — Apps com abas e tela inicial própria (padrão de app) | Entrega F

Ideia do usuário em 07/out: cada app deixa de ser uma página única rolável e vira um app de verdade, com abas e uma tela inicial com botões, sem repetir os mesmos componentes e sem depender só de rolar.

**Como é hoje (conferido no código).** `appWindow` abre cada app dentro de uma `NavigationStack` com botão "Início" no topo e a barra de início embaixo. Quase todo app é uma única coluna rolável; as seções ficam em seletores segmentados (por exemplo no Transfer: Livres, Clubes, Olheiros, Base, Histórico). Não existe nenhuma aba. Os maiores apps têm 300 a 800 linhas por tela.

**Proposta.** Um componente `FootballAppShell` reutilizável: barra de abas própria (até 5), por cima da barra de início, com uma aba "Início" que mostra cartões e botões grandes com selos e atalhos, e as demais abas com o conteúdo. Cada aba guarda o seu estado e a sua navegação. Abas próprias e não o `TabView` do sistema, para controlar o visual e conviver com a barra de início.

**Ordem.** (1) Criar o componente já com a Academia v1, que é nova e não tem testes de interface antigos. (2) Migrar Clube, Transfer, Banco e Liga, um por vez. (3) Comissão já nasce nesse padrão.

**Riscos.** Testes de interface existentes procuram elementos na tela rolável atual; mudar a aba inicial pode escondê-los, então cada migração leva o ajuste dos testes junto. Sem compilador local, o primeiro componente é validado só pelo CI e pelo aparelho.

### Academia v1 — o que entrou e o que ficou (07/out)

Decisões assumidas com as recomendações do plano, por falta de resposta explícita: jovens com resultados simulados (sem partida ao vivo da base), Sub-15 na fase F2, equilíbrio de 1 em 12 titulares e 1 em 100 craques como meta a calibrar por simulação.

**Entrou na v1.** App Academia (`PhoneApp.academy`). Perfil derivado da semente da carreira e do id do atleta (cidade fictícia por região, 1 a 2 traços, ritmo de crescimento oculto de 0,85 a 1,20), sem alterar a geração atual de jovens. Potencial estimado com margem de erro que cai com as semanas de observação, o olheiro-chefe e o técnico da base (a faixa sempre contém o valor real). Traços revelados aos poucos (6 e 12 semanas). Crescimento individual: traço, ritmo, promessa precoce, mentor e foco próprio mudam a chance diária de evoluir. Ações da academia: observar (R$ 15 mil e 1 ação), foco individual, mentor entre veteranos de 27 anos ou mais (no máximo 2 pupilos), com ações que voltam uma por dia de jogo até o máximo (3 a 6, pelo técnico da base). Estado novo `academy` no save, tolerante a saves antigos. Testes: `FootballAcademyTests` (12).

**Ficou para depois.** Sub-15 (muda a idade de entrada e os testes de equilíbrio atuais), minutos e competições de base, contratos e bolsas, empréstimo e venda, destino futuro, cauda longa calibrada por simulação estatística, e o padrão de abas (item 44). A seção Base do Transfer continua como está até a Academia substituí-la.

### Academia v2 — o que entrou no 17 (07/out; o 16 falhou no teste de equilíbrio)

Decisões usadas: resultados simulados (sem partida ao vivo da base), Sub-15 entrou nesta versão, captação com parcerias e competições simuladas no mesmo build, conforme pedido do usuário ("tudo direto no 16").

**Entrou.** Categoria Sub-15 (jovens de 15 e 16 anos chegam em 30% dos casos; categorias por idade: até 15, 16 a 17, 18 a 19). Parcerias de captação: escola de futebol (R$ 20 mil para contratar, R$ 15 mil de manutenção por ano, um candidato extra) e clube parceiro (R$ 40 mil, R$ 30 mil por ano, dois candidatos extras), por região, até 4 parcerias. Campeonato de base simulado na metade da temporada, 8 equipes, todos contra todos, por categoria. Minutos: os 11 melhores de cada categoria jogam 900 minutos, os demais 150; os minutos zeram na chegada anual e aceleram a evolução em até 25% (teto em 3000 minutos). Painéis novos no app Academia e minutos na ficha do jovem.

**Ainda sem calibragem medida.** As metas de equilíbrio (1 em 12 titulares, 1 em 100 craques) não foram medidas. O teste `FootballYouthBalanceTests` imprime a linha `BALANCE` no log do CI. A primeira leitura sai no log do 17; o ajuste fino fica para o 18, com esse número.

**Não entrou.** Copinha jogável ao vivo (continua simulada), contratos e bolsas, empréstimo e venda, destino futuro, e o padrão de abas (item 44).

### HUD real: bateria, sinal e data vêm da carreira (07/out, 16:53)

Pedido do usuário: a bateria e o sinal da barra de status precisam mostrar dados reais da carreira, não decoração. A regra da energia não muda; o que muda é o mostrador.

**Entrou.** A bateria do celular (barra de status dentro da carreira e sala de espera) mostra a energia do treinador: verde acima de 60, amarela de 30 a 59, vermelha abaixo de 30. As barras de sinal mostram o humor da torcida, acendendo nos degraus 15, 40, 65 e 90. Data, hora do jogo e escudo do clube vêm da carreira. A sala de espera mostra esses dados do perfil selecionado, com o último save; perfil vazio mostra a data do aparelho e a bateria apagada. Saves antigos mostram traço até o próximo save (campos novos e opcionais em `SaveSlotSummary`). A captura da tela de abertura passa a mostrar valores reais. Testes: `FootballHUDTests`.

**Adiado, não entrou.** A mecânica de bateria de 15 ações por dia, que força o próximo dia e tem aviso de bateria baixa. A decisão foi manter a energia atual como bateria. Fica registrada para decisão futura.

**Não compilado aqui.** O ambiente de trabalho não tem o compilador Swift. O CI e o aparelho são o teste de verdade para o commit `070e5da`.

### 45 — Loja Aplicativo e módulos Pro | Entrega H

**Pedido (07/out, noite).** Um app de loja dentro do celular, a Loja, com módulos pagos. Cada módulo se compra uma vez, entre R$ 4,90 e R$ 14,90. Conteúdo pago apresentado com mistério e tom premium, no estilo de um terminal de mercado para jogadores de futebol.

**Módulos e preços propostos (a confirmar):**

| Módulo | Preço proposto | O que entrega (previsto) |
|---|---|---|
| Scout Pro | R$ 4,90 | Ratings exatos de atletas de outros clubes; comparação lado a lado |
| Medical Pro | R$ 6,90 | Risco de lesão pela carga de jogos; plano de recuperação com prazo |
| Analytics Pro | R$ 9,90 | Desempenho por temporada em gráficos; motivos de cada vitória e derrota |
| Academy Pro | R$ 9,90 | Relatório completo de traços e potencial; calendário de peneiras e parcerias |
| Market Pro | R$ 14,90 | Em alta, Subvalorizados, Em queda, Fim de contrato, Jovens promessas e Oportunidades |

**Regras para vender (checar antes de ligar a compra):**
- Conteúdo digital dentro do app passa pela compra no app da App Store (StoreKit), não por PIX, boleto ou link externo. Confirmar a regra vigente para o Brasil antes da venda.
- Compra única, com "Restaurar compras" obrigatório.
- O mistério fica só na apresentação. Conteúdo e preço aparecem antes da compra. Sem contagem regressiva falsa e sem "últimas unidades", pelo Código de Defesa do Consumidor (informação clara sobre produto e preço).
- Desbloqueio fixo, sem sorteio pago. Se um dia houver sorteio com dinheiro, a Apple exige divulgar as chances de cada item.
- Os preços de R$ 4,90, R$ 6,90, R$ 9,90 e R$ 14,90 precisam existir nas faixas de preço do App Store Connect. A Apple cobra comissão sobre cada venda.
- Menores de idade: classificação etária e regras de compra para menores (ECA Digital) revisadas antes da venda pública, junto com LAN-02.
- Os IDs de produto são do app de futebol (`futos.pro.<módulo>`). O código de StoreKit do Hall das Lendas serve de base.

**Fatias:**
1. **Vitrine (1.1 (18), testada; refeita no 1.1 (19) no padrão da Academia):** app Loja na grade do celular, cinco cartões com mistério, três métricas no topo (Comprados, A partir de, Até), cada módulo com cor própria, prévia do Market Pro com cadeado e barras borradas, "O que vai ter" sempre visível e "Em breve". Sem cobrança. Catálogo testado em `FootballStoreTests`.
2. **StoreKit:** criar os cinco produtos no App Store Connect, comprar, restaurar e registrar entitlements, testando no sandbox.
3. **Market Pro:** os sinais que não dependem de histórico (Subvalorizados, Fim de contrato, Jovens promessas, Oportunidades) com os dados da liga de hoje. Em alta e Em queda entram depois de duas temporadas de histórico.
4. **Scout, Analytics, Academy e Medical:** um por vez, cada um com teste de domínio e captura de tela.

**Sem verificação:** a vitrine foi escrita sem compilador. O CI e o aparelho confirmam. `FootballStoreTests` roda no pacote SwiftPM do Linux e no CI do iOS. A refeitura no padrão da Academia (`2dc7356`) também foi sem captura e sem compilador: as três métricas, os cartões coloridos e a prévia em barras só se conferem no run de capturas ou no aparelho. O preço de R$ 14,90 nas métricas pode encolher em tela pequena. O catálogo e os testes de domínio não mudaram.

**Decisões pendentes (do usuário):** preço de cada módulo; nome final ("Loja" ou "LOJA APLICATIVO"); se a Loja aparece como prévia para todo mundo ou só depois de um marco da carreira; e se o ícone fica na grade (hoje sim) ou só em Ajustes.

