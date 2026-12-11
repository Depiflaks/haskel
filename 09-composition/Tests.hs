module Main (main) where

import Control.Exception (SomeException, evaluate, try)
import Solution
import System.Exit (exitFailure)
import System.IO (hSetEncoding, stdout, utf8)

check :: (Eq a, Show a) => String -> a -> a -> IO Bool
check name expected actual = checkAction name expected (return actual)

checkAction :: (Eq a, Show a) => String -> a -> IO a -> IO Bool
checkAction name expected action = report name (show expected) $ do
  actual <- action
  if actual == expected
    then return Nothing
    else do
      let rendered = show actual
      _ <- evaluate (length rendered)
      return (Just rendered)

report :: String -> String -> IO (Maybe String) -> IO Bool
report name expected observe = do
  result <- try observe :: IO (Either SomeException (Maybe String))
  case result of
    Left exception -> failed ("исключение: " ++ show exception)
    Right Nothing -> do
      putStrLn ("OK — " ++ name)
      return True
    Right (Just actual) -> failed actual
  where
    failed actual = do
      putStrLn ("ПРОВАЛ — " ++ name)
      putStrLn ("  Ожидалось: " ++ expected)
      putStrLn ("  Получено: " ++ actual)
      return False

main :: IO ()
main = do
  hSetEncoding stdout utf8
  results <- sequence
    [ check "Разворот: нули в начале, в середине и в конце" [0,8,0,3] (reverseWithoutLeadingZeros [0,3,0,8,0])
    , check "Разворот: нет начальных нулей" [3,1] (reverseWithoutLeadingZeros [1,3])
    , check "Разворот: только нули" [] (reverseWithoutLeadingZeros [0,0])
    , check "Разворот: пустой список" [] (reverseWithoutLeadingZeros [])
    , check "Низкие значения: порог и обратный порядок" [1,4] (lowReadingsBackwards 5 [4,5,1,7])
    , check "Низкие значения: порог ноль" [-2,-1,-2] (lowReadingsBackwards 0 [-2,0,-1,-2,1])
    , check "Низкие значения: ни одного совпадения" [] (lowReadingsBackwards 0 [0,1])
    , check "Низкие значения: пустой список" [] (lowReadingsBackwards 0 [])
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
