-- Grounded in thrust (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def thrustUnitCostWei : Nat := 1
def thrustMaxCap : Nat := 10000
def thrustDecimals : Nat := 9
inductive ThrustErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
