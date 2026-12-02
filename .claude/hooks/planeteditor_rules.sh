#!/bin/bash
# Напоминание о сети правил - только после сжатия контекста (settings.json, SessionStart, matcher compact):
# не перед каждой задачей и не при возобновлении сессии после паузы (владелец 09.10).
# Правило одно (владелец 02.12: «Главный файл должен иметь только 1 правило, ознакомиться с паутиной по требованию. Но
# пометки в эту паутину тоже надо вносить. Иначе что читать потом»): файлы сети - по задаче, по колонке «Когда читать»
# оглавления «Сеть правил» (в начале любого файла сети; главный файл - ProjectVanguard CLAUDE.md). Хук текст правил не
# печатает (вывод больше ~2 КБ до ИИ не доходит): только само правило, где оглавление и журнал задачи в работе - по
# ветке ProjectVanguard task/NNN-... в клоне или в отдельной рабочей папке ветки.
# Было (07.10-02.12): печатал «основные» файлы с числом строк - их читали целиком после каждого сжатия.
# Само правило - GameExport docs/ai/RULES.md, раздел 1.
# клоны: обычно строчными буквами; в облачной сессии - и с заглавными (как имя репо)
GE=/home/user/gameexport; [ -e "$GE/.git" ] || [ ! -e /home/user/GameExport/.git ] || GE=/home/user/GameExport
PV=/home/user/projectvanguard; [ -e "$PV/.git" ] || [ ! -e /home/user/ProjectVanguard/.git ] || PV=/home/user/ProjectVanguard
echo "=== СЕТЬ ПРАВИЛ: прежде чем продолжать или отвечать - прочитать (Read) ЦЕЛИКОМ, не по памяти, файлы сети, до"
echo "которых дошла задача в работе (колонка «Когда читать» оглавления «Сеть правил»; оглавление - в начале любого"
echo "файла сети, главный файл - $PV/CLAUDE.md). Новое правило или пометка - в файл своей темы. ==="
# журнал задачи в работе: ветка task/NNN-... клона ProjectVanguard или его рабочих папок (git worktree)
JOURNAL=""
while read -r wt br; do
  case "$br" in refs/heads/task/[0-9][0-9][0-9]-*) N=${br#refs/heads/task/}; N=${N%%-*}
    f=$(ls "$wt"/docs/tasks/"$N"-*.md 2>/dev/null | head -1); [ -n "$f" ] && JOURNAL="$JOURNAL $f" ;; esac
done < <(git -C "$PV" worktree list --porcelain 2>/dev/null | awk '/^worktree /{w=$2} /^branch /{print w, $2}')
if [ -n "$JOURNAL" ]; then echo "Журнал задачи в работе:$JOURNAL"
else echo "Журнал задачи в работе (docs/tasks/NNN-*.md по ветке task/NNN-...) ещё не заведён."; fi
for r in "$GE" "$PV"; do
  if [ -e "$r/.git" ]; then echo "$r - ветка $(git -C "$r" branch --show-current || true); правила читать свежие (git pull)"
  else echo "$r - НЕТ КЛОНА: add_repo и склонировать (GameExport - ветка main-copied)"; fi
done
echo "Затем - открытые PR."
