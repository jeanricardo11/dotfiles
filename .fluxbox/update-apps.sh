#!/bin/bash
# Gerador de Menu Fluxbox v2.0 (Categorizado) - Jean Ricardo

ARQUIVO="$HOME/.fluxbox/menu-apps"
echo "# Menu Categorizado Gerado em $(date)" > "$ARQUIVO"

# Pastas onde o Linux guarda os atalhos
DIRS="/usr/share/applications /var/lib/flatpak/exports/share/applications $HOME/.local/share/flatpak/exports/share/applications"

# --- FUNÇÃO MÁGICA ---
# $1 = Nome do Submenu (Ex: Internet)
# $2 = Palavra-chave para buscar (Ex: Network)
gerar_categoria() {
    MENU_NAME="$1"
    KEYWORD="$2"
    
    echo "[submenu] ($MENU_NAME)" >> "$ARQUIVO"
    
    # Varre todas as pastas de apps
    for pasta in $DIRS; do
        if [ -d "$pasta" ]; then
            # Procura arquivos que contenham a palavra-chave na linha Categories
            # grep -l lista apenas o nome do arquivo
            grep -l "Categories=.*$KEYWORD" "$pasta"/*.desktop 2>/dev/null | while read app; do
                
                # Extrai Nome e Comando (mesma lógica da aula anterior)
                NOME=$(grep "^Name=" "$app" | head -n 1 | cut -d= -f2)
                COMANDO=$(grep "^Exec=" "$app" | head -n 1 | cut -d= -f2 | sed 's/%.*//')
                
                if [ -n "$NOME" ] && [ -n "$COMANDO" ]; then
                    echo "    [exec] ($NOME) {$COMANDO}" >> "$ARQUIVO"
                fi
            done
        fi
    done
    echo "[end]" >> "$ARQUIVO"
}

# --- EXECUTANDO A LÓGICA POR CATEGORIA ---

# 1. Desenvolvimento (Sua prioridade)
gerar_categoria "🛠️ Desenvolvimento" "Development"

# 2. Internet
gerar_categoria "🌐 Internet" "Network"

# 3. Multimídia (Áudio/Vídeo/Gráficos)
gerar_categoria "🎨 Multimídia" "Audio\|Video\|Graphics"

# 4. Sistema e Configuração
gerar_categoria "⚙️ Sistema" "System\|Settings"

# 5. Escritório
gerar_categoria "📄 Escritório" "Office"

# --- FINALIZAÇÃO ---
echo "Sucesso! Menu organizado em categorias."
if command -v notify-send >/dev/null; then
    notify-send "Fluxbox" "Apps organizados por categorias!"
fi