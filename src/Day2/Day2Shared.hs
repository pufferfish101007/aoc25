module Day2Shared where

repeated :: Int -> Int -> Int -> Bool
repeated n len parts =
  (\xs -> all (== head xs) xs)
    . map
      ( \i ->
          (n `div` (10 ^ ((i - 1) * len))) `mod` (10 ^ len)
      )
    $ [1 .. parts]

wordsWhen :: (Char -> Bool) -> String -> [String]
wordsWhen p s = case dropWhile p s of
  "" -> []
  s' -> w : wordsWhen p s''
    where
      (w, s'') = break p s'