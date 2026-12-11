# 05. Условия и ошибки

- У `if условие then x else y` условие типа `Bool`, а обе ветки одного типа. Вычисляется выбранная ветка.
- Guards идут после имени и аргументов в виде `| условие = результат`. Срабатывает первый истинный guard. Последним обычно ставят `otherwise` (это `True`).
- `case выражение of` проверяет образцы сверху вниз. Ветви `образец -> результат` выравнивают, а в одну строку пишут внутри `{ ... }` с разделителем `;`. Строковый литерал совпадает с такой же строкой, `_` — с любым значением. Если совпадения нет, вычисление даёт ошибку.
- `error "сообщение"` вызывает ошибку при вычислении и подходит для любого ожидаемого типа.
- `||` — логическое «или». При `True` слева правая часть не вычисляется.

В `ex3` guard проверяет длины списков и нули во втором списке до вычисления остатков.

```ghci
ghci> if 7 > 3 then "open" else "closed"
"open"
ghci> let fee n | n < 0 = error "negative" | n == 0 = 0 | otherwise = 5
ghci> fee 0
0
ghci> fee 4
5
ghci> let actionCode action = case action of { "go" -> 1; _ -> 0 }
ghci> actionCode "pause"
0
ghci> True || (3 == 4)
True
```

```haskell
modeCode :: String -> Int
modeCode mode = case mode of
  "on" -> 1
  _    -> 0
```

## Разбор похожего задания

Напишите функцию `temperatureLabel degrees`. Для отрицательной температуры верните `"below zero"`, для нулевой — `"zero"`, для положительной — `"above zero"`.

```haskell
temperatureLabel :: Int -> String
temperatureLabel degrees
  | degrees < 0  = "below zero"
  | degrees == 0 = "zero"
  | otherwise    = "above zero"
```

Guards проверяются сверху вниз. При `degrees = 0` первая проверка даёт `False`, а вторая — `True`. До `otherwise` доходят только положительные значения.

```ghci
ghci> temperatureLabel (-1)
"below zero"
ghci> temperatureLabel 0
"zero"
ghci> temperatureLabel 1
"above zero"
```

## Практика

1. Реализуйте `shippingFee size` через guards. Для `size < 0` вызовите `error "negative size"`. Для нуля верните `0`, для размеров 1–10 — `5`, для больших — `12`. `shippingFee 10` → `5`, `shippingFee 11` → `12`.
2. `signalValue signal` реализуйте через `case`. Верните `0` для `"red"`, `1` для `"amber"`, `2` для `"green"`. Для любой другой строки вызовите `error "unknown signal"`. `signalValue "amber"` → `1`, `signalValue ""` → ошибка.

Проверка из папки урока.

```bash
runghc -XHaskell2010 Tests.hs
```
