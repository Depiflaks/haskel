module Solution where

shiftReadings :: Int -> [Int] -> [Int]
shiftReadings d = map (\n -> n * 2 + d)

keepInBand :: Int -> Int -> [Int] -> [Int]
keepInBand l h = filter (\n -> n >= l && n <= h)
