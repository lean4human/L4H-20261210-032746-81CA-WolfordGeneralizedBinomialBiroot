-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.ArithSums.WolfordBinomialBiroot

theorem wishpool_solution : wishpool_target_prop := by
  intro x c n hx hc hn
  exact D5.S3.ArithSums.WolfordBinomialBiroot.result x c n hx hc hn
