# KOUTH · Roblox Studio & Luau

Desenvolvo jogos multiplayer e ferramentas para produção audiovisual. Este portfólio reúne três demonstrações independentes criadas com assistência de IA. Os jogos publicados usam projetos próprios e o código de produção permanece privado.

## Projetos jogáveis

| Experiência | Trabalho realizado |
| --- | --- |
| [67 Nights](https://www.roblox.com/share?code=642892ccd82594479d1a57aa17b05145&type=ExperienceDetails) | IA de inimigos, classes, inventário, crafting, resgate de desaparecidos e interfaces para PC e celular. |
| [Chaos World](https://www.roblox.com/share?code=9f0fc93dc698614f858141395ceef895&type=ExperienceDetails) | Mosh pit multiplayer, mapas, interfaces e manutenção do minimapa e dos grafites. |
| [Lethal Mosh Pit](https://rosebud.ai/play/lethal-mosh-pit) | Minijogo de navegador para o lançamento de LETHAL, ligado à experiência Chaos World. |

## Demonstrações técnicas

### [Crafting com inventário cheio](Crafting.luau)

Com 2 madeiras e 1 tecido em uma mochila de 3 unidades, ainda é possível criar uma tocha. O cálculo de capacidade considera os materiais consumidos. A função devolve um novo inventário ou um erro, sem alterar a entrada. O custo é definido pelo servidor.

### [Pontuação de mosh pit](MoshPit.luau)

O servidor registra contatos válidos com intervalo mínimo de 0,5 s por jogador. Cada acerto aumenta o multiplicador até 4×. Após mais de 2 s, o combo reinicia sem apagar os pontos. Um relógio injetado permite testar esses limites sem esperar em tempo real.

Na integração, use `MoshPit.new(os.clock)` por rodada, valide a zona no servidor e descarte o estado com `round.remove(player.UserId)` na saída. O módulo cobre a pontuação. Detecção física e persistência ficam a cargo do jogo.

### [Câmera de gravação](Camera.client.luau)

Em uma cena de teste, copie o arquivo para um LocalScript em `StarterPlayer > StarterPlayerScripts`. Inicie Play no Studio. Enquadre a primeira cena e pressione **J**. Mude o ângulo e pressione **K**. Use **P** para reproduzir e **X** para cancelar. A câmera interpola posição, rotação, foco e campo de visão em três segundos. Após um segundo no plano final, o controle volta ao jogador.

## Como validar

1. No Roblox Studio, crie dois ModuleScripts em `ServerScriptService` chamados `Crafting` e `MoshPit`. Cole os arquivos correspondentes.
2. Na mesma pasta, crie um Script com o conteúdo de [Tests.server.luau](Tests.server.luau).
3. Inicie Play. O resultado esperado no Output é `17 checks passed`.

A lógica dos dois módulos foi executada em Lua via texlua com 17 verificações aprovadas. Para repetir fora do Studio, rode `texlua Tests.server.luau` na raiz. A câmera e a integração com o motor ainda precisam de validação no Roblox Studio.

**Roteiro de teste da câmera** — tente reproduzir sem dois planos, interrompa uma transição com X, depois reproduza até o fim. Confira se o controle retorna, se o campo de visão original é restaurado e se digitar no chat não dispara atalhos.
