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
- Hinduismo: 3 condados do Himalaia em 867 e 8 a partir de 1066, com cinco locais sagrados (Purang, Kangra, Caxemira, Kathmandu, Janakpur). Jainismo: sem provincia, sem local sagrado e fora do mundo aleatorio; a definicao fica porque muitos arquivos a citam (`Ferramentas\Eventos VE\religioes_india.py`). Budismo, taoismo, zun, maniqueismo e nestorianismo voltaram a cinco locais.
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

## Revisao das decisoes (2026-12-26)

- 664 decisoes revistas; correcoes por `Ferramentas\Decisoes VE\corrige.py` (reexecutavel). Instalado em 2026-12-26, nao publicado (seria a 2.4), sem teste no jogo.
- Curas do Personal Castle (15) somem com o DLC Reapers, porque o cargo de medico delas so existe sem ele. Tutores exigem o ouro que cobram e a aula termina se o conselheiro sair.
- Emprestimos, investimentos, recompensas por cabeca, compra de reivindicacao de reino, Bacantes, Exercito da Luz e jogos nomades passaram a exigir o preco inteiro.
- Cancelar o treino da guilda nao zera mais a espera de dois anos. O exorcismo pode ser repetido na mesma pessoa depois de um ano.
- Sem a India: Hold a Tiger Hunt nao aparece para ninguem (exige capital na regiao da India).
- Aprovado pelo autor: Money Lender custa meio ano de renda; compra de reivindicacoes tem o preco moderado como padrao; Starting Bonuses so aparece fora do multiplayer.

## Ferreiro refeito (2026-12-26)

- `Ferramentas\Ferreiro VE\ferreiro.py` (reexecutavel; gera `events/mnm_smith_events.txt` a partir do CleanSlate). Instalado em 2026-12-26, nao publicado, sem teste no jogo.
- Fluxo: oficio (9130), arma (9118), qualidade (9120), entrega (9104). Sem roubo, segundo pagamento, peca ruim ou sorteio de qualidade.
- Preco em anos de renda (min a max), prazo e titulo: Good 1 (50-100) 90 dias, qualquer um; Fine 2 (120-400) 180, duque; Superb 3,5 (300-1200) 240, rei; Legendary 5,5 (600-2500) 300, imperador. Armory no reino ou linhagem dos artesaos: um titulo a menos e metade do prazo. Espera entre encomendas: 1 ano (pedido do autor, antes 2); os prazos cabem nela para dois pedidos nao se misturarem.
- Ferreiro morto ou mandado embora devolve o preco; cliente morto, o herdeiro recebe. Cenas na forja so para jogador e sem risco.
- Corrigido: quem tinha o machado simples nunca recebia o fino.
- Conferir no jogo: preco mostrado e cobrado, voltar da qualidade para o oficio, as tres versoes na entrega, heranca do pedido, IA encomendando.

## Artefatos refeitos (2026-12-26)

