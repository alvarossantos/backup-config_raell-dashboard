# backup-config_raell-dashboard

## 🌙 Atualizações do Plugin Noctalia

Este documento detalha as recentes correções e melhorias realizadas no plugin Noctalia para garantir a estabilidade do painel e o funcionamento correto das capturas de tela, especialmente em ambientes Wayland e Niri.

### 🔄 O que foi atualizado nos arquivos?

* **`Panel.qml`**:
  * **Prevenção de Crash (TypeError):** A lógica de fechamento da janela foi refatorada. Em vez de depender de propriedades QML instáveis que causavam falhas, agora o fechamento é acionado através do comando IPC nativo (`qs -c noctalia-shell ipc...`).
  * **Correção de Foco no Wayland:** A dependência do componente `Timer` do QML para iniciar capturas de tela foi removida. O atraso necessário agora é executado diretamente em uma sub-shell isolada no bash (`sleep 0.3`). Isso é crucial para liberar o foco do mouse no Wayland antes que a ferramenta `slurp` seja iniciada.
* **`screenshot.sh`**:
  * **Suporte ao Niri:** Implementada a funcionalidade de captura de tela cheia específica para o compositor Niri (`screenshot-screen`), diferenciando corretamente essa ação do modo de seleção de área.

---

### 🛠️ Como modificar essas configurações futuramente

Se você precisar ajustar ou expandir essas implementações no plugin Noctalia do Raell Dashboard, siga as orientações abaixo:

#### 1. Alterando o Comando IPC no `Panel.qml`
Caso o nome do processo mude ou você precise adicionar novos comandos de IPC, localize o gatilho de fechamento no `Panel.qml`. Certifique-se de executar o comando shell sem bloquear a thread principal do QML:
```bash
# Padrão atual de chamada IPC para evitar crash
qs -c noctalia-shell ipc <novo-comando>
```

#### 2. Ajustando o Tempo de Atraso da Captura (`Panel.qml`)
Se ao usar o `slurp` para selecionar uma área a tela ainda travar ou não pegar o foco do mouse (um comportamento comum em gerenciadores Wayland muito estritos), você pode precisar aumentar o tempo de espera. 
Localize a chamada da string no QML que invoca o shell e ajuste o tempo do `sleep`:
```bash
# Aumente o sleep de 0.3 para 0.5, por exemplo, caso o Wayland demore a soltar o foco
bash -c "sleep 0.5 && /caminho/para/screenshot.sh area"
```

#### 3. Expandindo o Script de Captura (`screenshot.sh`)
A lógica do `screenshot.sh` lida com os argumentos passados pelo painel. Para adicionar suporte a novos compositores ou alterar os comandos de captura (como substituir o `grim` por outra ferramenta):
* Procure pelas condições (ex: `case $1 in`) no script.
* Modifique o comportamento sob o argumento `screenshot-screen` para lidar com a tela cheia.
* Modifique o comportamento que envolve o `slurp` para a seleção de áreas de recorte personalizadas.
