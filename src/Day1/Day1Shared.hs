module Day1Shared where

data Rotation = L Int | R Int

rotToInt :: Rotation -> Int
rotToInt (R int) = int `mod` 100
rotToInt (L int) = (-int) `mod` 100

instance Num Rotation where
  a + b = R $ (rotToInt a + rotToInt b) `mod` 100

instance Eq Rotation where
  a == b = rotToInt a == rotToInt b

instance Read Rotation where
  readsPrec _ ('L' : int) = [(L $ read int, "")]
  readsPrec _ ('R' : int) = [(R $ read int, "")]