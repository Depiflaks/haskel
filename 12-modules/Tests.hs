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
    [ check "Группы: одинаковая длина в разных группах" [["a","b"],["rr","xy"],["q"]] (clusterLengths ["a","b","rr","xy","q"])
    , check "Группы: пустые строки" [["",""],["a"],[""]] (clusterLengths ["","","a",""])
    , check "Группы: пустой список" [] (clusterLengths [])
    , check "Сортировка: повторы и равные ключи" ["b","c","zz","aa"] (uniqueByLength ["zz","b","aa","b","c","zz"])
    , check "Сортировка: длина от меньшей к большей" ["","a","cd","xyz"] (uniqueByLength ["xyz","cd","","a"])
    , check "Сортировка: одинаковые пустые строки" [""] (uniqueByLength ["",""])
    , check "Сортировка: пустой список" [] (uniqueByLength [])
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
