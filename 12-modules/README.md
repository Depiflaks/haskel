# 12. Модули и стандартные библиотеки

`module Example (lowerAfterSpace) where` задаёт имя модуля и экспортирует только `lowerAfterSpace`. Без списка экспорта доступны все объявления верхнего уровня. Без заголовка модуль называется `Main`. Имя импортируемого модуля соответствует пути к файлу, поэтому из корня `import Modulemy` находит `Modulemy.hs`.

Импорты идут перед определениями. `import Data.Char (toLower)` импортирует одно имя, а `import Modulemy` — все экспортированные имена. `Prelude` подключается автоматически.

В `Data.Char` функция `isSpace :: Char -> Bool` распознаёт пробельные символы, включая `'\t'` и `'\n'`. `toLower :: Char -> Char` переводит букву в нижний регистр, если это возможно.

Сохраните пример как `Example.hs` в отдельной папке и откройте через `ghci -XHaskell2010 Example.hs`.

```haskell
module Example (lowerAfterSpace) where

import Data.Char (isSpace, toLower)

lowerAfterSpace :: String -> String
lowerAfterSpace = map toLower . dropWhile isSpace
```

```ghci
ghci> lowerAfterSpace "  Ab"
"ab"
```

`compare :: Ord a => a -> a -> Ordering` возвращает `LT`, `EQ` или `GT`, когда первый аргумент меньше, равен или больше второго.

| Функция из `Data.List` | Результат |
|---|---|
| `groupBy :: (a -> a -> Bool) -> [a] -> [[a]]` | Собирает соседние элементы, сравнивая каждый с первым в группе. При несовпадении начинает новую группу. В `ex1` группы одной чётности могут повторяться. |
| `sortBy :: (a -> a -> Ordering) -> [a] -> [a]` | Сортирует по функции сравнения, сохраняя порядок элементов с результатом `EQ`. В `ex2` ключ `last x` — сумма в конце строки. |
| `nub :: Eq a => [a] -> [a]` | Оставляет первые вхождения в исходном порядке. В `ex4` применяется после отбора повторяющихся строк. |

```ghci
ghci> import Data.List (groupBy, nub, sortBy)
ghci> compare 2 5
LT
ghci> groupBy (==) [3,3,1,3]
[[3,3],[1],[3]]
ghci> sortBy (\x y -> compare (last x) (last y)) [[9,2],[5,1],[8,2]]
[[5,1],[9,2],[8,2]]
ghci> nub ["b","a","b","a","c"]
["b","a","c"]
```

## Разбор похожего задания

Создайте модуль `Rankings`, который экспортирует функцию `longestFirst`. Она сортирует строки от длинных к коротким и сохраняет порядок строк одинаковой длины.

Сохраните код как `Rankings.hs` в отдельной папке и выполните `ghci -XHaskell2010 Rankings.hs`.

```haskell
module Rankings (longestFirst) where

import Data.List (sortBy)

longestFirst :: [String] -> [String]
longestFirst = sortBy longerBefore

longerBefore :: String -> String -> Ordering
longerBefore x y = compare (length y) (length x)
```

Импортируем только `sortBy`. Если `x` длиннее `y`, сравнение возвращает `LT` и `sortBy` ставит `x` раньше. При равной длине результат `EQ` сохраняет исходный порядок. В список экспорта входит только `longestFirst`, поэтому другие модули могут вызвать её через `import Rankings (longestFirst)`.

```ghci
ghci> longestFirst ["x","tea","sun","go"]
["tea","sun","go","x"]
```

## Практика

Дополните выборочный импорт из `Data.List` в `Solution.hs`.

1. `clusterLengths labels` группирует соседние строки одинаковой длины через `groupBy`. `clusterLengths ["a","b","rr","xy","q"]` → `[["a","b"],["rr","xy"],["q"]]`, `clusterLengths []` → `[]`.
2. `uniqueByLength labels` убирает точные повторы через `nub`, затем сортирует по длине через `sortBy` и `compare`. При равной длине сохраняйте порядок первого появления. `uniqueByLength ["zz","b","aa","b","c","zz"]` → `["b","c","zz","aa"]`, `uniqueByLength ["",""]` → `[""]`.

Проверка из папки урока.

```bash
runghc -XHaskell2010 Tests.hs
```
