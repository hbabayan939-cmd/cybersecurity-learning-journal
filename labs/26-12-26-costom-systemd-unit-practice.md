# (RU) Вторая лабораторная: Собственная служба для Systemd

- **Дата** 26.12.2026
- **Тема** Написание собственной службы для systemd
- **Инструмент (почти)** Systemd

## Цель и что я узнал

Во время практики я написал свой лисный unit для systemd и проверял его на своём компьютере.
Unit называется timewriter и относится к типу service. Он записывет в лог текущую дату и время.
Для начало я презапустиль пользовательские демоны чтобы systemd смог их увидеть.

```bash
systemctl --user daemon-reload
```

После чего я уже запустил свою службу и проверил его состояние (статус). Вывод длинный поэтому я прикрепил скриншот с терминала.

<div>
    <img src="../assets/screenshots/costom-unit-for-systemd.jpg" alt="timewriter status">
</div>

Вывод показал что служба работает и уже запушена. Служба записывает дату и время с задержкой в 10 секунд.
Используя команду `cat` я посмотрел запись логов и убедился что всё работает корректно.
Так же служба имеет функцию при котором после падение он перезапускается.

<div>
    <img src="../assets/screenshots/costom-unit-for-systemd-log.jpg" alt="timewriter log">
</div>

---

# (EN) Second Lab: Creating a Custom Systemd Service

- **Date:** 26.12.2026
- **Topic:** Creating a custom service for systemd
- **Tool:** Systemd

## Goal and What I Learned

During this practical exercise, I created my own systemd unit file and tested it on my computer.
The unit is called `timewriter` and is of type `service`. Its purpose is to write the current date and time to a log file.
First, I reloaded the user-level systemd daemons so that systemd could recognize the new unit file.

```bash
systemctl --user daemon-reload
```

After that, I started my service and checked its status using the `status` command. Since the output was quite long, I attached a screenshot from the terminal.
<div>
    <img src="../assets/screenshots/costom-unit-for-systemd.jpg" alt="timewriter status">
</div>
The output showed that the service was running successfully. The service writes the current date and time to the log file every 10 seconds.
I used the `cat` command to view the log entries and verify that everything was working correctly.
The service also has a restart feature: if it crashes, systemd automatically restarts it.
<div>
    <img src="../assets/screenshots/costom-unit-for-systemd-log.jpg" alt="timewriter log">
</div>
