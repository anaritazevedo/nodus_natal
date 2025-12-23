# nodus_natal - Evento de Caça aos Presentes (vRP)

![Framework](https://img.shields.io/badge/framework-vRP-blue.svg?style=for-the-badge)
![Language](https://img.shields.io/badge/lua-5.4-blue.svg?style=for-the-badge&logo=lua)
![License](https://img.shields.io/badge/license-MIT-green.svg?style=for-the-badge)
![Status](https://img.shields.io/badge/status-funcional-brightgreen.svg?style=for-the-badge)

---

Um script de evento de Natal completo para FiveM (vRP). O script foca em uma **Caça aos Presentes** com pistas sequenciais e **Eventos Surpresa** globais para engajar todos os jogadores do servidor.

---

## 📜 Sobre o Projeto

Este projeto foi desenvolvido para criar uma atmosfera festiva e competitiva no servidor. Diferente de scripts estáticos, o `nodus_natal` incentiva a exploração através de charadas sobre locais do mapa e premia os jogadores com itens temáticos e transformações temporárias. O sistema é dividido entre uma busca pessoal (sequencial) e eventos aleatórios iniciados pela administração.

## ✨ Funcionalidades Principais

-   🎄 **Caça Sequencial:** Um evento com várias etapas pré-configuradas, onde cada presente coletado libera a dica para o próximo local.
-   🎁 **Evento Surpresa (Global):** Comando administrativo `/eventosurpresa` que gera um presente raro em um local aleatório, avisando todos os jogadores simultaneamente.
-   ❄️ **Transformação Mágica:** Ao coletar certos presentes, o jogador sofre uma transformação visual temporária (efeito natalino) que reverte automaticamente.
-   🪙 **Economia de Evento:** O sistema utiliza uma moeda exclusiva (`TokenNatal`) que pode ser acumulada para trocas futuras.
-   🎰 **Drops Variáveis:**
    -   **Recompensa Padrão:** Tokens de Natal.
    -   **Recompensa Especial:** Chance de dropar itens raros (Rádio, GPS, Dinheiro) além de uma grande quantidade de tokens.
-   📍 **Dicas na Tela:** Sistema de HUD simples que mostra a dica atual no rodapé (para a caça normal) ou no topo (para eventos especiais).

## 🛠️ Tecnologias Utilizadas

| Tecnologia | Propósito |
| :--- | :--- |
| **Lua (vRP)** | Lógica principal do script (server-side e client-side) |
| **FiveM API** | Manipulação de props, blips, skins e coordenadas |
| **vRP Framework** | Gerenciamento de inventário, permissões e identidade |
| **Git & GitHub** | Controle de versão e hospedagem do código |

## 🚀 Começando

Para colocar este projeto em funcionamento no seu servidor vRP, siga os passos abaixo.

### Pré-requisitos

-   Um servidor FiveM funcional.
-   Framework **vRP** instalada.
-   Artifacts de servidor atualizados (suporte a Lua 5.4).

### Instalação e Configuração

1.  **Clone o repositório:**
    ```bash
    git clone [https://github.com/anaritazevedo/nodus_natal.git](https://github.com/anaritazevedo/nodus_natal.git)
    ```
    *Ou apenas baixe o .zip e extraia na pasta resources.*

2.  **Mova a pasta do script:**
    -   Coloque a pasta `nodus_natal` dentro da sua pasta `resources` do servidor.

3.  **📦 Crie os Itens (CRÍTICO):**
    -   O script utiliza um item exclusivo chamado `TokenNatal`. Você **precisa** adicionar este item ao seu ficheiro de configuração de itens do vRP (geralmente em `vrp/cfg/items.lua`).
    -   Copie e cole o código abaixo na sua tabela de itens:
    ```lua
    ["TokenNatal"] = { "Token de Natal", "Uma moeda dourada com o rosto do Papai Noel.", nil, 0.01 },
    ```
    *(Nota: Certifique-se também que os itens `radio`, `gps` e `dollarz` já existem na sua base, pois eles são entregues como prêmios extras no evento especial).*

4.  **Verifique as Permissões:**
    -   Abra o `config.lua` e verifique se `Config.AdminPermission` corresponde à permissão de administrador do seu servidor (padrão: "Admin").

5.  **Inicie o Script:**
    -   Adicione a linha abaixo ao seu arquivo `server.cfg`:
    ```cfg
    ensure nodus_natal
    ```

6.  **Reinicie o servidor** e teste com o comando `/playNatal` para iniciar a caça.

## 📂 Estrutura de Arquivos
. 
├── .gitignore 
├── README.md # Este arquivo de instruções 
├── fxmanifest.lua # Manifesto do resource 
├── config.lua # Configurações de locais, prêmios e modelos 
├── server.lua # Lógica do servidor (comandos, entrega de itens) 
└── client.lua # Lógica do cliente (spawn de objetos, interação, HUD)

## 🎮 Comandos Disponíveis

| Comando | Permissão | Descrição |
| :--- | :--- | :--- |
| `/playNatal` | Admin | Inicia a caça sequencial para o servidor (envia a primeira dica). |
| `/eventosurpresa` | Admin | Spawna um presente especial aleatório e avisa o servidor inteiro. |

## 🤝 Como Contribuir

Contribuições são o que tornam a comunidade de código aberto um lugar incrível para aprender, inspirar e criar. Qualquer contribuição que você fizer será **muito apreciada**.

1.  Faça um Fork do Projeto
2.  Crie sua Feature Branch (`git checkout -b feature/NovaPista`)
3.  Faça o Commit de suas alterações (`git commit -m 'Adiciona novas coordenadas'`)
4.  Faça o Push para a Branch (`git push origin feature/NovaPista`)
5.  Abra um Pull Request

## ⚖️ Licença

Distribuído sob a Licença MIT.

## 👤 Autora

**Ana Rita Azevedo**

-   [GitHub](https://github.com/anaritazevedo)
-   Projeto desenvolvido para a comunidade **LongBeach RP**.