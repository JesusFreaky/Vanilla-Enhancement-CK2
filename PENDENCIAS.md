# Pendencias da juncao do Vanilla Enhancement

Copia com o Flogi's Techmod, de 2026-12-23. A versao sem ele continua em `Vanilla Enhancement - CleanSlate`, para comparar.

## Teste no jogo

Primeiro teste em 2026-12-23: 1066 a 1080, em modo observador no ultimo save. Abriu, rodou e salvou sem travar, cerca de 15 segundos por ano. Corrigido depois dele:

- Uma linha solta em `common/static_modifiers.txt` fazia o jogo descartar os 146 bonus de cultura. O teste rodou sem eles.
- Bonus de terreno e revolta: ao chegar no nivel 5, o do nivel 4 continuava somando.
- Bonus das construcoes da capital: so para governantes. Antes, toda a corte tambem recebia (como no Techmod original), o que enchia o save.
- Tracos `minus_4` e `minus_6`, que nao existem, sairam das listas. Quatro bonus de opiniao de linhagens passaram a existir.

Ainda sem olhar por um jogador: janela de tecnologia, lista de construcoes, contratacao de sequitos, conversao republica/monarquia, limite de 3 estilos de vida e segunda linhagem forjada.

Avisos do registro que podem ficar: capacetes 3D que nao existem em nenhum dos mods, muralhas historicas sem a construcao anterior e eventos sem imagem.

## Techmod

- Construcoes: 760 novas (`common/buildings/110_techmod_*.txt`) e 761 do CleanSlate ajustadas, com os custos, bonus e tecnologias do Techmod.
- Tecnologias: 21, em vez de 18. Infantaria virou leve e pesada; Templos e Administracao da corte sao novas.
- Tropas: besteiros e berserkers, com sequitos, taticas e bonus de terreno. 77 companhias de mercenarios.
- Leis de economia e de justica, com os votos do conselho.
- Emprestimos, investimentos e o traco de agiota. O traco dos judeus da +30% de imposto, como no original.
- Regras de jogo: sequitos (Techmod, CK2Plus ou jogo original), leis, investimentos e revoltas.
- Bonus da capital, de terreno e de revolta: conferidos uma vez por ano. No original eram checados o tempo todo, em todos os personagens e condados. Um bonus pode levar ate um ano para aparecer depois da obra.
- Fora: a regra que escolhia o mapa (CK2Plus e HIP), porque so existe o mapa do CleanSlate, e os 3 sequitos sicilianos e 4 desligados do CK2Plus.
- Fora: as 11 construcoes de pilar "vazio"; o jogo atual ja desliga o pilar de quem nao segue a religiao.
- Mantido do CleanSlate: eventos mongois e Roma.
- Corrigido do original: quarteis e guardas das estepes em cidades e templos pediam uma muralha de castelo e nunca passavam do primeiro nivel; a decisao de investir testava o governante no lugar errado; 7 imagens de evento que nao existiam.
- Conferir no jogo: janela de tecnologia (21 linhas), lista de construcoes, icones das tropas especiais, contratacao de sequitos, as duas leis novas e o equilibrio de ouro e tropas.

## Escolhas aplicadas

- Conselheiros mais rapidos que o jogo original e mais lentos que no VE. O atributo ajuda ate 40 (no CleanSlate parava em 22). Tempo medio base, em meses:

| Conselheiro | Evento | CleanSlate | VE | Agora |
|---|---|---|---|---|
| Intendente | 920 | 360 | 180 | 270 |
| Intendente | 20214 | 240 | 340 | 290 |
| Intendente | 923 | 480 | 240 | 360 |
| Intendente | 924 | 120 | 240 | 180 |
| Intendente | 925 | 600 | 120 | 120 |
| Intendente | 20206 | 500 | 600 | 550 |
| Intendente | 20208 | 120 | 60 | 90 |
| Capelao | 900 | 960 | 420 | 360 |
| Capelao | 901 | 120 | 60 | 90 |
| Capelao | 902 | 120 | 160 | 140 |
| Capelao | 20037 | 240 | 340 | 290 |
| Capelao | 906 | 240 | 120 | 180 |
| Capelao | 20040 | 220 | 120 | 170 |
| Marechal | 938 | 240 | 120 | 180 |
| Marechal | 939 | 1000 | 500 | 750 |
| Marechal | 941 | 120 | 100 | 110 |
| Marechal | 20221 | 120 | 60 | 90 |
| Mestre espiao | 929 | 120 | 100 | 110 |
| Mestre espiao | 932 | 180 | 120 | 150 |
| Mestre espiao | 935 | 240 | 180 | 210 |
| Mestre espiao | 936 | 240 | 180 | 210 |
| Chanceler | 910 | 100 | 50 | 75 |
| Chanceler | 913 | 360 | 100 | 60 |
| Chanceler | 916 | 120 | 100 | 110 |

