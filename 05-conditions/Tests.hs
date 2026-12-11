module Main (main) where

import Control.Exception (ErrorCall, SomeException, evaluate, try)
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

checkError :: String -> String -> Int -> IO Bool
checkError name expected value = report name (show expected) $ do
  result <- try (evaluate value) :: IO (Either ErrorCall Int)
  case result of
    Left exception ->
      let message = takeWhile (/= '\n') (show exception)
      in return (if message == expected then Nothing else Just (show message))
    Right actual -> return (Just ("значение " ++ show actual))

main :: IO ()
main = do
  hSetEncoding stdout utf8
  results <- sequence
    [ checkError "Доставка: отрицательный размер" "negative size" (shippingFee (-1))
    , check "Доставка: нулевой размер" 0 (shippingFee 0)
    , check "Доставка: начало первого тарифа" 5 (shippingFee 1)
    , check "Доставка: конец первого тарифа" 5 (shippingFee 10)
    , check "Доставка: начало второго тарифа" 12 (shippingFee 11)
    , check "Сигнал: red" 0 (signalValue "red")
    , check "Сигнал: amber" 1 (signalValue "amber")
    , check "Сигнал: green" 2 (signalValue "green")
    , checkError "Сигнал: пустая строка" "unknown signal" (signalValue "")
    , checkError "Сигнал: другой регистр" "unknown signal" (signalValue "Green")
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
