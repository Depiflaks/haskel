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
    [ check "Сдвиг: положительные, ноль и отрицательные" [5,-1,3] (shiftReadings 3 [1,-2,0])
    , check "Сдвиг: отрицательная поправка" [-4] (shiftReadings (-4) [0])
    , check "Сдвиг: пустой список" [] (shiftReadings 5 [])
    , check "Отбор: границы, порядок и повторы" [4,2,2] (keepInBand 2 4 [4,1,2,5,2])
    , check "Отбор: равные границы" [3,3] (keepInBand 3 3 [3,2,3])
    , check "Отбор: обратные границы" [] (keepInBand 4 2 [3])
    , check "Отбор: пустой список" [] (keepInBand 2 4 [])
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
