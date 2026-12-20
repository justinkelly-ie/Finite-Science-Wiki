module Wiki.Main

import System
import Wiki.ScienceSterlingSpec
import Wiki.ScienceAuditSpec

%default total

main : IO ()
main = do
  putStrLn "========================================================"
  putStrLn "  FINITE-SCIENCE TOP-OF-STACK FACADE & INTERFACE WIKI   "
  putStrLn "========================================================"
  putStrLn "  [ScienceSterlingSpec] Top-of-stack facade QTT 0 Sterling composition verified."
  if checkScienceFacadeSuite
    then do
      putStrLn "  [ScienceAuditSpec]    Cross-layer facade integration smoke check verified."
      putStrLn "✨ ALL FINITE-SCIENCE INTERFACE FACADE CHECKS PASSED ✨"
    else do
      putStrLn "❌ FINITE-SCIENCE WIKI SUITE FAILED"
      exitFailure
