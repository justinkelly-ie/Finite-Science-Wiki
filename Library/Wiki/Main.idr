module Wiki.Main

import System
import Wiki.ScienceSterlingSpec
import Wiki.ScienceAuditSpec

%default total

main : IO ()
main = do
  putStrLn "========================================================"
  putStrLn "  FINITE-SCIENCE STERLING & AUDIT OVERVIEW WIKI SUITE   "
  putStrLn "========================================================"
  putStrLn "  [ScienceSterlingSpec] All Finite-Science Sterling records & probe QTT 0 theorems verified."
  if checkScienceAuditSuite
    then do
      putStrLn "  [ScienceAuditSpec]    Chromo/SR geometry, seed conservation & tag-free round-trip verified."
      putStrLn "✨ ALL FINITE-SCIENCE SPECIFICATIONS & STERLING AUDITS PASSED ✨"
    else do
      putStrLn "❌ FINITE-SCIENCE WIKI SUITE FAILED"
      exitFailure
