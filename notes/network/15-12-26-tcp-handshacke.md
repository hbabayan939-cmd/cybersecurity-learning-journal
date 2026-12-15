# Модель TCP/IP и трёхстороннее рукопожатие TCP

## Модель TCP/IP

Изучая эту тему, я узнал, что набор протоколов TCP/IP лежит в основе обмена данными в интернете и других IP-сетях. Обычно в модели TCP/IP выделяют четыре уровня. Их соответствие семиуровневой модели OSI приблизительное: модели описывают сетевое взаимодействие с разных точек зрения.

- **Канальный уровень:** передача кадров в пределах одного канала или локальной сети; примеры - Ethernet и Wi-Fi.
- **Межсетевой уровень:** IP-адресация и маршрутизация пакетов между сетями; основной протокол - IP.
- **Транспортный уровень:** передача данных между приложениями; основные протоколы - TCP и UDP.
- **Прикладной уровень:** протоколы, которыми пользуются приложения, например HTTP, DNS, SSH и SMTP.

## TCP и UDP

TCP предоставляет надёжный упорядоченный поток байтов: подтверждает полученные данные и повторно передаёт потерянные сегменты, пока соединение остаётся работоспособным. Если соединение разорвано, TCP не может гарантировать доставку данных приложению.

UDP не гарантирует доставку, порядок получения или отсутствие дубликатов. Сам UDP не повторяет потерянные датаграммы; если приложению нужны такие гарантии, их должна обеспечить логика приложения или другой протокол поверх UDP.

## Трёхстороннее рукопожатие TCP

Перед передачей данных TCP обычно устанавливает соединение с помощью трёх сообщений: `SYN`, `SYN-ACK` и `ACK`. У каждой стороны есть свой начальный номер последовательности (ISN). Номера последовательности относятся к байтам потока, а не к сегментам целиком.

Например, пусть начальный номер клиента `x = 1000`, а сервера `y = 5000`:

| Шаг | Клиент → сервер | Сервер → клиент | Значение |
|---|---|---|---|
| 1 | `SYN, seq=1000` | - | Клиент начинает соединение со своим ISN. |
| 2 | - | `SYN-ACK, seq=5000, ack=1001` | Сервер сообщает свой ISN и подтверждает SYN клиента. |
| 3 | `ACK, seq=1001, ack=5001` | - | Клиент подтверждает SYN сервера; соединение установлено. |

Сегмент `SYN` занимает одно значение в пространстве номеров последовательности. Поэтому, если клиент отправляет данные после `SYN` с начальным `seq=1000`, первый байт данных имеет номер `1001`. Поле `ack` содержит номер, который отправитель ожидает получить следующим.

Если затем отправить 500 байт данных, начиная с `seq=1001`, эти байты будут иметь номера от `1001` до `1500`, а следующий байт получит номер `1501`.

- **SYN** - флаг, используемый для начала соединения и согласования начальных номеров последовательности.
- **ACK** - флаг, указывающий, что поле подтверждения действительно; значение `ack` обозначает следующий ожидаемый номер последовательности.

# (EN) The TCP/IP Model and the TCP Three-Way Handshake

## The TCP/IP model

While studying this topic, I learned that the TCP/IP protocol suite underlies data exchange on the Internet and other IP networks. The TCP/IP model is commonly described as having four layers. Their mapping to the seven-layer OSI model is approximate: the models describe network communication from different perspectives.

- **Link layer:** transfers frames over a single link or local network; examples include Ethernet and Wi-Fi.
- **Internet layer:** handles IP addressing and routing packets between networks; IP is its main protocol.
- **Transport layer:** transfers data between applications; the main protocols are TCP and UDP.
- **Application layer:** contains protocols used by applications, such as HTTP, DNS, SSH, and SMTP.

## TCP and UDP

TCP provides a reliable, ordered byte stream: it acknowledges received data and retransmits lost segments while the connection remains viable. If the connection is lost, TCP cannot guarantee that the data will be delivered to the application.

UDP does not guarantee delivery, ordering, or protection against duplicates. UDP itself does not retransmit lost datagrams; if an application needs those guarantees, the application logic or another protocol running over UDP must provide them.

## The TCP three-way handshake

Before transferring data, TCP usually establishes a connection with three messages: `SYN`, `SYN-ACK`, and `ACK`. Each side has its own initial sequence number (ISN). Sequence numbers refer to bytes in the stream, not to whole segments.

For example, let the client's initial sequence number be `x = 1000` and the server's be `y = 5000`:

| Step | Client → Server | Server → Client | Meaning |
|---|---|---|---|
| 1 | `SYN, seq=1000` | - | The client starts the connection with its ISN. |
| 2 | - | `SYN-ACK, seq=5000, ack=1001` | The server provides its ISN and acknowledges the client's SYN. |
| 3 | `ACK, seq=1001, ack=5001` | - | The client acknowledges the server's SYN; the connection is established. |

A `SYN` segment consumes one value in the sequence number space. Therefore, if the client sends data after a `SYN` with initial `seq=1000`, the first data byte is numbered `1001`. The `ack` field contains the number the sender expects to receive next.

If 500 bytes of data are then sent starting at `seq=1001`, those bytes are numbered from `1001` through `1500`, and the next byte is numbered `1501`.

- **SYN** is a flag used to initiate a connection and synchronize initial sequence numbers.
- **ACK** is a flag indicating that the acknowledgment field is valid; the `ack` value identifies the next expected sequence number.
