module Main where

import Data.Char
import Day1A
import Day1B
import System.Environment

data Part = A | B deriving (Read, Show)

main :: IO ()
main = do
  _day : _part : _ <- getArgs
  let day :: Int = read _day
  let part :: Part = read $ map toUpper _part
  case (day, part) of
    (1, A) -> Day1A.main
    (1, B) -> Day1B.main