- Sucessao: gavelkind so para pagaos tribais. Primogenitura e a lei padrao dos reinos feudais e das outras tribos. Quem ja tiver gavelkind passa para primogenitura ao carregar o jogo ou na virada anual (`events/ve_succession_events.txt`).
- Conversao entre republica e monarquia: `decisions/ve_government_decisions.txt` e `events/ve_government_events.txt`. So para jogadores.
  - Fundar republica: feudal, duque ou mais, independente, em paz, 500 de ouro, capital costeira, cidade propria na capital e foco em negocios (ou casta vaishya). Custa 500 de ouro e 250 de prestigio.
  - Restaurar a monarquia: lider da republica, independente, em paz, 10 anos de governo, 4000 de prestigio (nao gasta) e castelo proprio na capital. Vassalos perdem 50 de opiniao por 30 anos.
  - O titulo recebe a marca `ve_republic_abolished`, para os herdeiros nao voltarem a ser republica.
- Estilos de vida: limite de 3 por personagem, como no Mythological (`common/scripted_triggers/ve_lifestyle_triggers.txt`). Hermeticos e lojas guerreiras: com vaga, ganha mais um; sem vaga, troca um dos tres da sociedade. Quem ja nasce com mais na historia ou em eventos prontos nao perde nada.
- Linhagem forjada, como no Mythological: um jogador pode fundar uma de cada caminho (assassinato, guerra, paz, construcao, governo, familia, fe e tecnologia), e as hibridas ocupam dois caminhos. A primeira pede 5000 de prestigio, sem gastar, e cada uma concluida pelo personagem soma 5000 na seguinte. A IA continua limitada a uma.
- Casus belli, como no Mythological: Force Vassalization entrega o vassalo, conquista paga leva os baronatos do derrotado, decadencia e califado xiita prendem o derrotado, e faccoes de sucessao custam 200 de prestigio ao lider derrotado.
- Tecnologia: Francia, Germania e Italia comecam em 1/1/1 em 769, e depois o mundo todo sobe 0,7, em todas as datas, com piso 1,0. Ritmo de avanco igual ao do Mythological (`common/defines.lua`). A divisao da infantaria do Techmod foi mantida.
- Ambicoes: tres niveis (Light, Medium, Great), premio na dica e 12 novas (`ve_ambition*`). Ficaram de fora 7, de racas, magia e Pendragon.
- Focos: 6 acoes novas e eventos anuais (`ve_focus*`). Os de monstros foram reescritos ou tirados.
- Tracos: 476 reordenados em `common/traits/03_` a `19_` e 86 de evento escondidos do Ruler Designer. Nenhum valor mudou. A ordem nova quebra os saves antigos.
- RDU More Options: ouro, prestigio e piedade em tres niveis, exercito completo e cavalaria especial. Sem as tropas de monstros.
- Guia "How to Earn Special Traits" (`ve_trait_guide*`), sem os tracos do Mythos.
- Eventos: 4 janelas longas para textos cortados, e o evento VIETmisc.9045, sem texto, saiu do sorteio.
- Fora de proposito: buffs do Mythological em duelos e decisoes de contratar.
- Eventos de provincia do VIET: sorteio anual por condado (`events/ve_pulse_events.txt`), com a mesma frequencia media, para o jogo rodar mais leve.

### Sociedades (2026-12-24)

