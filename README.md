# Коваль Олексій · ПП-23 · Варіант 14

Розрахунково-графічна робота з операційних систем. WordPress, MySQL та Nginx у Docker Compose.

## Перший запуск

На кожній ВМ розпакувати проєкт у папку wordpress-koval і відкрити її в терміналі.

- Ubuntu 24.04 — `bash koval-ubuntu.sh`.
- Windows 10 у Hyper-V — увімкнути вкладену віртуалізацію, встановити WSL 2 з Ubuntu. У Windows додати `127.0.0.1 oleksii-koval.local www.oleksii-koval.local` до `C:\Windows\System32\drivers\etc\hosts`. Відкрити проєкт у файловій системі WSL та виконати `bash koval-ubuntu.sh`. Docker Engine працює локально у Windows. Для повторного запуску у WSL виконати `sudo bash koval-wsl.sh` та `sudo docker compose up -d`.
- Якщо вже встановлено Docker Desktop, сценарій для PowerShell від адміністратора — `powershell -ExecutionPolicy Bypass -File .\koval-windows.ps1`.

Сценарій додає домен у hosts і створює локальний файл .env з окремими паролями MySQL. Під час запуску Nginx створює самопідписаний сертифікат на 365 днів і щодня перевіряє, чи залишилося менше 30 днів до оновлення.

Відкрити https://oleksii-koval.local на відповідній ВМ. Браузер попередить про самопідписаний сертифікат. Вибрати українську мову, назву «Коваль Олексій — РГР 14», логін oleksii_koval, власний пароль і пошту. Після встановлення WordPress відкриється доступ до редагування головної сторінки в меню «Сторінки».

## Демонстрація

1. Показати IP обох ВМ командою `ip -4 addr` або `ipconfig`. З Windows перевірити `Test-NetConnection IP_UBUNTU -Port 443`, підставивши адресу Ubuntu.
2. Відкрити docker-compose.yml. Показати три сервіси, спільну мережу та два томи.
3. Виконати `docker compose up -d` і `docker compose ps`. В Ubuntu за потреби додати sudo.
4. Відкрити http://oleksii-koval.local і показати перехід на HTTPS, сертифікат та головну сторінку.
5. Виконати `docker compose down`, потім `docker compose up -d`. Після запуску MySQL оновити сторінку й показати збережений текст.
