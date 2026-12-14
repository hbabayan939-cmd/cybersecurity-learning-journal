# Первая лабораторная: основы работы с Nmap

- **Дата:**  14.12.2026
- **Тема:**  IP-адреса, порты и основы сканирования
- **Инструмент:**  Nmap 7.95

## Цель и что я узнал

Во время практики я проверял локальный адрес `127.0.0.1` и домен `example.com`. Сканируйте только собственные системы и цели, на проверку которых у вас есть явное разрешение.

Я попробовал базовый запуск Nmap:

```bash
nmap example.com
nmap 127.0.0.1
```

Также я познакомился с параметрами `-p` (выбор портов), `-p-` (порты-1-65535), `-A` (набор расширенных проверок, включая определение версий служб и ОС), `-sn` (обнаружение хостов без сканирования портов) и `-F` (быстрое сканирование ограниченного списка распространённых портов).

Я научился запускать сканирование для конкретной цели, задавать нужные порты и разбирать базовый вывод. Знакомство с инструментом заняло около 15-20 минут. Я выбрал Nmap как понятный инструмент для первых сетевых упражнений.

## Сканирование выбранных TCP-портов

```bash
nmap -p 22,80,443 127.0.0.1
```

- **Что делает команда:** проверяет TCP-порты 22, 80 и 443 на локальном адресе `127.0.0.1`.
- **Как работает:** без явного параметра типа сканирования Nmap обычно использует SYN-сканирование (`-sS`), если у процесса достаточно прав для отправки пакетов. Иначе он использует TCP connect-сканирование (`-sT`), которое вызывает системную функцию `connect()` и устанавливает TCP-соединение. При SYN-сканировании SYN/ACK обычно означает, что порт открыт, а RST - что порт закрыт; отсутствие ответа или некоторые ICMP-ошибки могут означать, что порт фильтруется. По приведённой команде нельзя установить, какой именно тип сканирования выбрал Nmap: это зависит от прав запуска и среды.
- **Результат:**

```text
Starting Nmap 7.95 ( https://nmap.org ) at 2026-12-14 22:47 +04
Nmap scan report for localhost (127.0.0.1)
Host is up (0.00010s latency).

PORT    STATE  SERVICE
22/tcp  open   ssh
80/tcp  open   http
443/tcp closed https

Nmap done: 1 IP address (1 host up) scanned in 0.03 seconds
```

### Как читать результат

- `Starting Nmap ...` показывает версию Nmap и время начала сканирования.
- `Nmap scan report for localhost (127.0.0.1)` указывает цель. `Host is up` означает, что Nmap обнаружил хост как доступный.
- В таблице `PORT` - порт и транспортный протокол, `STATE` - состояние порта с точки зрения Nmap, `SERVICE` - предполагаемое название службы.
- `22/tcp open ssh` и `80/tcp open http` означают, что порты доступны и на них принимаются TCP-соединения. Названия `ssh` и `http` - обозначения служб, обычно сопоставленные с номерами портов; этот вывод сам по себе не подтверждает, какое именно приложение работает на порту.
- `443/tcp closed https` означает, что порт доступен для проверки, но на нём не обнаружено принимающего TCP-соединения. Это не доказывает, что порт блокирует фаервол: фильтруемый порт обычно отображается как `filtered`.
- Хотя HTTP и HTTPS относятся к прикладному уровню, в этой команде проверяются именно TCP-порты. Детектирование версий служб не включено.

Подробнее об уровнях модели OSI - в [конспекте о сетевых протоколах](../notes/network/13-12-26-internet-protocol-working.md).

---

# (EN) First Lab: Nmap Basics

- **Date:** 2026-12-14
- **Topic:** IP addresses, ports, and basic scanning
- **Tool:** Nmap 7.95

## Goal and what I learned

During this practice, I checked the loopback address `127.0.0.1` and the `example.com` domain. Scan only systems you own or targets you have explicit permission to test.

I tried running Nmap with basic commands:

```bash
nmap example.com
nmap 127.0.0.1
```

I also learned about the `-p` option (select ports), `-p-` (ports 1-65535), `-A` (a set of advanced checks, including service version and OS detection), `-sn` (host discovery without port scanning), and `-F` (a fast scan of a limited list of common ports).

I learned how to scan a specific target, choose ports, and read basic output. It took me about 15–20 minutes to get familiar with the tool. I chose Nmap as an approachable tool for my first networking exercises.

## Scanning selected TCP ports

```bash
nmap -p 22,80,443 127.0.0.1
```

- **What the command does:** checks TCP ports 22, 80, and 443 on the loopback address `127.0.0.1`.
- **How it works:** unless a scan type is specified, Nmap usually uses a SYN scan (`-sS`) when the process has sufficient privileges to send raw packets. Otherwise, it uses a TCP connect scan (`-sT`), which calls the system function `connect()` to establish a TCP connection. In a SYN scan, SYN/ACK usually means the port is open, while RST means it is closed; no response or certain ICMP errors can mean the port is filtered. The command shown does not reveal which scan type Nmap selected; that depends on the launch privileges and environment.
- **Result:**

```text
Starting Nmap 7.95 ( https://nmap.org ) at 2026-12-14 22:47 +04
Nmap scan report for localhost (127.0.0.1)
Host is up (0.00010s latency).

PORT    STATE  SERVICE
22/tcp  open   ssh
80/tcp  open   http
443/tcp closed https

Nmap done: 1 IP address (1 host up) scanned in 0.03 seconds
```

### Reading the result

- `Starting Nmap ...` shows the Nmap version and scan start time.
- `Nmap scan report for localhost (127.0.0.1)` identifies the target. `Host is up` means Nmap detected the host as reachable.
- In the table, `PORT` is the port and transport protocol, `STATE` is the port state as seen by Nmap, and `SERVICE` is the presumed service name.
- `22/tcp open ssh` and `80/tcp open http` mean the ports are reachable and accept TCP connections. The names `ssh` and `http` are service labels usually associated with those port numbers; this output alone does not confirm which application is actually running on a port.
- `443/tcp closed https` means the port is reachable for probing, but no TCP connection was found accepting connections there. This does not prove that a firewall is blocking the port: a filtered port is usually shown as `filtered`.
- Although HTTP and HTTPS belong to the application layer, this command checks TCP ports. Service version detection is not enabled.

For more about the OSI layers, see my [notes on network protocols](../notes/network/13-12-26-internet-protocol-working.md).
