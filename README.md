# Esc RB Picture

**Фикс загрузки картинок в Roblox и Roblox Studio из России — без PowerShell и без вмешательства в файлы Roblox.**

[![Platform](https://img.shields.io/badge/platform-Windows%2010%20%7C%2011-0078D6?logo=windows&logoColor=white)](#)
[![PowerShell](https://img.shields.io/badge/PowerShell-not%20required-2ea44f)](#)
[![Dependencies](https://img.shields.io/badge/dependencies-none-blue)](#)
[![License](https://img.shields.io/github/license/komokskill/esc-rb-picture)](LICENSE)
[![Stars](https://img.shields.io/github/stars/komokskill/esc-rb-picture)](https://github.com/komokskill/esc-rb-picture/stargazers)

---

## Проблема

У пользователей из России Roblox и Roblox Studio часто не могут загрузить картинки:
пустые аватары, иконки, превью игр, обложки ассетов в Toolbox и на Start Page, «битые» картинки в месте.
При этом [Roblox Status](https://status.roblox.com/) показывает, что сервисы работают.

Причина — CDN-поддомен `tr.rbxcdn.com` не резолвится у российских провайдеров.
В логах Studio это выглядит так:

```text
[DFLog::HttpTraceError] CURLOPT_ERRORBUFFER: Could not resolve host: tr.rbxcdn.com
[DFLog::HttpTraceError] ... error:2 message:HttpError: DnsResolve
url:{ "https://tr.rbxcdn.com/30DAY-AvatarHeadshot-.../150/150/AvatarHeadshot/Webp/noFilter" }
```

## Решение

**Esc RB Picture** добавляет в системный `hosts` четыре рабочие записи для `tr.rbxcdn.com`
и очищает DNS-кэш. После перезапуска Roblox / Roblox Studio картинки снова загружаются.

- Только `cmd.exe` — PowerShell не нужен.
- Никаких DLL, инъекций и изменения файлов Roblox.
- Остальные записи `hosts` не трогаются.
- Резервная копия `hosts` создаётся автоматически.
- Повторный запуск не создаёт дублей.
- Откат одной командой.

## Быстрый старт

1. Полностью закрой Roblox **и** Roblox Studio (проверь в Диспетчере задач: `RobloxStudioBeta.exe`, `RobloxPlayerBeta.exe`).
2. Нажми **правой кнопкой** на `EscRBPicture.cmd` → **«Запуск от имени администратора»**.
3. Дождись `Esc RB Picture: done. DNS cache cleared.` и закрой окно.
4. Запусти Roblox Studio или Roblox заново.

Готово — аватары, иконки и превью должны загрузиться.

## Если Studio всё ещё показывает пустые картинки

Studio может держать в кэше старые неудачные ответы. Сделай так:

1. Закрой Roblox Studio полностью.
2. Запусти `ClearStudioCache.cmd` двойным кликом (права администратора **не** нужны).
3. Открой Studio заново и снова открой Start Page / Toolbox / нужное место.

Скрипт очищает только временные кэши Studio (`%TEMP%\Roblox` и кэш WebView2) —
настройки, плагины и сохранённые места не затрагиваются.

## Откат

Открой командную строку от имени администратора в папке со скриптом и выполни:

```bat
EscRBPicture.cmd undo
```

Скрипт удалит только строки с пометкой `RobloxImageFix` (внутренний маркер) — чужие записи `hosts` останутся как были.

## Ручной способ

Если скрипт не запускается (например, антивирус блокирует запись в `hosts`):

1. Запусти **Блокнот от имени администратора**.
2. Открой файл `C:\Windows\System32\drivers\etc\hosts`.
3. Добавь в конец файла:

   ```text
   18.64.211.78 tr.rbxcdn.com
   18.64.211.88 tr.rbxcdn.com
   18.64.211.103 tr.rbxcdn.com
   18.64.211.77 tr.rbxcdn.com
   ```

4. Сохрани файл без расширения `.txt`.
5. Выполни в `cmd`:

   ```bat
   ipconfig /flushdns
   ```

6. Полностью перезапусти Roblox Studio / Roblox.

## Файлы

| Файл | Права | Назначение |
|---|---|---|
| `EscRBPicture.cmd` | Администратор | Добавляет записи `tr.rbxcdn.com` в `hosts`, делает бэкап, очищает DNS-кэш. `undo` — откат. |
| `ClearStudioCache.cmd` | Пользователь | Сбрасывает временный кэш картинок Studio и WebView2. |
| `LICENSE` | — | Лицензия MIT. |

Бэкап исходного `hosts`:

```text
C:\Windows\System32\drivers\etc\hosts.roblox-image-fix-backup
```

## Безопасность

- В репозитории только текстовые `.cmd`-скрипты и документация — никаких бинарников.
- Изменяется только `C:\Windows\System32\drivers\etc\hosts`, и только блок с маркером `RobloxImageFix`.
- Никакие файлы Roblox, аккаунт или пароли не затрагиваются.

## Частые вопросы

**Это официальный фикс Roblox?**
Нет, это сообщественный обход проблемы с DNS. Обсуждение на DevForum:
[CDN subdomain (tr.rbxcdn.com) does not work in Russia](https://devforum.roblox.com/t/cdn-subdomain-trrbxcdncom-does-not-work-in-russia-avatarsgame-iconsthumbnails-do-not-load/4757714).

**IP-адреса не устареют?**
Возможно. Если картинки снова перестанут грузиться — обнови список в `EscRBPicture.cmd` или откати фикс командой `EscRBPicture.cmd undo`.

**У меня запущен zapret / winws2 / VPN, и часть запросов Studio всё равно отваливается по таймауту.**
Перезапусти zapret/VPN и Studio. Если не помогает — временно отключи обход для проверки.

**Антивирус блокирует запись в `hosts`.**
Добавь папку со скриптом в исключения или внеси четыре строки вручную (см. «Ручной способ»).

## English

**Esc RB Picture** is a tiny Windows fix for Roblox / Roblox Studio failing to load images
(avatars, thumbnails, icons, toolbox previews) in Russia, where `tr.rbxcdn.com` does not resolve.

```text
1. Close Roblox and Roblox Studio completely.
2. Right-click EscRBPicture.cmd -> Run as administrator.
3. Start Roblox Studio again.
4. If images are still blank: close Studio, run ClearStudioCache.cmd, start Studio again.
5. Undo: EscRBPicture.cmd undo
```

No PowerShell, no dependencies, no Roblox files modified. Only `hosts` entries for `tr.rbxcdn.com`
are added, with a backup and one-command rollback.

## Источники

- [Roblox DevForum: CDN subdomain (tr.rbxcdn.com) does not work in Russia](https://devforum.roblox.com/t/cdn-subdomain-trrbxcdncom-does-not-work-in-russia-avatarsgame-iconsthumbnails-do-not-load/4757714)
- [Roblox DevForum: Multiple images don't load for Russian Federation accounts](https://devforum.roblox.com/t/multiple-images-dont-load-on-any-device-for-players-that-has-their-account-location-set-to-russian-federation-in-roblox-and-roblox-studio/4815317)
- [Roblox Status](https://status.roblox.com/)

## Лицензия

[MIT](LICENSE) © 2026 komokskill
