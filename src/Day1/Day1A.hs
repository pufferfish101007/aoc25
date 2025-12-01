module Day1A where

import Day1Shared

main :: IO ()
main = do
  content <- readFile "inputs/day1.txt"
  putStr . show . solve (R 50) 0 . map read . lines $ content
  putStr "\n"

solve :: Rotation -> Int -> [Rotation] -> Int
solve _ n [] = n
solve pos n (rotation : rots) = solve newPos (n + fromEnum (newPos == R 0)) rots
  where
    newPos = pos + rotation