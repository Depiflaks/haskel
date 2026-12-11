# 11. Локальные объявления

`let имя = выражение in результат` вводит локальное имя. Объявления выравнивают по первому имени. Блок `where` размещают под уравнением с отступом, а его объявления — с ещё большим отступом. Имена из `where` видны в правой части уравнения и во всех его guards.

`fromIntegral` переводит целое в другой числовой тип. Аннотация `:: Double` задаёт тип перед `sqrt`. Корень берут из неотрицательного числа. `floor` округляет вниз до целого, например `floor (-2.1)` даёт `-3`.

```ghci
ghci> let width = 3 in width * width
9
ghci> sqrt (fromIntegral (81 :: Int) :: Double)
9.0
ghci> (floor (-2.1 :: Double) :: Int)
-3
```

```haskell
wholeRoot :: Int -> Int
wholeRoot n = floor root
  where
    root = sqrt (fromIntegral n :: Double)
```

В `isSquare` сначала вычисляется целый кандидат на корень, затем проверяется `root * root == n`. Для больших чисел важны диапазон `Int` и точность `Double`. В контрольной вход ограничен суммой двух квадратов чисел до 600.

## Разбор похожего задания

Напишите функцию `floorMean left right`, которая находит среднее двух целых чисел от −1000 до 1000 и округляет его вниз. Дайте имена сумме и среднему в одном `let`.

```haskell
floorMean :: Int -> Int -> Int
floorMean left right =
  let total = left + right
      mean = (fromIntegral total :: Double) / 2
  in floor mean
```

Имена `total` и `mean` начинаются в одной колонке. `fromIntegral` переводит сумму в `Double`, чтобы деление сохранило дробную часть. После `in` функция `floor` округляет среднее вниз, поэтому из `-2.5` получается `-3`.

```ghci
ghci> floorMean 2 5
3
ghci> floorMean (-4) (-1)
-3
```

## Практика

1. `floorDiagonal width height` округляет длину диагонали вниз. Стороны от 0 до 1000. Назовите сумму квадратов в `where`, затем используйте `fromIntegral`, `sqrt` и `floor`. `floorDiagonal 3 4` → `5`, `floorDiagonal 2 2` → `2`.
2. `centered center radius` возвращает целые от `center - radius` до `center + radius` включительно. Центр от −1000 до 1000, радиус от 0 до 1000. Объявите обе границы в одном `let` и используйте их после `in`. `centered 2 2` → `[0,1,2,3,4]`, `centered (-4) 0` → `[-4]`.

Проверка из папки урока.

```bash
runghc -XHaskell2010 Tests.hs
```