- Hermeticos: sistema do Mythological (`events/ve_hermetics_events.txt`, `mnm_hermetics*`).
- Sete seitas: moeda mais lenta e Tainted Touch no posto 3, com 30% de falha e recarga de 5 anos. Possessao, Dark Divorce, Dark Healing, Prolong Life e sacrificios tambem tem recarga ou limite (`ve_cult*`).
- Ordens religiosas: bonus maiores, custos menores e 4 poderes novos (`ve_faith*`). Novas: The Sufi Path (muculmanos) e The Hasidim (judeus), em `common/societies/ve_pious_orders.txt`.
- Mercadores: uma liga por grande regiao, com as mesmas regioes das guildas (`common/societies/ve_merchants.txt`, eventos VMER). Embargo nao atinge membro da mesma liga.
- IA (etapas 1 e 2 do Mythological, commit a296cc9b): investe ouro parado, cuida do conselho e contrata soldado, sacerdote, administrador e dama (`ve_ai_*`, eventos VAI). A lista de obras foi refeita para os custos e requisitos do Techmod. O VE nao tem as decisoes de contratar diplomata e espiao, entao essa parte ficou de fora.
- Guildas: o padrao e uma por grande regiao (Round Table, Sandpit, Ring of Honor, Wheel of Life and Death), por causa do multiplayer. A guilda unica e so uma opcao na regra do jogo. Os poderes do jogador ficam na decisao "Visit the Hall" (eventos VGUILD); a IA segue usando as decisoes antigas.

### Economia, linhagens e Great Works (2026-12-24)

- Economia (`ve_economia.py`): descontos de obra menores, renda das obras do Techmod em 70% e um emprestimo por vez, com prazo de 5 anos (evento VEC.1).
- IA, etapas 3 e 4 do Mythological (`ve_ia.py`): reserva de guerra, conselho mais exigente, decisao Royal Guard e so retinues boas para reis e imperadores.
- Linhagens (`ve_linhagens_dados.txt` e `ve_linhagens_bonus.py`): os 242 tipos tem bonus ligados ao fundador e uma linha "Legacy" na descricao. As marcas e os efeitos especiais nao mudaram. A linhagem de saque dos nordicos (`PI_ER_looting_events.txt`) usava um tipo que nao existia.
- Great Works (`ve_obras.py`, sempre a partir dos arquivos do CleanSlate): bonus maiores por estagio e nas melhorias, e metade do tempo de obra. 27 obras historicas novas (`common/wonders/07_ve_historical.txt`) e uma obra-prima propria para cada uma das 37 historicas.
- Eventos das Great Works: VEW (`ve_obras_eventos.py`).
- O jogo so aceita uma obra por condado. Por isso Sao Pedro e o Latrao sao uma obra so em Roma.

### Comercio (2026-12-24)

- `ve_comercio.py`: cada recurso soma um terco da riqueza de antes a rota, cada posto aceita dois recursos, e o posto basico voltou ao preco do CleanSlate.
- Ligas de mercadores: posto maximo com +5% de imposto e -10% no custo das cidades.
- Republicas mercantes: bonus proprio das familias (`common/triggered_modifiers/ve_trade_modifiers.txt`).
- Eventos de rota: VETR (`events/ve_trade_events.txt`), no maximo um a cada 4 anos.
- Conferir no jogo: se o limite de dois recursos aparece na dica do predio e se o bonus das familias aparece.

### India fora do jogo (2026-12-24)

- `ve_corta_india.py` (adaptado do script do Mythological; roda uma vez so): 229 condados viram terra inacessivel; saem titulos e 2.210 personagens ligados so a ela.
- Rota da Seda: Tibete, Nepal, Caxemira, Pamir, Kunduz; dali para Merv ou Cabul e Hormuz. O mar vai direto a Mascate, Aden e Egito. Kathmandu e Paro sairam da rota (sem saida).
- China: tropas chegam sempre pelo noroeste (Anxi, Dunhuang, Jiuquan, Kumul, Kara Khoja, Luntai). O desembarque em Samatata virou Socotra e so vale para capital na India.
- Hinduismo e jainismo continuam definidos, mas sem provincia e com um so local sagrado cada. Budismo, taoismo, zun, maniqueismo e nestorianismo voltaram a cinco locais.
- Saiu a peregrinacao darmica e a missao dela, quatro Great Works novas (Brihadisvara, Kailasa, Nalanda, Mahabodhi) e 19 companhias mercenarias indianas do Techmod.
- Eventos de cultura, religiao ou regiao indiana continuam nos arquivos, mas nao disparam.
- Conferir no jogo: mapa, rota da seda, guerra contra a China. Campanhas antigas nao servem.

## Ficou a versao do CleanSlate

- As 76 linhagens em que o VE so tirava a marca `created_bloodline`.
- Roma e mongois (o VE trazia codigo antigo do jogo).

## Conferir no jogo

