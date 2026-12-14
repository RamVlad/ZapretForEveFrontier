zapret-discord-youtube 1.10.4 — EF Edition
==========================================

Что это
-------
Модифицированная дистрибуция zapret-discord-youtube 1.10.4 (Flowseal):
- 22 стандартных конфига для Discord/YouTube (general*.bat; первым пробуйте general.bat)
- Фикс EVE Frontier вшит во все конфиги: игровой порт TCP 26000
  (fake desync, fooling=ts, repeats=6, any-protocol, fake-payloads stun2 + TLS CH google)
- general (EVE 26000).bat — отдельный конфиг: только EVE, без правил Discord/YouTube
- Тестер стратегий: service.bat (меню) — прогоняет конфиги по целям из
  utils\targets.txt, включая EVE-цели (ping серверов, TCP 26000, ccpgames.com)

Как пользоваться
----------------
1. ПКМ по любому general*.bat → «Запуск от имени администратора»
   (или двойной клик — service.bat сам запросит права).
   Первым пробуйте general.bat; не работает — следующий (ALT, SIMPLE FAKE, FAKE TLS AUTO...).
2. Если нужен изолированный тест EVE (когда общие конфиги мешают) —
   general (EVE 26000).bat.
3. Остановить zapret: stop_zapret.bat (запросит админ-права).
4. Полное сервисное меню: service.bat.

Структура папки
---------------
general*.bat     — стартовые конфиги (самодостаточные, пути относительные)
service.bat      — сервис: статус, обновления, игровой фильтр, тестер
stop_zapret.bat  — остановка zapret (kill winws.exe)
bin\             — winws.exe, WinDivert, DPI-маскировки (*.bin)
lists\           — IP/доменные списки: ipset-all, ipset-eve (серверы EVE),
                   ipset-telegram, исключения; пользовательские списки
utils\           — test zapret.ps1 + targets.txt (тестер стратегий),
                   game_filter.enabled (игровой порт 26000), check_updates.enabled

Примечания
----------
- Нужны права администратора (драйвер WinDivert + winws).
- IP-диапазоны Telegram включены в списки фильтра, но блокировка Telegram
  у большинства провайдеров — на уровне TCP-маршрутизации; эта версия её не лечит.
- IP-адреса серверов EVE: lists\ipset-eve.txt
  (stillness.servers.evefrontier.com — AWS Global Accelerator, 2 узла).
