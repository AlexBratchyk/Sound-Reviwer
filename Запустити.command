#!/bin/bash
# Sound Reviewer — офлайн-запуск.
# Подвійний клік запускає локальний сервер і відкриває застосунок у браузері.
# Працює БЕЗ інтернету: усе крутиться на вашому компʼютері (localhost).

cd "$(dirname "$0")" || exit 1

PORT=8731
# якщо порт зайнятий — беремо наступний вільний
while lsof -i :$PORT >/dev/null 2>&1; do PORT=$((PORT+1)); done

echo "🎧 Sound Reviewer запущено на http://localhost:$PORT"
echo "Закрийте це вікно (Ctrl+C), коли закінчите."
echo

# відкрити браузер за пів секунди, коли сервер підніметься
( sleep 0.6; open "http://localhost:$PORT/index.html" ) &

# локальний сервер лише для цієї теки, лише на localhost
exec python3 -m http.server "$PORT" --bind 127.0.0.1
