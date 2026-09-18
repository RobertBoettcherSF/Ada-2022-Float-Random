pragma Ada_2022;
with Ada.Assertions; use Ada.Assertions;
with Ada.Text_IO; use Ada.Text_IO;
with Float_Random_Demo;
procedure Tests is
begin
   Assert (Float_Random_Demo.Sample_Ok (20));
   Put_Line ("PASS Float_Random Reset / Random in [0,1]");
   Put_Line ("All Float_Random topic tests passed.");
end Tests;
