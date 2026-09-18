pragma Ada_2022;
with Ada.Numerics.Float_Random;
package body Float_Random_Demo is
   function Sample_Ok (N : Positive) return Boolean is
      G : Ada.Numerics.Float_Random.Generator;
      First : Float;
      Seen_Other : Boolean := False;
      X : Float;
   begin
      Ada.Numerics.Float_Random.Reset (G, Initiator => 42);
      First := Ada.Numerics.Float_Random.Random (G);
      if First < 0.0 or else First > 1.0 then
         return False;
      end if;
      for I in 2 .. N loop
         X := Ada.Numerics.Float_Random.Random (G);
         if X < 0.0 or else X > 1.0 then
            return False;
         end if;
         if X /= First then
            Seen_Other := True;
         end if;
      end loop;
      return Seen_Other;
   end Sample_Ok;
end Float_Random_Demo;
