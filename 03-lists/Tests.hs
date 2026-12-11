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
    [ check "Диапазон: нечётная граница" [0,2,4] (stepsOfTwo 5)
    , check "Диапазон: чётная граница" [0,2,4,6] (stepsOfTwo 6)
    , check "Диапазон: нулевая граница" [0] (stepsOfTwo 0)
    , check "Диапазон: отрицательная граница" [] (stepsOfTwo (-1))
    , check "Сводка: несколько элементов" [3,4] (seriesSummary [9,1,4])
    , check "Сводка: один элемент" [1,-2] (seriesSummary [-2])
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
