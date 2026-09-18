--  Ada 2022 topic: Ada.Numerics.Float_Random.
pragma Ada_2022;
package Float_Random_Demo is
   --  Draw N samples in [0.0, 1.0]; return True if all in range and
   --  at least two distinct values (sanity, not a statistical test).
   function Sample_Ok (N : Positive) return Boolean;
end Float_Random_Demo;
