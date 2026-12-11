# 09. Композиция функций

Композиция `(f . g) x` равна `f (g x)`. Функции применяются справа налево. Тип результата `g` должен совпасть с типом аргумента `f`. Определение без явного аргумента, например `countKept = length . filter (> 0)`, пишут в стиле point-free.

`reverse` переворачивает конечный список. `dropWhile` удаляет элементы с начала, пока предикат даёт `True`. С первого `False` сохраняется весь хвост.

```ghci
ghci> (length . filter (> 0)) [-2,1,7,0]
2
ghci> reverse [2,3,4]
[4,3,2]
ghci> dropWhile (== 0) [0,0,3,0]
[3,0]
ghci> dropWhile (== ' ') (reverse "a  ")
"a"
```

`normalize` убирает пробельные символы слева, переворачивает строку, убирает их с другого края, восстанавливает порядок и применяет `map toLower`. Функции `isSpace` и `toLower` разобраны в уроке 12.

## Разбор похожего задания

Напишите функцию `trimTrailingDashes`, которая убирает дефисы с конца строки. Запишите композицию без явного аргумента.

```haskell
trimTrailingDashes :: String -> String
trimTrailingDashes = reverse . dropWhile (== '-') . reverse
```

Правый `reverse` переносит конечные дефисы в начало. `dropWhile` удаляет их до первого символа, отличного от дефиса. Левый `reverse` восстанавливает порядок оставшихся символов.

```ghci
ghci> trimTrailingDashes "-a-b--"
"-a-b"
ghci> trimTrailingDashes "---"
""
```

## Практика

1. `reverseWithoutLeadingZeros` убирает начальные нули и переворачивает остаток. Используйте композицию без явного аргумента-списка. `reverseWithoutLeadingZeros [0,3,0,8,0]` → `[0,8,0,3]`, `reverseWithoutLeadingZeros [0,0]` → `[]`.
2. `lowReadingsBackwards limit` возвращает функцию, которая оставляет значения строго ниже `limit` в обратном порядке. Запишите правую часть через композицию. `lowReadingsBackwards 5 [4,5,1,7]` → `[1,4]`, `lowReadingsBackwards 0 [0,1]` → `[]`.

Проверка из папки урока.

```bash
runghc -XHaskell2010 Tests.hs
```
