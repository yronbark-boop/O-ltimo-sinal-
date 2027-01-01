# O Último Sinal

Protótipo inicial de um jogo original de terror e sobrevivência em terceira pessoa.

## Premissa
Em 2029, um ano após o desaparecimento de Helena, Erick chega à isolada Vale das Cinzas depois de ouvir o nome da cidade em um sonho. Lá, encontra vestígios do Projeto Eco e dos Ecos: pessoas alteradas por um fenômeno ligado a um sinal sonoro.

## O que existe nesta base
- Projeto-base para Godot 4.
- Interior inicial do apartamento de Erick, com sala, cozinha compacta, quarto, banheiro e escrivaninha, montado com geometrias provisórias e colisões.
- Iluminação interna separada para a sala e o banheiro.
- Personagem provisório com movimentação.
- Câmera em terceira pessoa sobre o ombro.
- Lanterna alternável.
- Interface experimental de toque: direcional, corrida e lanterna.

## Controles
### Android
- Direcional virtual no canto inferior esquerdo: movimentar.
- Arrastar o lado direito da tela: controlar a câmera.
- Canto inferior direito: correr.
- Botão LUZ no alto à direita: ligar/desligar lanterna.
- Controle Bluetooth compatível com Android: analógico esquerdo movimenta, analógico direito controla a câmera, LB corre e Y alterna a lanterna.

### Teclado
- W/A/S/D ou setas: movimentar.
- Shift: correr.
- Mouse: controlar a câmera.
- F: ligar/desligar a lanterna.
- Esc: liberar o mouse.

## Abrir
Abra a pasta do projeto no Godot 4 e importe o arquivo `project.godot`.

## Limitações
Esta ainda é uma base técnica, não o jogo completo. O personagem e os edifícios usam formas provisórias. Ainda faltam modelos e animações finais, áudio e vozes, inimigos, combate, história implementada, menus, otimização e exportação APK. Os controles de toque e o suporte a controle Bluetooth precisam ser testados no dispositivo com controles físicos diferentes.
