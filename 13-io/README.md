# 13. Ввод-вывод

`IO a` — действие ввода-вывода с результатом типа `a`. У типа `()` одно значение, тоже `()`, поэтому `IO ()` обозначает действие без полезного результата. `main` — точка входа. В `2.hs` GHC выводит сигнатуры действий.

В `do` действия идут по порядку. Запись `name <- действие` даёт имя результату для следующих строк. `let name = выражение` вводит чистое вычисление без `in`. Несколько определений выравнивают. `return value` создаёт действие с результатом `value`. В последней строке оно задаёт результат блока.

- `getLine :: IO String` читает строку без завершающего перевода строки.
- `putStr :: String -> IO ()` выводит строку как есть. В литерале `\n` обозначает перевод строки.
- `print` выводит результат `show` и перевод строки. `show` работает со значениями класса `Show`, например числами, строками и списками чисел. Для строк он добавляет кавычки и экранирует специальные символы.

`case` может выбрать действие в конце `do`. Сохраните пример как `ConsoleDemo.hs` и запустите `runghc -XHaskell2010 ConsoleDemo.hs`. Ввод `count` даёт `3`, остальное — `unknown`.

```haskell
main :: IO ()
main = do
  command <- getLine
  case command of
    "count" -> print (length "abc")
    _       -> putStr "unknown\n"
```

`FilePath` — синоним `String`. `readFile :: FilePath -> IO String` читает файл лениво. `writeFile :: FilePath -> String -> IO ()` создаёт или перезаписывает файл. Используйте разные пути, иначе перезапись может помешать чтению.

`lines` делит текст по переводам строк, сохраняя пустые строки. Завершающий перевод строки не добавляет лишнего элемента. `unlines` добавляет `\n` после каждой строки, а из `[]` делает `""`.

```ghci
ghci> lines "a\n\nb\n"
["a","","b"]
ghci> lines ""
[]
ghci> unlines ["a","","b"]
"a\n\nb\n"
ghci> unlines []
""
ghci> show 12
"12"
```

Сохраните пример как `FileDemo.hs`. Рядом создайте `demo-input.txt` с текстом `Hello` и выполните `runghc -XHaskell2010 FileDemo.hs`. В `demo-output.txt` получится `hello` с переводом строки.

```haskell
import Data.Char (toLower)

main :: IO ()
main = do
  content <- readFile "demo-input.txt"
  let lower = map toLower content
      rows = lines lower
  writeFile "demo-output.txt" (unlines rows)
```

В `ex4` выражение `filter (== line) inputLines` находит все вхождения нормализованной строки `line`. Условие `length ... > 1` отбирает повторы, `nub` оставляет первые вхождения, `unlines` собирает текст. Меню в `2.hs` читает результат и выводит его через `putStr`.

## Разбор похожего задания

Напишите функцию `numberFileLines source target`, которая читает файл и записывает в другой файл те же строки с номерами от единицы. Между номером и текстом ставьте `|`. Пустые строки тоже нумеруйте.

```haskell
numberFileLines :: FilePath -> FilePath -> IO ()
numberFileLines source target = do
  content <- readFile source
  let numbered = zip ([1 ..] :: [Integer]) (lines content)
      output = [show n ++ "|" ++ row | (n, row) <- numbered]
  writeFile target (unlines output)

main :: IO ()
main = numberFileLines "number-input.txt" "number-output.txt"
```

`<-` даёт имя содержимому файла. В `let` выражение `lines` разбивает текст на строки, `zip` добавляет номера, а `++` соединяет номер, разделитель и текст. В последней строке `do` вызов `writeFile` записывает результат `unlines`.

Сохраните программу как `NumberLines.hs`. В той же папке создайте `number-input.txt` со строками `cat` и `ab` и одной пустой строкой между ними. Выполните `runghc -XHaskell2010 NumberLines.hs`. Файл `number-output.txt` будет содержать три строки.

```text
1|cat
2|
3|ab
```

## Практика

1. `writeLineLengths source target` читает файл и записывает длины исходных строк по одному числу на строку. Пробелы входят в длину. Пути разные. Используйте `lines`, `map`, `length`, `show` и `unlines`. `"cat\n\nab\n"` → `"3\n0\n2\n"`, `""` → `""`.
2. `countNonEmptyLines source` читает файл и возвращает в `IO` число строк, отличных от `""`. Строка из пробелов считается непустой. Используйте `filter`, `length` и `return`. `"one\n\n \n"` → `2`, `""` → `0`.

Проверка из папки урока. Тесты сами создают и удаляют временные файлы.

```bash
runghc -XHaskell2010 Tests.hs
```
