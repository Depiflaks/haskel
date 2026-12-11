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
    [ check "Изменение: Int, результат меньше нуля" (-5) (netChange (9 :: Int) 4)
    , check "Изменение: Double" 1.25 (netChange (1.25 :: Double) 2.5)
    , check "Изменение: равные значения Integer" 0 (netChange (9000000000 :: Integer) 9000000000)
    , check "Остаток: отрицательное число" True (hasRemainder (-7 :: Integer) 5 3)
    , check "Остаток: деление нацело" True (hasRemainder (15 :: Int) 5 0)
    , check "Остаток: несовпадение" False (hasRemainder (12 :: Int) 4 1)
    , check "Остаток: ноль и делитель 1" True (hasRemainder (0 :: Int) 1 0)
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
