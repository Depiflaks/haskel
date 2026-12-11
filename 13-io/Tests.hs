module Main (main) where

import Control.Exception (bracket, SomeException, evaluate, try)
import Solution
import System.Directory (removeFile)
import System.Exit (exitFailure)
import System.IO (hSetEncoding, stdout, utf8, hClose, openTempFile)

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

withTempPath :: (FilePath -> IO a) -> IO a
withTempPath = bracket create removeFile
  where
    create = do
      (path, handle) <- openTempFile "." "haskell-course-test.txt"
      hClose handle
      return path

checkLengths :: String -> String -> String -> IO Bool
checkLengths name sourceText expected =
  withTempPath $ \source ->
    withTempPath $ \target ->
      checkAction name expected $ do
        writeFile source sourceText
        writeFile target "stale output"
        writeLineLengths source target
        readFile target

checkCount :: String -> String -> Int -> IO Bool
checkCount name sourceText expected =
  withTempPath $ \source ->
    checkAction name expected $ do
      writeFile source sourceText
      countNonEmptyLines source

main :: IO ()
main = do
  hSetEncoding stdout utf8
  results <- sequence
    [ checkLengths "Длины: пустая строка внутри" "cat\n\nab\n" "3\n0\n2\n"
    , checkLengths "Длины: последняя строка без перевода" "a\n  " "1\n2\n"
    , checkLengths "Длины: один перевод строки" "\n" "0\n"
    , checkLengths "Длины: пустой файл" "" ""
    , checkCount "Число строк: один пробел считается" "one\n\n \n" 2
    , checkCount "Число строк: только пустые строки" "\n\n" 0
    , checkCount "Число строк: нет последнего перевода" "x" 1
    , checkCount "Число строк: пустой файл" "" 0
    ]
  let passed = length (filter (== True) results)
      total = length results
  putStrLn ("Пройдено тестов: " ++ show passed ++ " из " ++ show total)
  if passed == total then return () else exitFailure
