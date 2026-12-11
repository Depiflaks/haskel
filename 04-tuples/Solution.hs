module Solution where

reorderEntry :: (Int, (String, Bool)) -> (Bool, (Int, String))
reorderEntry (a, (b, c)) = (c, (a, b))

tagReadings :: [String] -> [Int] -> [(Int, (String, Int))]
tagReadings a b = zip [1 .. length a] (zip a b)
