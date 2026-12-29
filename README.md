# KOUTH · Roblox Studio & Luau

Desenvolvo jogos multiplayer e ferramentas para produção audiovisual. Este portfólio reúne três demonstrações independentes criadas com assistência de IA. Os jogos publicados usam projetos próprios e o código de produção permanece privado.

**[Baixar a cena de teste para Roblox Studio](https://github.com/kouthh/roblox-portfolio/raw/refs/heads/main/KouthDemo.rbxlx)** · [Testes de lógica](Tests.server.luau) · [Câmera](Camera.client.luau)

Abra o arquivo em um projeto local no Studio e pressione Play. A cena reúne uma bancada interativa, os testes e a câmera. A pontuação do mosh pit aparece nos testes. A cena não inclui os mapas dos jogos.

## Projetos jogáveis

| Experiência | Trabalho realizado |
| --- | --- |
| [67 Nights](https://www.roblox.com/share?code=642892ccd82594479d1a57aa17b05145&type=ExperienceDetails) | IA de inimigos, classes, inventário, crafting, resgate de desaparecidos e interfaces para PC e celular. |
| [Chaos World](https://www.roblox.com/share?code=9f0fc93dc698614f858141395ceef895&type=ExperienceDetails) | Mosh pit multiplayer, mapas, interfaces e manutenção do minimapa e dos grafites. |
| [Lethal Mosh Pit](https://rosebud.ai/play/lethal-mosh-pit) | Minijogo de navegador para o lançamento de LETHAL, ligado à experiência Chaos World. |

## Demonstrações técnicas

### [Crafting com inventário cheio](Crafting.luau)

Com 2 madeiras e 1 tecido em uma mochila de 3 unidades, ainda é possível criar uma tocha. O cálculo de capacidade considera os materiais consumidos. A função devolve um novo inventário ou um erro, sem alterar a entrada. O custo é definido pelo servidor.

**Fluxo multiplayer** — a [interface](WorkshopUI.client.luau) envia a receita e a revisão que o jogador viu. O [servidor](WorkshopServer.server.luau) escolhe a sessão pelo jogador que enviou o evento. A [sessão](Workshop.luau) valida a revisão e o custo, troca o inventário e devolve uma cópia. Um segundo pedido com a revisão antiga não consome recursos de novo.

Exemplo com a mochila cheia de 4 madeiras e 4 tecidos

| Ação | Revisão | Madeira | Tecido | Tochas | Bandagens |
|---|---:|---:|---:|---:|---:|
| Entrada | 0 | 4 | 4 | 0 | 0 |
| Criar tocha | 1 | 2 | 3 | 1 | 0 |
| Repetir pedido da revisão 0 | 1 | 2 | 3 | 1 | 0 |
| Criar bandagem | 2 | 2 | 1 | 1 | 1 |
| Tentar outra sem tecido suficiente | 2 | 2 | 1 | 1 | 1 |

A demonstração usa memória temporária por sessão. O servidor descarta pedidos recebidos em intervalos menores que 150 ms e remove o inventário quando o jogador sai.

### [Pontuação de mosh pit](MoshPit.luau)

O servidor registra contatos válidos com intervalo mínimo de 0,5 s por jogador. Cada acerto aumenta o multiplicador até 4×. Após mais de 2 s, o combo reinicia sem apagar os pontos. Um relógio injetado permite testar esses limites sem esperar em tempo real.

Na integração, use `MoshPit.new(os.clock)` por rodada, valide a zona no servidor e descarte o estado com `round.remove(player.UserId)` na saída. O módulo cobre a pontuação. Detecção física e persistência ficam a cargo do jogo.

### [Câmera de gravação](Camera.client.luau)

Em uma cena de teste, copie o arquivo para um LocalScript em `StarterPlayer > StarterPlayerScripts`. Inicie Play no Studio. Enquadre a primeira cena e pressione **J**. Mude o ângulo e pressione **K**. Use **P** para reproduzir e **X** para cancelar. A câmera interpola posição, rotação, foco e campo de visão em três segundos. Após um segundo no plano final, o controle volta ao jogador.

## Validação

| Ambiente | Resultado |
|---|---|
| Lua local, `texlua Tests.server.luau` | 28 verificações aprovadas sobre crafting, pontuação e sessões |
| Lua local, `texlua tests/camera.lua` | Simulação aprovada para transição, cancelamento, troca de câmera e restauração |
| Roblox Studio | Testes em motor e com dois clientes pendentes |

A simulação substitui a câmera por objetos simples. Ela verifica o fluxo de controle, sem medir fluidez, renderização ou latência real.

### Roteiro de teste no Studio

1. Abra a cena e confira se o Output exibe `28 checks passed`. Os scripts de câmera e bancada só rodam no Studio.
2. Inicie um servidor local com dois jogadores. Crie uma tocha no primeiro. O segundo deve continuar com quatro madeiras e quatro tecidos.
3. Teste a sequência da tabela. Para conferir duplicação, consulte a asserção `duplicate request` em [Tests.server.luau](Tests.server.luau).
4. Grave dois planos com J e K. Pressione P e interrompa com X. Repita até o fim. Verifique controle, foco e campo de visão.

### Manutenção em projetos publicados

No Chaos World, comparei o comportamento do carro na garagem e nas ruas com a movimentação no clube para delimitar em quais áreas os travamentos apareciam. No 67 Nights, usei partidas longas para conferir o resgate final e o ranking. Essas investigações orientam os testes de regressão. Não há medição publicada de ganho de FPS.
