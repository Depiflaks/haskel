# 02. Типы и ограничения

`Int -> Int -> Int` читается как `Int -> (Int -> Int)`. `Int` имеет ограниченный диапазон, `Integer` хранит целые произвольной точности, `Double` — приближённые вещественные числа, `Bool` — `True` или `False`.

Имя типа со строчной буквы, например `a`, обозначает переменную типа. В одном вызове все вхождения `a` имеют одинаковый тип. В `Num a => a -> a` часть перед `=>` ограничивает допустимые типы. Несколько требований пишут как `(Num a, Ord a) => ...`. Аннотация `(3 :: Double)` задаёт тип выражения.

| Класс | Операции |
|---|---|
| `Num` | `+`, `-`, `*` и целые литералы |
| `Eq` | Равенство `==` и неравенство `/=` |
| `Ord` | Сравнения по порядку, включая `compare`. Включает `Eq`. |
| `Integral` | Целые типы, например `Int` и `Integer`. Доступны `even`, `mod`, арифметика и сравнения. |

Обратные кавычки ставят имя функции между аргументами. ``17 `mod` 5`` и `mod 17 5` дают `2`. При положительном делителе `d` остаток лежит от `0` до `d - 1`. Делитель `0` вызывает ошибку.

```ghci
ghci> let scale x = x * 3
ghci> scale (2 :: Int)
6
ghci> scale (2.5 :: Double)
7.5
ghci> even (12 :: Integer)
True
ghci> (-7) `mod` 5 == 3
True
ghci> (4 /= 4, 2 < 5, 6 > 7, 7 >= 7)
(False,True,False,True)
```

Последний пример собирает четыре значения в кортеж. Команда `:type even` показывает сигнатуру `even :: Integral a => a -> Bool`.

## Разбор похожего задания

Напишите функцию `isMultipleOfThree n`, которая проверяет делимость на три. Она должна работать и с `Int`, и с `Integer`.

```haskell
isMultipleOfThree :: Integral a => a -> Bool
isMultipleOfThree n = n `mod` 3 == 0
```

Для `mod` нужен целочисленный тип, поэтому в сигнатуре указано `Integral a`. Литералы `3` и `0` получают тот же тип `a`, что и `n`. Сравнение остатка с нулём даёт `Bool`.

```ghci
ghci> isMultipleOfThree (-9 :: Int)
True
ghci> isMultipleOfThree (10 :: Integer)
False
```

## Практика

1. `netChange initial final` возвращает `final - initial`. Сохраните ограничение `Num`. `netChange (9 :: Int) 4` → `-5`, `netChange (1.25 :: Double) 2.5` → `1.25`.
2. `hasRemainder value divisor remainder` проверяет, равен ли остаток от деления `value` на положительный `divisor` значению `remainder`. `hasRemainder (-7) 5 3` → `True`, `hasRemainder 12 4 1` → `False`.

Проверка из папки урока.

```bash
runghc -XHaskell2010 Tests.hs
```