- Great Works: se os bonus dos estagios se somam, a janela das 27 obras novas e o modelo no mapa. Linhagens: se a descricao cabe na janela.
- Ritmo do ouro nos primeiros 50 anos.
- Sociedades: entrar em cada uma das novas, janela da sociedade, missoes, os poderes de fe, a expedicao dos mercadores e todas as opcoes do salao da guilda, em campanha nova.
- Se a IA continua entrando nas sociedades e se nenhuma cresce demais.
- Ruler Designer, janela de ambicoes, as 6 acoes de foco, RDU More Options e o guia de tracos, sempre em campanha nova.
- Conversao republica/monarquia: capital muda de lugar, familias patricias aparecem, e o governo continua certo depois da morte do governante.
- Ao abolir a republica, o palacio da familia pode continuar na lista de titulos.
- Janelas, brasoes e retratos.
- Velocidade em campanha longa.

## Sem texto ou sem icone (ja era assim no VE)

- VIETmisc.9045 a 9052 nao tem texto e nao aparecem mais.

## Identidade visual (2026-12-24)

- Logo 2C: V ocre de iluminura em quadro azul e vermelho, nome em letra gotica (Old English Text MT). Scripts, SVG, PNG e as telas antigas em `Ferramentas\Identidade VE` (`node telas.js <pasta temporaria>` refaz tudo a partir de `originais`; versoes recusadas em `descartado`).
- 25 telas refeitas: a primeira e a logo em pergaminho; as outras 24 sao as pinturas que o VE ja usava, com a logo clara. `ve_logo.jpg` e a imagem do launcher.
- Conferir no jogo: posicao da logo nas telas e no fundo do menu, e a imagem no launcher.

## Arte do conteudo novo (2026-12-24)

- Icones proprios no molde do CK2, desenhados em `Ferramentas\Icones VE` (`python -B grava.py`, com o Pillow no PYTHONPATH, refaz e registra tudo; arquivos trocados ficam em `originais`).
- 64 imagens para 72 decisoes, 12 ambicoes refeitas, 10 tracos (marcas de idade e bau do Ruler Designer, Jew), 37 obras-primas das Great Works, 17 linhagens e simbolo proprio para as ligas do sul, do norte e do leste. Sprites novos em `interface/ve_art.gfx`.
- As 6 acoes de foco e o guia de tracos tinham perdido o registro do icone; corrigido.
- Os outros tracos novos (Roll Community Traits e ordens de cavaleiros) ja tinham imagem propria no molde do jogo e ficaram como estavam.
- Conferir no jogo: icones nas decisoes de assentamento e de titulo, janela da Great Work, janela da linhagem e as quatro ligas.

## Teste de 2026-12-24, primeiro log

- Corrigido na Oficina por `ve_log1.py` (reexecutavel; ANTES=copia de antes do corte da India): sementes de tecnologia do Tibete, Nepal, Caxemira e Pamir, que tinham saido com a India; `vassal_limit` (so vale em leis) virou opiniao de vassalo em linhagens e Great Works; opinioes sunita, dinamarquesa e hedonista definidas; +2 postos das republicas passou para o palacio da familia (fp_mansion_2); a Graca da Concordia da opiniao da dinastia.
- No log e sem efeito: predios do historico sem o pre-requisito do Techmod, eventos sem imagem e modelos de tropa que ja faltavam.
- 11 anos em modo observador (769 a 780, save de 780): sem travar e sem erro novo no log depois do inicio. Ouro estavel (mediana de duque 114 em 778 e 132 em 780), 32 guerras, todas as sociedades novas com membros. As janelas nao foram vistas por um jogador.
- 133 governantes em calote: a IA pequena pegava 300 de ouro sem renda para pagar. Agora so pega com renda de 8 por mes, e so da calote quando nao tem nem os 75 da multa (`ve_log1.py`).
- Janelas de escolha do Ruler Designer (27 em `rdu_events.txt`) ganharam imagem. Os outros eventos "sem imagem" do log escolhem a imagem pelo texto e estao certos; os capacetes 3D que faltam sao invisiveis de proposito.
- Corrigido, instalado e publicado como 2.2 em 2026-12-24. A 2.2 em si ainda nao rodou no jogo; precisa de campanha nova para a tecnologia do Tibete.
- Versao 2.3, publicada em 2026-12-24 e sem teste no jogo: `common/defines/00_mix.lua` (Techmod) anulava os anos ideais da tecnologia. Agora valem 500 e 1250, como planejado no Mythological (antes 850 e 1600). Ficaram do Techmod o bonus de vizinhos (0,10, maior que os 0,05 do plano) e a multa por adiantar (2,0). Copia do valor antigo: repositorio, versao 2.2.
