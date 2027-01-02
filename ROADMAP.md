# (RU) План обучения

Этот файл отслеживает изученные темы и определяет следующие шаги. Статус показывает текущий прогресс, а не окончательное владение темой.

**Статусы:** `Не начато` · `Изучаю` · `Повторить`

## Текущий прогресс

### Linux и системное администрирование

| Тема | Статус | Следующий шаг |
|---|---|---|
| Права доступа к файлам и каталогам | `Повторить` | Закрепить символьную и числовую запись прав, владельцев и групп. |
| systemd: службы и команды `systemctl` | `Изучаю` | Продолжить работу с пользовательскими службами и их состояниями. |
| Журналы и диагностика служб | `Изучаю` | Практиковать чтение журналов и поиск причин сбоев. |
| SSH | `Не начато` | Разобрать подключение, ключи и базовую настройку доступа. |

### Сети и кибербезопасность

| Тема | Статус | Следующий шаг |
|---|---|---|
| TCP, UDP и сетевые протоколы | `Изучаю` | Повторить назначение протоколов и обмен данными. |
| TCP handshake и номера последовательности | `Изучаю` | Закрепить SYN, ACK и подтверждения на примерах. |
| Nmap | `Изучаю` | Продолжить базовые проверки в локальной лаборатории. |
| OwlRecon и сетевое сканирование на Python | `Изучаю` | Развивать и документировать учебный проект. |

### Программирование и практика

| Тема | Статус | Следующий шаг |
|---|---|---|
| Пользовательские unit-файлы systemd | `Изучаю` | Повторить настройку запуска, интервала и перезапуска службы. |
| Bash-скрипты | `Изучаю` | Расширить скрипты для автоматизации повседневных задач. |
| Python для сетевых инструментов | `Изучаю` | Продолжить разработку модулей OwlRecon. |
| C и C++ | `Не начато` | Начать с основ языка, памяти и компиляции небольших программ. |

---

## 12-месячный план: Red Team и Exploit Development

План рассчитан на последовательное самостоятельное обучение. Главные направления — основы тестирования на проникновение, веб-безопасность, сетевые технологии, исследование уязвимостей и базовые принципы разработки эксплойтов.

Все практические задания выполняются в изолированной лаборатории, на собственных системах или на учебных платформах. Используются бесплатные материалы и инструменты; платные курсы, подписки и сервисы не являются обязательной частью плана.

| Месяц | Основное направление | Что изучить и выполнить |
|---|---|---|
| 1 | Linux и компьютерные основы | Файловая система, процессы, права, службы, пользователи, терминал, основы устройства ОС. |
| 2 | Компьютерные сети | TCP/IP, OSI, IPv4, подсети, DNS, DHCP, HTTP/HTTPS, TCP и UDP. Практика с Wireshark и tcpdump. |
| 3 | Программирование | Python и Bash для автоматизации; основы C; Git; чтение чужого кода и отладка. |
| 4 | Основы безопасности | CIA triad, аутентификация, авторизация, хеширование, шифрование, модели угроз, типы уязвимостей. |
| 5 | Web Security | HTTP, cookies, sessions, SQL, JavaScript, Same-Origin Policy, OWASP Top 10 и основы API security. |
| 6 | Разведка и перечисление | Методология reconnaissance, Nmap, анализ DNS и HTTP, сбор информации в собственной лаборатории. Развитие OwlRecon. |
| 7 | Тестирование веб-приложений | Контроль доступа, XSS, SQL injection, path traversal, SSRF и другие классы уязвимостей на учебных стендах. |
| 8 | Linux и Windows Security | Пользователи, группы, службы, права, процессы, журналы, основы Active Directory и сетевой аутентификации. |
| 9 | Основы низкоуровневого программирования | C, указатели, стек и куча, представление памяти, ассемблер x86-64, ABI и работа отладчика. |
| 10 | Исследование уязвимостей | Классы ошибок памяти, анализ простых программ, чтение advisory и CVE, воспроизведение безопасных учебных примеров. |
| 11 | Основы Exploit Development | GDB, анализ crash-логов, понимание переполнения буфера и защит вроде ASLR, NX и stack canaries. Только специально подготовленные локальные задачи. |
| 12 | Итоговый проект и отчётность | Провести полный аудит учебной лаборатории, задокументировать методику, находки, доказательства, риски и рекомендации по исправлению. |

