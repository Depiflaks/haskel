module Solution where

len :: [Int] -> Int
len a = length a
stepsOfTwo :: Int -> [Int]
stepsOfTwo a = [0, 2 .. a `div` 2 * 2]

seriesSummary :: [Int] -> [Int]
seriesSummary a = [len a, last a]
