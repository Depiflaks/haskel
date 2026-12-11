module Modulemy (ex1, ex2, ex3, ex4) where

import Data.Char (isSpace, toLower)
import Data.List (groupBy, nub, sortBy)

ex1 :: Integral a => [a] -> [[a]]
ex1 = groupBy (\a b -> even a == even b)

ex2 :: Int -> [[Int]]
ex2 n
  | n < 1 = error "error"
  | otherwise = sortBy (\x y -> compare (last x) (last y))
      [ [a, b, c, a + b + c]
      | a <- [1 .. 600]
      , b <- [a .. 600]
      , isSquare (a * a + b * b)
      , c <- [b .. 600]
      , isSquare (a * a + c * c)
      , isSquare (b * b + c * c)
      , a + b + c >= n
      ]

isSquare :: Int -> Bool
isSquare n = root * root == n
  where
    root = floor (sqrt (fromIntegral n :: Double))

ex3 :: Integral a => [a] -> [a] -> [Int]
ex3 xs ys
  | length xs /= length ys || any (== 0) ys = error "error"
  | otherwise =
      [ i
      | (i, (x, y)) <- zip [0 ..] (zip xs ys)
      , x `mod` y == 0
      ]

ex4 :: FilePath -> FilePath -> IO ()
ex4 source target = do
  content <- readFile source
  let inputLines = map normalize (lines content)
      duplicates = nub [line | line <- inputLines, length (filter (== line) inputLines) > 1]
  writeFile target (unlines duplicates)

normalize :: String -> String
normalize = map toLower . reverse . dropWhile isSpace . reverse . dropWhile isSpace