- `Ferramentas\Artefatos VE\`: `dados.py` (tabelas), `artefatos.py` (regras e textos, parte sempre de `originais\`), `arte.py` (icones, com o Pillow no PYTHONPATH), `mapa.py` (lista de tudo). Rodar `ferreiro.py` antes de atualizar `originais\` se ele mudar `mnm_artifact_decisions.txt`. Instalado em 2026-12-26, nao publicado, sem teste no jogo.
- Correcoes: Sudario de Jesus (busca por reliquias) e Radius Astronomicus (forja hermetica) nao tinham como ser obtidos; o Cilindro de Ciro chegava sem texto; o Cursor Mundi dava outro livro; 114 livros apareciam antes de serem escritos.
- Livros `cbs_*`: 160 com qualidade 2, 3 ou 4 e bonus proprio (antes todos iguais). `ve_order_book`: assunto, origem, obra. Preco 1 (50-150), 2 (100-400) ou 3,5 (250-1000) anos de renda; 120 dias da propria regiao, 300 de fora.
- Reliquias: `ve_seek_relic` substitui o boato sorteado (MNM.9000 fora do sorteio anual) e as decisoes `search_for_artifact`/`stop_artifact_search`. Preco 1,5 (100-400) 120 dias; 3 (250-1000) 240, duque; 5 (600-2500) 330, rei. Metade do prazo com conselheiro de 15 em diplomacia, intriga ou erudicao. Limite de reliquias para poder buscar: 2 conde, 3 duque, 5 rei, 7 imperador.
- Tesouros novos (24, `ve_treasure_artifacts.txt`): o dono historico ja comeca com o seu; `ve_restore_treasure` recupera por 3 anos de renda (250-1000), 300 dias, se nenhum outro governante tiver a peca.
- Entregas: morrendo quem encomendou, o herdeiro recebe pelo conselheiro; morrendo o conselheiro, chega assim mesmo. Uma encomenda de cada tipo por ano (IA: 10 anos).
- Conferir no jogo: icones nas decisoes e no inventario, tamanho das janelas com muitas opcoes, preco cobrado, entrega, heranca, tesouros no inicio de 769, 867, 1066 e 1337.

## Retratos refeitos (2026-12-26)

- `Ferramentas\Retratos VE\`: `dados.py` (culturas, tinturas, fundos), `pinturas.py` (fundos e coroas), `shader.py` (acabamento), `retratos.py` (conjuntos e regras, parte de `originais\`), `antes_depois.py` (folha). Precisa do Pillow no PYTHONPATH. Instalado em 2026-12-26, nao publicado, sem teste no jogo.
- Corrigido: 14 pecas com nome errado, 2 texturas ausentes, criancas de andaluz, dalmata e occitano, grisalho de persas e crimeanos velhos.
- 57 conjuntos regionais (`zz_ve_regional_portraits.gfx`), 28 fundos (quadros 25 a 52), 5 coroas dos tesouros (quadros 16 a 20), rosto de reserva para quem nao tem os DLCs.
- `gfx/FX/portrait.lua` sobrepoe o do jogo e vale para todos os retratos; as 7 tinturas usam `portrait_ve_*.lua`. Se os retratos sumirem no jogo, olhar aqui primeiro.
- Mulheres germanicas, nordicas e inglesas envelhecem: camada de rugas propria (`rugas.py`), usada nos rostos german, norse, english, norman, saxon e crimean. Alemaes e ingleses passaram para os conjuntos `highgerman` e `middleenglish`. Instalado em 2026-12-26.
- Conferir no jogo: tempo de abertura, tinturas, fundos por regiao, coroas ao equipar, jogo sem DLC de retrato.

## Revisao dos eventos (2026-12-26)

- `Ferramentas\Eventos VE\corrige_ev.py` e `textos_cavalaria.txt` (reexecutaveis). Instalado em 2026-12-26, nao publicado, sem teste no jogo.
- 353 textos das ordens de cavalaria e do duelo reescritos; perto de 100 erros de escrita corrigidos em outros eventos.
- Retiradas do mod as cenas sexuais que podiam envolver menores (VIET): VIETmisc.5028 a 5042 e 5060, opcoes em 2104, 2245 e VIETnam.183, idade minima 16 em Scarborough Fair 20 e 29 e VIETmisc.8209. Nao trazer de volta do VE antigo.
- Primeiro amor (VIETmisc.5061 a 5082): 7 janelas em vez de 22.
- Adega, passagem secreta, observatorio, biblioteca e ordens: efeitos quebrados, custos sem exigencia e penas permanentes por motivo banal.
- Nao lidos por inteiro: os efeitos de `rdu_events` e dos eventos do Techmod (passaram so pelo verificador).
- Rascunhos da 2.4: `Ferramentas\Guia VE\changelog-2.4.md` e `guia-2.4.md`.
- Conferir no jogo: carta e duelo das ordens, adega, treino de escudeiro.
- Log de 2026-12-26 (abertura, tela de 769): fundo do claustro citava o traco martial_cleric, que nao existe; trocado por dutiful_cleric na Oficina, falta instalar. O aviso "Not enough Holy Sites: Jain" e esperado.

## Conselheiros por decisao (2026-12-26)

- Pedido do autor, trazido do Mythological por `Ferramentas\Decisoes VE\conselheiros.py` (reexecutavel). Nao rodar `ve_ia.py` depois sem repetir este script.
- Novas: Invite Diplomat e Invite Spy (15 de prestigio e um quarto da renda anual). Todos os contratados tem educacao da area no nivel 2 ou mais, tracos uteis, Content e Trusting. Custos iguais aos do Mythological. A IA usa as duas novas.
- So na Oficina, junto com a correcao do fundo do claustro: falta instalar e testar.
- O jogo mostra `build_cost_city_modifier` como numero puro (-0.10 = -10%), tambem no original. O rotulo agora explica (cidade e templo). Falta instalar.
- Papa, bispos e cardeais (ate 1245): tiara e mitras proprias, `Ferramentas\Retratos VE\mitras.py`. Rodar sempre depois de `pinturas.py`. Falta instalar e ver no jogo.
- Ligas de mercadores: o botao Join Society nao fazia nada (faltava o evento de entrada). Criado VMER.30 (custa um quarto da renda anual, como as ordens monasticas). Conferido: todas as outras sociedades tem evento de entrada. Falta instalar e testar.
- Teste do autor em 2026-12-26 (769 a 774, sem travar). Corrigido na Oficina: bonus da cultura latgalian (o arquivo usava o nome antigo, lettigallish, e criava uma cultura sem nomes) e tres textos de opiniao. Falta instalar.
- Correcoes de 2026-12-26 (conselheiros, ligas, mitras, textos, latgalian, claustro) INSTALADAS em 2026-12-26, nao publicadas. Falta testar no jogo.
- Janelinha do personagem (CHARACTER_TOOLTIP_DELAYED): a linha curta do CS saiu do 00_ui.csv para valer a de good_tooltip_loc.csv, como no VE antigo. INSTALADA em 2026-12-26, falta ver no jogo.

## Versao 2.4

- Publicada em 2026-12-26. Tudo o que as secoes acima marcam como "nao publicado" ou "falta instalar" entrou nela.
- Rodou de 769 a 772 sem travar. A janelinha do personagem e a maior parte dos itens "conferir no jogo" ainda nao foram vistos.
