module Solution where

shippingFee :: Int -> Int
shippingFee size
    | size < 0 = error "negative size"
    | size == 0 = 0
    | size <= 10 = 5
    | otherwise = 12

signalValue :: String -> Int
signalValue s = case s of
    "red" -> 0
    "amber" -> 1
    "green" -> 2
    _ -> error "unknown signal"
