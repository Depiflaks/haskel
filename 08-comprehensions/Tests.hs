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
    [ check "Пары: порядок и верхняя граница" [(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)] (upperPairs 4)
    , check "Пары: минимальный непустой результат" [(1,2)] (upperPairs 2)
    , check "Пары: для единицы пар нет" [] (upperPairs 1)
    , check "Пары: отрицательная граница" [] (upperPairs (-3))
    , check "Индексы: рост, падение и равенство" [0,3] (risingPositions [4,6,7,0] [5,3,7,1])
    , check "Индексы: предыдущий список длиннее" [] (risingPositions [4,1] [3])
    , check "Индексы: текущий список длиннее" [0] (risingPositions [-2] [-1,8])
    , check "Индексы: пустые списки" [] (risingPositions [] [])
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
