module Day2B where

import Day2Shared

main :: IO ()
main = do
  content <- readFile "inputs/day2.txt"
  let ranges =
        concatMap
          ( (\(a, b) -> [a .. b])
              . ( \(a, (_ : b)) ->
                    (read a :: Int, read b :: Int)
                )
              . break (== '-')
          )
          . wordsWhen (== ',')
          $ content
  let invalids = filter invalid ranges
  let answer = sum invalids
  putStr $ show answer
  putStr "\n"
  return ()

invalid :: Int -> Bool
invalid n = len > 1 && any
    (\i ->
        len `mod` i == 0
        && repeated n i ((len + i - 1) `div` i))
    [1..(len +1) `div` 2]
    where len = length . show $ n