### Контрольные результаты

- **После 3-го месяца:** уверенно работать в Linux, понимать основы сетей и писать небольшие программы на Python и Bash.
- **После 6-го месяца:** выполнять базовую разведку своей лаборатории и объяснять результаты сетевого сканирования.
- **После 8-го месяца:** проводить базовые проверки веб-приложений и понимать основы Linux/Windows security.
- **После 11-го месяца:** объяснять устройство памяти процесса, анализировать простые сбои и понимать базовые механизмы защиты.
- **После 12-го месяца:** иметь несколько воспроизводимых лабораторных отчётов и один завершённый учебный проект.

## Бесплатные справочные материалы

Материалы ниже можно использовать без покупки курсов или подписок:

- [Linux man-pages](https://www.kernel.org/doc/man-pages/) — справочник по системным вызовам и командам Linux.
- [Python Documentation](https://docs.python.org/3/) — официальная документация Python.
- [OWASP](https://owasp.org/) — материалы по безопасности веб-приложений.
- [PortSwigger Web Security Academy](https://portswigger.net/web-security) — бесплатные учебные материалы и лабораторные по Web Security.
- [OverTheWire](https://overthewire.org/wargames/) — практические задания по Linux и безопасности.
- [picoCTF](https://picoctf.org/) — бесплатные задачи по различным направлениям безопасности.
- [pwn.college](https://pwn.college/) — практические материалы по системной безопасности и низкоуровневым темам.
- [MITRE ATT&CK](https://attack.mitre.org/) — база знаний о тактиках и техниках атакующих.
- [NVD](https://nvd.nist.gov/) — база данных уязвимостей.
- [GDB Documentation](https://sourceware.org/gdb/documentation/) — документация отладчика GDB.

Доступность отдельных платформ и их условия могут меняться. Перед началом задания следует проверить, что оно доступно бесплатно.

## Правила практики

1. Проверять только собственные системы, изолированные лаборатории и цели, на тестирование которых дано явное разрешение.
2. Не запускать эксперименты на случайных публичных IP-адресах.
3. Записывать команды, условия эксперимента и полученные результаты.
4. Не копировать решения без понимания того, как они работают.
5. Для каждой найденной уязвимости фиксировать возможное влияние и способ исправления.
6. Возвращаться к сложным темам и повторять их на практике.

---

# (EN) Learning Roadmap

This file tracks studied topics and defines the next steps. A status reflects current progress, not complete mastery.

**Statuses:** `Not started` · `Studying` · `Review`

## Current progress

### Linux and system administration

| Topic | Status | Next step |
|---|---|---|
| File and directory permissions | `Review` | Reinforce symbolic and numeric permissions, ownership, and groups. |
| systemd services and `systemctl` | `Studying` | Continue working with user services and their states. |
| Logs and service troubleshooting | `Studying` | Practice reading logs and identifying service failures. |
| SSH | `Not started` | Study connections, keys, and basic access configuration. |

### Networking and cybersecurity

| Topic | Status | Next step |
|---|---|---|
| TCP, UDP, and network protocols | `Studying` | Review protocol roles and data exchange. |
| TCP handshake and sequence numbers | `Studying` | Reinforce SYN, ACK, and acknowledgements with examples. |
| Nmap | `Studying` | Continue basic checks in a local lab. |
| OwlRecon and Python network scanning | `Studying` | Continue developing and documenting the learning project. |

### Programming and practice

| Topic | Status | Next step |
|---|---|---|
| Custom systemd unit files | `Studying` | Review service start, interval, and restart settings. |
| Bash scripting | `Studying` | Extend scripts for everyday automation tasks. |
| Python for networking tools | `Studying` | Continue building OwlRecon modules. |
| C and C++ | `Not started` | Start with language fundamentals, memory, and compiling small programs. |

---

## 12-month plan: Red Team and Exploit Development

This plan is designed for gradual, independent study. Its main areas are penetration-testing fundamentals, web security, networking, vulnerability research, and the foundations of exploit development.

All hands-on work must take place in an isolated lab, on systems I own, or on authorized training platforms. The plan relies on free materials and tools; paid courses, subscriptions, and services are not required.

| Month | Main focus | Topics and practical work |
|---|---|---|
| 1 | Linux and computer fundamentals | Filesystems, processes, permissions, services, users, terminal usage, and OS fundamentals. |
| 2 | Computer networking | TCP/IP, OSI, IPv4, subnetting, DNS, DHCP, HTTP/HTTPS, TCP, and UDP. Practice with Wireshark and tcpdump. |
| 3 | Programming | Python and Bash automation, C fundamentals, Git, reading code, and debugging. |
| 4 | Security fundamentals | CIA triad, authentication, authorization, hashing, encryption, threat models, and vulnerability classes. |
| 5 | Web Security | HTTP, cookies, sessions, SQL, JavaScript, Same-Origin Policy, OWASP Top 10, and API security fundamentals. |
| 6 | Reconnaissance and enumeration | Recon methodology, Nmap, DNS and HTTP analysis, and information gathering in a personal lab. Continue OwlRecon. |
| 7 | Web application testing | Access control, XSS, SQL injection, path traversal, SSRF, and other vulnerability classes in training environments. |
| 8 | Linux and Windows Security | Users, groups, services, permissions, processes, logs, Active Directory fundamentals, and network authentication. |
| 9 | Low-level programming fundamentals | C, pointers, stack and heap, process memory, x86-64 assembly, ABI, and debugging. |
| 10 | Vulnerability research | Memory error classes, simple program analysis, reading advisories and CVEs, and reproducing safe educational examples. |
| 11 | Exploit Development fundamentals | GDB, crash analysis, buffer overflow concepts, and protections such as ASLR, NX, and stack canaries. Use only intentionally vulnerable local exercises. |
| 12 | Capstone project and reporting | Assess a training lab, document methodology, findings, evidence, risks, and remediation recommendations. |

### Milestones

- **After month 3:** Work comfortably in Linux, understand networking fundamentals, and write small Python and Bash programs.
- **After month 6:** Perform basic reconnaissance in a personal lab and explain network scan results.
- **After month 8:** Perform basic web application checks and understand Linux/Windows security fundamentals.
- **After month 11:** Explain process memory, analyze simple crashes, and understand basic exploitation mitigations.
- **After month 12:** Have several reproducible lab reports and one completed learning project.

## Free reference materials

The following resources can be used without purchasing courses or subscriptions:

- [Linux man-pages](https://www.kernel.org/doc/man-pages/) — Linux system calls and command reference.
- [Python Documentation](https://docs.python.org/3/) — official Python documentation.
- [OWASP](https://owasp.org/) — web application security resources.
- [PortSwigger Web Security Academy](https://portswigger.net/web-security) — free web security learning materials and labs.
- [OverTheWire](https://overthewire.org/wargames/) — practical Linux and security challenges.
- [picoCTF](https://picoctf.org/) — free cybersecurity challenges.
- [pwn.college](https://pwn.college/) — practical systems security and low-level learning materials.
- [MITRE ATT&CK](https://attack.mitre.org/) — knowledge base of adversary tactics and techniques.
- [NVD](https://nvd.nist.gov/) — vulnerability database.
- [GDB Documentation](https://sourceware.org/gdb/documentation/) — GDB debugger documentation.

Platform availability and terms may change. Check that an exercise is currently free before starting it.

## Practice rules

1. Test only systems I own, isolated labs, or targets for which I have explicit authorization.
2. Never experiment against random public IP addresses.
3. Record commands, test conditions, and results.
4. Do not copy solutions without understanding how they work.
5. For every identified vulnerability, document its potential impact and remediation.
6. Revisit difficult topics and reinforce them through practice.
