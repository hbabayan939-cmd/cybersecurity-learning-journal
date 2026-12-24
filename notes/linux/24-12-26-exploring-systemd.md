# (RU) Моё знакомство с Systemd и для чего он

До этого я уже слышал о systemd и наблюдал за спором который длится и посей день о том нужен ли он в Linux копьютерах или нет.
Если вы учитесь, пишите код, практикуетесь то systemd вам в целом не особо мешает как и мне. Но я часто видел людей которые яростно твердят о том что systemd это плохо и.д
Они специально устанавливают дистрибутивы без него и буквально призывают к этому многим.
Лично для меня systemd важная часть моей системы и без него мне не обойтись, так же как и многим пользователям Linux компютеров.

## Что такое Systemd

Systemd это программа которая автоматически запускает службы без которых компьютер не сможет нормально функцанировать.
Он упровляет всем что происходит в системе - запускает службы, монтирует диски, следит за тем чтобы упавшая программа встала и выключает всё при отключение компьютера.
Он не просто запускает программу он скорее контролирует за ней чтобы она после падении сново встала и начала работать.
Службы могут быть как для личного пользования(сайт или сервер баз данных) так и для работы системы(например сеть).
Чтобы systemd знал что и как запускать для него пишут юнити (units). Юнити это файл в котором написано инструкция - как программа называется, как её запустить и что делать если она упала.
У юнитов есть разновидности, из много но основние это - service, timer и target

| Разновидность | Объяснение |
|---|---|
| Service | Обычная программа - служба |
| Timer | Будильник который запускает задачу по расписанию |
| Target | Група объединяющая несколько юнитов |

## Нужен ли он вам

Обычному пользователю он важен но напрямую с ним вы не работаете. Он делает фоновую работу которую вы не замечаете пока всё исправно.
Он загружает систему - монтировка дисков, сеть, звук и т.д. Он управляет сеатом входа - экран входа и рабочий стол и вцелом за много чем он следит.
Но знание базовых systemd команд это полезно на случие того если чтото упало или перестало работать.
Systemd управляется через команду `systemctl` и запускается через `sudo`.

**Базовые команды**

```bash
sudo systemctl start имя
sudo systemctl stop имя
systemctl status имя
sudo systemctl restart имя
sudo systemctl enable имя
sudo systemctl disable имя
```

# (EN) My Introduction to Systemd and What It Is Used For

Before this, I had already heard about systemd and had seen the ongoing debate about whether it belongs on Linux computers or not.
If you are learning, writing code, or practicing, systemd probably doesn't bother you much — at least, it doesn't bother me. However, I have often seen people passionately arguing that systemd is bad.
Some of them deliberately install Linux distributions without it and actively encourage others to do the same.
Personally, I consider systemd an important part of my system, and I can't imagine using my computer without it, just like many other Linux users.

## What Is Systemd?

Systemd is a program that automatically starts services required for a computer to function properly.
It manages many things happening in the system — starting services, mounting disks, monitoring services to make sure they restart if they crash, and shutting everything down when the computer is turned off.
It doesn't just start programs; it also monitors them to ensure that they can restart and continue working after a failure.
Services can be used for personal purposes (such as hosting a website or a database server) or for essential system operations (such as networking).
To tell systemd what to start and how to manage it, we create units. A unit is a configuration file containing instructions — the name of a program, how to start it, and what to do if it crashes.
There are several types of units. The most common ones are **service**, **timer**, and **target**.

| Unit Type | Explanation |
|---|---|
| Service | A regular background service or program. |
| Timer | An alarm clock that runs a task according to a schedule. |
| Target | A group that brings multiple units together. |

## Do You Need It?

Systemd is important for ordinary users, even if they don't interact with it directly. It handles background tasks that you usually don't notice as long as everything works correctly.
It boots the system, mounts disks, starts networking, manages audio, and much more. It also manages the login session, including the login screen and desktop environment.
However, knowing some basic systemd commands is useful in case something crashes or stops working.
Systemd is managed through the `systemctl` command, often using `sudo` for administrative operations.

**Basic commands:**

```bash
sudo systemctl start name
sudo systemctl stop name
systemctl status name
sudo systemctl restart name
sudo systemctl enable name
sudo systemctl disable name
```
