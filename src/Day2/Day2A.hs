module Day2A where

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
invalid n = (even . length . show $ n) && repeated n ((length . show $ n) `div` 2) 2
