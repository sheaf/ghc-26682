{-# LANGUAGE Haskell2010 #-}

{-# LANGUAGE MonoLocalBinds #-}
{-# LANGUAGE RankNTypes #-}
{-# LANGUAGE ScopedTypeVariables #-}
{-# LANGUAGE TypeApplications #-}

module IfDifferentiable2 where

import Type.Reflection
import Data.Type.Equality

ifDifferentiable2 :: forall r a. Typeable r
                 => (Num r => a) -> a -> a
{-# INLINE ifDifferentiable2 #-}
ifDifferentiable2 ra _
  | Just Refl <- testEquality (typeRep @r) (typeRep @Double) = ra
ifDifferentiable2 ra _
  | Just Refl <- testEquality (typeRep @r) (typeRep @Float) = ra
ifDifferentiable2 _ a = a
