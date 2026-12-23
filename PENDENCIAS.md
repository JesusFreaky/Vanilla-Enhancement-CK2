# Pendencias da juncao do Vanilla Enhancement

Copia com o Flogi's Techmod, de 2026-12-23. A versao sem ele continua em `Vanilla Enhancement - CleanSlate`, para comparar.

## Teste no jogo

Primeiro teste em 2026-12-23: 1066 a 1080, em modo observador no ultimo save. Abriu, rodou e salvou sem travar, cerca de 15 segundos por ano. Corrigido depois dele:

- Uma linha solta em `common/static_modifiers.txt` fazia o jogo descartar os 146 bonus de cultura. O teste rodou sem eles.
- Bonus de terreno e revolta: ao chegar no nivel 5, o do nivel 4 continuava somando.
- Bonus das construcoes da capital: so para governantes. Antes, toda a corte tambem recebia (como no Techmod original), o que enchia o save.
- Tracos `minus_4` e `minus_6`, que nao existem, sairam das listas. Quatro bonus de opiniao de linhagens passaram a existir.

Ainda sem olhar por um jogador: janela de tecnologia, lista de construcoes, contratacao de sequitos, conversao republica/monarquia.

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
- Estilos de vida sem limite, como o VE ja era. Para criar um limite, mudar `has_lifestyle_room_trigger` em `common/scripted_triggers/ve_lifestyle_triggers.txt`.
- Eventos de provincia do VIET: sorteio anual por condado (`events/ve_pulse_events.txt`), com a mesma frequencia media, para o jogo rodar mais leve.

## Ficou a versao do CleanSlate

- Forjar linhagem: quem ja tem uma linhagem criada ativa nao pode forjar outra. A primeira da dinastia pede 5000 de prestigio, e as seguintes 20000. No VE, cada personagem podia forjar a sua por 5000, mesmo ja tendo uma herdada.
- As 76 linhagens em que o VE so tirava a marca `created_bloodline`.
- Roma, mongois (o VE trazia codigo antigo do jogo) e o Palacio de Latrao.

## Conferir no jogo

- Conversao republica/monarquia: capital muda de lugar, familias patricias aparecem, e o governo continua certo depois da morte do governante.
- Ao abolir a republica, o palacio da familia pode continuar na lista de titulos.
- Janelas, brasoes e retratos.
- Velocidade em campanha longa.

## Sem texto ou sem icone (ja era assim no VE)

- VIETmisc.9045 a 9052 nao tem texto.
- 42 decisoes das ordens de cavaleiros e do RDU nao tem icone proprio.
