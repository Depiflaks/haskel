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
    [ check "Поля: обычная запись" (True,(9,"tea")) (reorderEntry (9,("tea",True)))
    , check "Поля: ноль и пустое название" (False,(0,"")) (reorderEntry (0,("",False)))
    , check "Номера: равные длины" [(1,("a",8)),(2,("b",-2))] (tagReadings ["a","b"] [8,-2])
    , check "Номера: лишнее название" [(1,("x",4))] (tagReadings ["x","y"] [4])
    , check "Номера: лишнее измерение" [(1,("",4))] (tagReadings [""] [4,6])
    , check "Номера: нет названий" [] (tagReadings [] [4])
    , check "Номера: нет измерений" [] (tagReadings ["x"] [])
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
