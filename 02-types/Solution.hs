module Solution where

netChange :: Num a => a -> a -> a
netChange a b = b - a

hasRemainder :: Integral a => a -> a -> a -> Bool
hasRemainder a b c = (a `mod` b) == c
