# Cola de Atalhos do Neovim

- **Leader (`<leader>`):** `<Espaço>`

## Navegação e Arquivos

| Atalho | Modo | O que faz |
| :--- | :--- | :--- |
| `<Espaço>pv` | Normal | Abre o explorador de arquivos (`:Ex`) |
| `<Espaço>pf` | Normal | Telescope: buscar qualquer arquivo |
| `<Ctrl+p>` | Normal | Telescope: buscar arquivos do repositório Git |
| `<Espaço>ps` | Normal | Telescope: buscar texto nos arquivos (*grep*) |

## Edição e Movimento

| Atalho | Modo | O que faz |
| :--- | :--- | :--- |
| `J` / `K` | Visual | Move as linhas selecionadas para baixo / cima |
| `<Ctrl+d>` / `<Ctrl+u>` | Normal | Rola meia página mantendo o cursor centralizado |
| `n` / `N` | Normal | Próximo / anterior resultado da busca centralizado |
| `<Espaço>;` | Normal | Adiciona `;` no final da linha |
| `<Espaço>:` | Normal | Adiciona `:` no final da linha |
| `<Espaço>,` | Normal | Adiciona `,` no final da linha |
| `<Espaço>r` | Normal | Abre terminal abaixo rodando `python3` no arquivo atual |

## LSP (Navegação de Código e Diagnósticos)

| Atalho | Modo | O que faz |
| :--- | :--- | :--- |
| `K` | Normal | Mostra documentação / hover do símbolo |
| `gd` | Normal | Ir para definição |
| `gD` | Normal | Ir para declaração |
| `gi` | Normal | Ir para implementação |
| `go` | Normal | Ir para definição do tipo |
| `gr` | Normal | Listar referências |
| `gs` | Normal | Mostrar ajuda de assinatura (*signature help*) |
| `<F2>` | Normal | Renomear símbolo em todo o projeto |
| `<F3>` | Normal / Visual | Formatar arquivo ou seleção |
| `<F4>` | Normal | Abrir *Code Actions* |
| `gl` | Normal | Abrir popup com o erro/aviso da linha |
| `[d` / `]d` | Normal | Ir para o diagnóstico anterior / próximo |

## Autocomplete (`nvim-cmp`)

| Atalho | Modo | O que faz |
| :--- | :--- | :--- |
| `<Tab>` | Insert / Select | Próxima sugestão (ou abre o menu de autocomplete) |
| `<Shift+Tab>` | Insert / Select | Sugestão anterior |
| `<Enter>` | Insert | Confirma o item selecionado |

## Comandos Úteis

| Comando | O que faz |
| :--- | :--- |
| `:Lazy` | Abre o gerenciador de plugins (`lazy.nvim`) |
| `:Mason` | Abre o gerenciador de LSPs/formatters/linters |
| `:TSUpdate` | Atualiza os parsers do Treesitter |
| `:InspectTree` | Abre a árvore sintática do Treesitter (substitui o antigo `playground`) |
| `:LiveServerStart` / `:LiveServerStop` | Inicia / para o Live Server |
