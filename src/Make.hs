-- generates Main.hs, aoc2025.cabal and the Day{n} directory

module Main where

import Data.List
import System.Directory
import System.Environment

main :: IO ()
main = do
  _day:_ <- getArgs
  let day :: Int = read _day
  writeFile "aoc25.cabal" . makeCabalConfig $ day
  mapM_ createDayDir [1..day]

createDayDir :: Int -> IO ()
createDayDir day = do
    let dir = dayDir day
    dirExists <- doesPathExist dir 
    if not dirExists then do
        createDirectory dir
        initFilePart dir day "A"
        initFilePart dir day "B"
        writeFile (dir ++ "/Day" ++ show day ++ "Day" ++ show day ++ "Shared.hs") "module Day" ++ show day ++ "Shared where"
    else return ()

initFilePart :: String -> Int -> String -> IO ()
initFilePart dir day part = do
    writeFile
      (dir ++ "/Day" ++ show day ++ "Day" ++ show day ++ part ++ ".hs")
      "module Day" ++ show day ++ part ++ " where\n\
      \\n\
      \import Day" ++ show day ++ "Shared\n\
      \\n\
      \main :: IO ()\n\
      \main = undefined\n"

makeCabalConfig :: Int -> String
makeCabalConfig day = "\
\cabal-version: 3.4 \n\
\\n\
\name: aoc25 \n\
\version: 0.1.0.0 \n\
\\n\
\license: BSD-3-Clause \n\
\license-file: LICENSE \n\
\\n\
\author: pufferfish101007 \n\
\maintainer: 50246616+pufferfish101007@users.noreply.github.com \n\
\\n\
\build-type: Simple \n\
\\n\
\common warnings \n\
\    ghc-options: -Wall \n\
\\n\
\executable aoc25 \n\
\    import:           warnings \n\
\    main-is:          Main.hs \n\
\    build-depends:    base ^>=4.18.3.0 \n\
\    other-modules:    " ++ intercalate ", " (foldr (++) [] . map dayModules $ [1..day]) ++ "\n\
\    hs-source-dirs:   src, " ++ intercalate ", " (map dayDir [1..day]) ++ " \n\
\    default-language: GHC2021 \n\
\\n\
\executable make-aoc25 \n\
\    import:           warnings \n\
\    main-is:          Make.hs \n\
\    build-depends:    base ^>=4.18.3.0, directory ^>=1.3.9.0 \n\
\    hs-source-dirs:   src \n\
\    default-language: GHC2021"

dayDir :: Int -> String
dayDir day = "src/Day" ++ show day

dayModules :: Int -> [String]
dayModules day = ["Day" ++ d ++ "A", "Day" ++ d ++ "B", "Day" ++ d ++ "Shared"]
  where d = show day