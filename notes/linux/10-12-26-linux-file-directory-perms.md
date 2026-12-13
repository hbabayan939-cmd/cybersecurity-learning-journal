## (RU) Права  доступа к файлу или каталогу 

До этого момента я думал что если есть файл к которому у меня нет доступа то я запросто смогу получить их с помощью команды `chmod`.
Но как оказалось этого ещё не достаточно чтобы получить права на использование того или иного файла, даже если при установке програмы владельцем система назначает вас.
Я примерно год пользуюсь компьютером на базе ядра линукс но только относительно недавно я максимально понял что значут буквы `drwxrwxr-x` в терминале (картинка снизу).
Самая простая и базовая команда `ls -la` которая и возвращает эти буквы(смотря какие файлы или директории есть в каталоге) дало мне понять что мне можно делать с определёнными файлами.

<div>
    <img src="./assets/screenshots/directory-perms.jpg" alt="directory-perms">
</div>

Полный доступ к файлу или каталогу могут иметь только владелец или определённая группа людей.
Буквы `rwx` означают <<Читать, писать и исполнять>> (read, write, execute). Такие права есть у владельца файла или у той грубы пользователей кому она доступна.
Всем остальным у кого нет таких прав в терминале обычно выводятся буквы `r-x`, тоесть только читать и исполнять.
Обычно полный доступ к файлам  и каталогам выглядит вот так - 
Представим у вас есть некий каталог с файлами и в терминале при вводе `ls -la` вам терминал возврашет следующие

`drwxrwxr-x labs`<br>
`drwxrwxr-x notes`<br>
`-rw-rw-r-- README.md`<br>
`-rw-rw-r-- RESOURCES.md`<br>
`-rw-rw-r-- ROADMAP.md`

`drwxrwxr-x` -> Владелец или група | Полный доступ   | Остальные | Читать и исполнять
`-rw-rw-r--` -> Владелец или група | Читать и писать | Остальные | Только читать

Так же я узнал что у каждой буквы прав есть своё число, что даёт возможность использовать `chmod` более правельно 

| Права | Число |
|-------|-------| 
|  `r`  |   4   |    
|  `w`  |   2   |
|  `x`  |   1   |
|  `-`  |   0   |

И все эти числа складывая между собой можно получить так сказать специальный аргумент для `chmod` чтобы получить те права которые нам нужны.

`rwx` = 4 + 2 + 1 = 7<br>
`rw-` = 4 + 2 = 6<br>
`r-x` = 4 + 1 = 5 <br>
`r--` = 4 = 4

Но при этом нужно быть осторожным с командой `chmod 777` так как оно даёт полный доступ к определённому фалу всем пользователям компютера.

-------------------------------------------------------------------------------------------------------------------------------------------

## (EN) File or Directory Access Permissions

Up until now, I thought that if there was a file I didn’t have access to, I could easily gain access to it using the `chmod` command.
But as it turns out, that’s not enough to gain permission to use a particular file, even if the system designates you as the owner when you install a program.
I’ve been using a Linux-based computer for about a year, but it was only relatively recently that I fully understood what the letters `drwxrwxr-x` mean in the terminal (see image below).
The simplest and most basic command, `ls -la`—which displays these characters (depending on which files or directories are in the directory)—helped me understand what I can do with specific files.

<div>
    <img src="../assets/screenshots/directory-perms.jpg" alt="directory-perms">
</div>

Only the owner or a specific group of people can have full access to a file or directory.
The letters `rwx` stand for “read, write, and execute.” These permissions are granted to the file owner or to the group of users to whom the file is accessible.
For everyone else who does not have these permissions, the terminal typically displays `r-x`, meaning read and execute only.
Full access to files and directories usually looks like this:
Suppose you have a directory containing files, and when you enter `ls -la` in the terminal, it returns the following:

`drwxrwxr-x labs`<br>
`drwxrwxr-x notes`<br>
`-rw-rw-r-- README.md`<br>
`-rw-rw-r-- RESOURCES.md`<br>
`-rw-rw-r-- ROADMAP.md`

`drwxrwxr-x` -> Owner or group | Full access         | Others | Read and execute
`-rw-rw-r--` -> Owner or group | Read and write | Others | Read only

I also learned that each permission character has its own numerical value, which allows us to use `chmod` more effectively

| Permission | Number |
|-------|-------|
|  `r`  |   4   |
|  `w`  |   2   |
|  `x`  |   1   |
|  `-`  |   0   |

By adding these numbers together, you can create a sort of special argument for `chmod` to set the permissions you need.

`rwx` = 4 + 2 + 1 = 7<br>
`rw-` = 4 + 2 = 6<br>
`r-x` = 4 + 1 = 5<br>
`r--` = 4 = 4

However, you need to be careful with the `chmod 777` command, as it grants full access to a specific file to all users on the computer.
