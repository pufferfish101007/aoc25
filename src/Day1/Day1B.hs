module Day1B where

import Day1Shared

main :: IO ()
main = do
  content <- readFile "inputs/day1.txt"
  putStr . show . solve (R 50) 0 . map read . lines $ content
  putStr "\n"

solve :: Rotation -> Int -> [Rotation] -> Int
solve _ n [] = n
solve pos n (rotation : rots) = solve newPos (n + countZeros rotation) rots
  where
    newPos = pos + rotation
    countZeros (L r) = let
        r' = rotToInt pos
        p = r - (if r' == 0 then 100 else r')
        in if p < 0 then 0 else 1 + p `div` 100
    countZeros (R r) = let p = r - (100 - rotToInt pos) in if p < 0 then 0 else 1 + p `div` 100