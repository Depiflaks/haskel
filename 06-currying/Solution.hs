module Solution where

remainingFromHundred :: Int -> Int
remainingFromHundred a = 100 - a 

aboveThreshold :: Ord a => a -> a -> Bool
aboveThreshold a = (a <)
