# (RU) Опыт работы с интернет-протоколами

Знание интернет-протоколов — одна из основных вещей, которыми нужно владеть, чтобы стать специалистом по КБ (кибербезопасности).
Помимо ведения этого дневника, я параллельно учусь на Full Stack веб-разработчика. Для меня протоколы `HTTP/HTTPS` стали такими же любимыми, как моя собака (у меня нет собаки).
Постоянное использование `Postman` начало меня выматывать, и я решил эту проблему по-своему — использовать его только тогда, когда это критически необходимо.
А до этого делайте что хотите, я устал от Postman и теперь открываю эту программу только для того, чтобы её обновить.
Там, где я учусь веб-разработке, мы используем `React`, `PostgreSQL` и `Django`. Мой предыдущий преподаватель говорил проверять методы `GET`, `POST`, `PATCH` и другие через `Postman`.
Новый преподаватель, наоборот, говорит, что пользоваться этой программой не нужно, и предложил свой вариант. Честно говоря, мне не по душе ни первый, ни второй метод.
Когда я начал постепенно изучать интернет-протоколы и их разновидности, а также коды ответов сервера вроде `100`, `200`, `300` и, конечно же, всем известного кода ошибки `404`, я понял, что всё это касается не только веб-разработки, но и взаимодействия с серверами в целом.
Тогда я начал изучать интернет-протоколы и понял, что каждый протокол, как и каждый код ответа сервера, выполняет свою определённую функцию.
Посмотрев кучу видео и прочитав немало информации в интернете о модели OSI, её уровнях и протоколах, я превратил свою базу знаний из «Ну, HTTPS — это безопасный сайт, а HTTP — нет» в нечто более серьёзное.

## Опыт с Postman

Часто, когда я проверял соединение с сервером через `Postman`, в большинстве случаев мне попадались коды `200`, `501` и, конечно же, `404`.
Я не люблю эту программу не потому, что она плохая, а потому, что нам её слишком активно навязывали.
От нас требовали использовать Postman для каждого задания и проекта, но, как вы уже поняли, я так не делал.
Этой программой я пользовался всего несколько раз, и каждый раз — только тогда, когда меня заставляли. В остальных ситуациях я обходился без неё.

## Что такое модель OSI?

Если говорить кратко, то это концептуальная модель, которая описывает, как данные передаются по сети через несколько уровней.
Эта модель состоит из семи уровней, каждый из которых отвечает за определённые функции сетевого взаимодействия.

| Уровень | Название | Примеры протоколов |
|---|---|---|
| 7 | Прикладной | HTTP/HTTPS, SSH, DNS |
| 6 | Представления | TLS/SSL, UTF-8 |
| 5 | Сеансовый | Управление сеансами |
| 4 | Транспортный | TCP, UDP |
| 3 | Сетевой | IP, ICMP |
| 2 | Канальный | Ethernet, Wi-Fi, MAC |
| 1 | Физический | Кабели, радиосигналы, биты |

Из всех этих протоколов и уровней мне больше всего приходилось работать с `HTTP/HTTPS`, `SSH`, `TCP`, `IP` и `ICMP`.
Если с `HTTP/HTTPS` всё понятно из-за описанного выше опыта с `Postman`, то с остальными протоколами нужно немного разобраться.
С `SSH` я работал, когда создавал ключи для различных GitHub-репозиториев, чтобы подключаться к удалённым серверам.
С `TCP` я работал и продолжаю работать, когда создаю собственный сервер, основанный на этом протоколе. Этот проект есть в моём GitHub-аккаунте: [TCP-Echo-Server](https://github.com/hbabayan939-cmd/TCP-Echo-Server).
`IP` и `ICMP` я использовал, когда учился работать с инструментом `Metasploit`, но это уже совсем другая история.

---

# (EN) Experience with Internet Protocols

Knowledge of internet protocols is one of the fundamental things you need to master if you want to become a cybersecurity specialist.
Alongside maintaining this journal, I'm also studying to become a Full Stack Web Developer. HTTP/HTTPS protocols have become as dear to me as my dog (I don't have a dog).
Constantly using `Postman` started to wear me out, so I decided to solve this problem my own way: I'll only use it when it's absolutely necessary.
Until then, do whatever you want. I'm tired of Postman, and now I only open this application to update it.
At the place where I'm studying web development, we use `React`, `PostgreSQL`, and `Django`. My previous instructor told us to test `GET`, `POST`, `PATCH`, and other HTTP methods using `Postman`.
My new instructor, on the other hand, says there's no need to use this application and suggested an alternative approach. Honestly, I'm not particularly fond of either method.
As I gradually started learning about internet protocols, their different types, and server response codes such as `100`, `200`, `300`, and, of course, the well-known `404` error, I realized that all of this is relevant not only to web development but also to server communication in general.
That's when I started studying internet protocols more seriously and realized that every protocol, just like every server response code, serves a specific purpose.
After watching countless videos and reading quite a bit of information online about the OSI model, its layers, and protocols, I managed to turn my knowledge from "Well, HTTPS is a secure website, while HTTP isn't" into something much more substantial.

## Experience with Postman

Quite often, when testing connections to servers using `Postman`, I would encounter response codes such as `200`, `501`, and, of course, `404`.
I don't dislike this application because it's bad, but because it was pushed on us way too aggressively.
We were required to use Postman for every assignment and project, but as you've probably already figured out, I didn't follow that rule.
I've only used this application a handful of times, and every single time it was because I was forced to. In all other situations, I managed just fine without it.

## What is the OSI Model?

To put it simply, the OSI model is a conceptual framework that describes how data is transmitted across a network through several layers.
The model consists of seven layers, each responsible for specific functions in network communication.

| Layer | Name | Protocol Examples |
|---|---|---|
| 7 | Application | HTTP/HTTPS, SSH, DNS |
| 6 | Presentation | TLS/SSL, UTF-8 |
| 5 | Session | Session management |
| 4 | Transport | TCP, UDP |
| 3 | Network | IP, ICMP |
| 2 | Data Link | Ethernet, Wi-Fi, MAC |
| 1 | Physical | Cables, radio signals, bits |

Out of all these protocols and layers, the ones I've had the most hands-on experience with are `HTTP/HTTPS`, `SSH`, `TCP`, `IP`, and `ICMP`.
If `HTTP/HTTPS` is already familiar to me thanks to the Postman experience described above, the other protocols require a bit more explanation.
I've worked with `SSH` when generating keys for various GitHub repositories to connect to remote servers.
I've also worked with `TCP`, and continue to do so, while developing my own server based on this protocol. You can find this project on my GitHub account: [TCP-Echo-Server](https://github.com/hbabayan939-cmd/TCP-Echo-Server).
I used `IP` and `ICMP` while learning how to work with the `Metasploit` framework, but that's a completely different story.