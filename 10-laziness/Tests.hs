module Main (main) where

import Control.Exception (SomeException, evaluate, try)
import Solution
import System.Exit (exitFailure)
import System.IO (hSetEncoding, stdout, utf8)
import System.Timeout (timeout)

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
  result <- try (timeout 2000000 observe) :: IO (Either SomeException (Maybe (Maybe String)))
  case result of
    Left exception -> failed ("исключение: " ++ show exception)
    Right Nothing -> failed "превышено время проверки"
    Right (Just Nothing) -> do
      putStrLn ("OK — " ++ name)
      return True
    Right (Just (Just actual)) -> failed actual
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
    [ check "Кратные: положительный шаг" [4,8,12] (firstMultiples 3 4)
    , check "Кратные: отрицательный шаг" [-3,-6] (firstMultiples 2 (-3))
    , check "Кратные: нулевой шаг" [0,0] (firstMultiples 2 0)
    , check "Кратные: нулевой счётчик" [] (firstMultiples 0 12)
    , check "Кратные: отрицательный счётчик" [] (firstMultiples (-2) 12)
    , check "Кратные: при нулевом счётчике шаг не нужен" [] (firstMultiples 0 (error "unused step"))
    , check "Отрицательные: совпадение в середине" True (hasNegative [0,5,-2,8])
    , check "Отрицательные: бесконечный хвост" True (hasNegative [-1 ..])
    , check "Отрицательные: хвост после совпадения не нужен" True (hasNegative [0,-1,error "unused element"])
    , check "Отрицательные: совпадений нет" False (hasNegative [0,2])
    , check "Отрицательные: пустой список" False (hasNegative [])
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
