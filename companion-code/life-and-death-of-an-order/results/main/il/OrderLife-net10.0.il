
//  .NET IL Disassembler.  Version 11.0.0



// Metadata version: v4.0.30319
.assembly extern System.Runtime
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 10:0:0:0
}
.assembly extern System.Collections
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 10:0:0:0
}
.assembly extern System.Runtime.InteropServices
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 10:0:0:0
}
.assembly extern System.Linq
{
  .publickeytoken = (B0 3F 5F 7F 11 D5 0A 3A )                         // .?_....:
  .ver 10:0:0:0
}
.assembly OrderLife
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilationRelaxationsAttribute::.ctor(int32) = ( 01 00 08 00 00 00 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.RuntimeCompatibilityAttribute::.ctor() = ( 01 00 01 00 54 02 16 57 72 61 70 4E 6F 6E 45 78   // ....T..WrapNonEx
                                                                                                                   63 65 70 74 69 6F 6E 54 68 72 6F 77 73 01 )       // ceptionThrows.

  // --- The following custom attribute is added automatically, do not uncomment -------
  //  .custom instance void [System.Runtime]System.Diagnostics.DebuggableAttribute::.ctor(valuetype [System.Runtime]System.Diagnostics.DebuggableAttribute/DebuggingModes) = ( 01 00 02 00 00 00 00 00 ) 

  .custom instance void [System.Runtime]System.Runtime.Versioning.TargetFrameworkAttribute::.ctor(string) = ( 01 00 19 2E 4E 45 54 43 6F 72 65 41 70 70 2C 56   // ....NETCoreApp,V
                                                                                                              65 72 73 69 6F 6E 3D 76 31 30 2E 30 01 00 54 0E   // ersion=v10.0..T.
                                                                                                              14 46 72 61 6D 65 77 6F 72 6B 44 69 73 70 6C 61   // .FrameworkDispla
                                                                                                              79 4E 61 6D 65 09 2E 4E 45 54 20 31 30 2E 30 )    // yName..NET 10.0
  .custom instance void [System.Runtime]System.Reflection.AssemblyCompanyAttribute::.ctor(string) = ( 01 00 09 4F 72 64 65 72 4C 69 66 65 00 00 )       // ...OrderLife..
  .custom instance void [System.Runtime]System.Reflection.AssemblyConfigurationAttribute::.ctor(string) = ( 01 00 07 52 65 6C 65 61 73 65 00 00 )             // ...Release..
  .custom instance void [System.Runtime]System.Reflection.AssemblyFileVersionAttribute::.ctor(string) = ( 01 00 07 31 2E 30 2E 30 2E 30 00 00 )             // ...1.0.0.0..
  .custom instance void [System.Runtime]System.Reflection.AssemblyInformationalVersionAttribute::.ctor(string) = ( 01 00 05 31 2E 30 2E 30 00 00 )                   // ...1.0.0..
  .custom instance void [System.Runtime]System.Reflection.AssemblyProductAttribute::.ctor(string) = ( 01 00 09 4F 72 64 65 72 4C 69 66 65 00 00 )       // ...OrderLife..
  .custom instance void [System.Runtime]System.Reflection.AssemblyTitleAttribute::.ctor(string) = ( 01 00 09 4F 72 64 65 72 4C 69 66 65 00 00 )       // ...OrderLife..
  .hash algorithm 0x00008004
  .ver 1:0:0:0
}
.module OrderLife.dll
// MVID: {f144cbd5-6512-435b-b780-48b0eae36b69}
.custom instance void [System.Runtime]System.Runtime.CompilerServices.RefSafetyRulesAttribute::.ctor(int32) = ( 01 00 0B 00 00 00 00 00 ) 
.imagebase 0x10000000
.file alignment 0x00000200
.stackreserve 0x00100000
.subsystem 0x0003       // WINDOWS_CUI
.corflags 0x00000001    //  ILONLY


// =============== CLASS MEMBERS DECLARATION ===================

.class public auto ansi sealed beforefieldinit OrderLife.OrderLine
       extends [System.Runtime]System.Object
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .field private initonly string '<Sku>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly int32 '<Quantity>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly valuetype [System.Runtime]System.Decimal '<UnitPrice>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(string sku,
                               int32 quantity,
                               valuetype [System.Runtime]System.Decimal unitPrice) cil managed
  {
    // Code size       28 (0x1c)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string OrderLife.OrderLine::'<Sku>k__BackingField'
    IL_0007:  ldarg.0
    IL_0008:  ldarg.2
    IL_0009:  stfld      int32 OrderLife.OrderLine::'<Quantity>k__BackingField'
    IL_000e:  ldarg.0
    IL_000f:  ldarg.3
    IL_0010:  stfld      valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::'<UnitPrice>k__BackingField'
    IL_0015:  ldarg.0
    IL_0016:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_001b:  ret
  } // end of method OrderLine::.ctor

  .method public hidebysig specialname instance string 
          get_Sku() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string OrderLife.OrderLine::'<Sku>k__BackingField'
    IL_0006:  ret
  } // end of method OrderLine::get_Sku

  .method public hidebysig specialname instance int32 
          get_Quantity() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      int32 OrderLife.OrderLine::'<Quantity>k__BackingField'
    IL_0006:  ret
  } // end of method OrderLine::get_Quantity

  .method public hidebysig specialname instance valuetype [System.Runtime]System.Decimal 
          get_UnitPrice() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::'<UnitPrice>k__BackingField'
    IL_0006:  ret
  } // end of method OrderLine::get_UnitPrice

  .property instance callconv(8) string Sku()
  {
    .get instance string OrderLife.OrderLine::get_Sku()
  } // end of property OrderLine::Sku
  .property instance callconv(8) int32 Quantity()
  {
    .get instance int32 OrderLife.OrderLine::get_Quantity()
  } // end of property OrderLine::Quantity
  .property instance callconv(8) valuetype [System.Runtime]System.Decimal
          UnitPrice()
  {
    .get instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
  } // end of property OrderLine::UnitPrice
} // end of class OrderLife.OrderLine

.class public auto ansi sealed beforefieldinit OrderLife.Order
       extends [System.Runtime]System.Object
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .field private initonly string '<Region>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> '<Lines>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(string region,
                               class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> lines) cil managed
  {
    // Code size       21 (0x15)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      string OrderLife.Order::'<Region>k__BackingField'
    IL_0007:  ldarg.0
    IL_0008:  ldarg.2
    IL_0009:  stfld      class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::'<Lines>k__BackingField'
    IL_000e:  ldarg.0
    IL_000f:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0014:  ret
  } // end of method Order::.ctor

  .method public hidebysig specialname instance string 
          get_Region() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      string OrderLife.Order::'<Region>k__BackingField'
    IL_0006:  ret
  } // end of method Order::get_Region

  .method public hidebysig specialname instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> 
          get_Lines() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::'<Lines>k__BackingField'
    IL_0006:  ret
  } // end of method Order::get_Lines

  .property instance callconv(8) string Region()
  {
    .get instance string OrderLife.Order::get_Region()
  } // end of property Order::Region
  .property instance callconv(8) class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>
          Lines()
  {
    .get instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
  } // end of property Order::Lines
} // end of class OrderLife.Order

.class public auto ansi sealed beforefieldinit OrderLife.PriceQuote
       extends [System.Runtime]System.Object
{
  .field private initonly valuetype [System.Runtime]System.Decimal '<Subtotal>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly valuetype [System.Runtime]System.Decimal '<Discount>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .field private initonly valuetype [System.Runtime]System.Decimal '<Tax>k__BackingField'
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
  .method public hidebysig specialname rtspecialname 
          instance void  .ctor(valuetype [System.Runtime]System.Decimal subtotal,
                               valuetype [System.Runtime]System.Decimal discount,
                               valuetype [System.Runtime]System.Decimal tax) cil managed
  {
    // Code size       28 (0x1c)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.1
    IL_0002:  stfld      valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::'<Subtotal>k__BackingField'
    IL_0007:  ldarg.0
    IL_0008:  ldarg.2
    IL_0009:  stfld      valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::'<Discount>k__BackingField'
    IL_000e:  ldarg.0
    IL_000f:  ldarg.3
    IL_0010:  stfld      valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::'<Tax>k__BackingField'
    IL_0015:  ldarg.0
    IL_0016:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_001b:  ret
  } // end of method PriceQuote::.ctor

  .method public hidebysig specialname instance valuetype [System.Runtime]System.Decimal 
          get_Subtotal() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::'<Subtotal>k__BackingField'
    IL_0006:  ret
  } // end of method PriceQuote::get_Subtotal

  .method public hidebysig specialname instance valuetype [System.Runtime]System.Decimal 
          get_Discount() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::'<Discount>k__BackingField'
    IL_0006:  ret
  } // end of method PriceQuote::get_Discount

  .method public hidebysig specialname instance valuetype [System.Runtime]System.Decimal 
          get_Tax() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::'<Tax>k__BackingField'
    IL_0006:  ret
  } // end of method PriceQuote::get_Tax

  .method public hidebysig specialname instance valuetype [System.Runtime]System.Decimal 
          get_Total() cil managed
  {
    // Code size       29 (0x1d)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::get_Subtotal()
    IL_0006:  ldarg.0
    IL_0007:  call       instance valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::get_Discount()
    IL_000c:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Subtraction(valuetype [System.Runtime]System.Decimal,
                                                                                                                 valuetype [System.Runtime]System.Decimal)
    IL_0011:  ldarg.0
    IL_0012:  call       instance valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::get_Tax()
    IL_0017:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                              valuetype [System.Runtime]System.Decimal)
    IL_001c:  ret
  } // end of method PriceQuote::get_Total

  .property instance callconv(8) valuetype [System.Runtime]System.Decimal
          Subtotal()
  {
    .get instance valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::get_Subtotal()
  } // end of property PriceQuote::Subtotal
  .property instance callconv(8) valuetype [System.Runtime]System.Decimal
          Discount()
  {
    .get instance valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::get_Discount()
  } // end of property PriceQuote::Discount
  .property instance callconv(8) valuetype [System.Runtime]System.Decimal
          Tax()
  {
    .get instance valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::get_Tax()
  } // end of property PriceQuote::Tax
  .property instance callconv(8) valuetype [System.Runtime]System.Decimal
          Total()
  {
    .get instance valuetype [System.Runtime]System.Decimal OrderLife.PriceQuote::get_Total()
  } // end of property PriceQuote::Total
} // end of class OrderLife.PriceQuote

.class public abstract auto ansi sealed beforefieldinit OrderLife.Pricing
       extends [System.Runtime]System.Object
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .method public hidebysig static class OrderLife.PriceQuote 
          Price(class OrderLife.Order order) cil managed
  {
    // Code size       171 (0xab)
    .maxstack  6
    .locals init (valuetype [System.Runtime]System.Decimal V_0,
             valuetype [System.Runtime]System.Decimal V_1,
             valuetype [System.Runtime]System.Decimal V_2,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_3,
             class OrderLife.OrderLine V_4)
    IL_0000:  ldloca.s   V_0
    IL_0002:  initobj    [System.Runtime]System.Decimal
    IL_0008:  ldarg.0
    IL_0009:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_000e:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0013:  stloc.3
    .try
    {
      IL_0014:  br.s       IL_003e

      IL_0016:  ldloca.s   V_3
      IL_0018:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_001d:  stloc.s    V_4
      IL_001f:  ldloc.0
      IL_0020:  ldloc.s    V_4
      IL_0022:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
      IL_0027:  ldloc.s    V_4
      IL_0029:  callvirt   instance int32 OrderLife.OrderLine::get_Quantity()
      IL_002e:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
      IL_0033:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0038:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_003d:  stloc.0
      IL_003e:  ldloca.s   V_3
      IL_0040:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_0045:  brtrue.s   IL_0016

      IL_0047:  leave.s    IL_0057

    }  // end .try
    finally
    {
      IL_0049:  ldloca.s   V_3
      IL_004b:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_0051:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_0056:  endfinally
    }  // end handler
    IL_0057:  ldloc.0
    IL_0058:  ldc.i4.s   100
    IL_005a:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32)
    IL_005f:  call       bool [System.Runtime]System.Decimal::op_GreaterThanOrEqual(valuetype [System.Runtime]System.Decimal,
                                                                                    valuetype [System.Runtime]System.Decimal)
    IL_0064:  brtrue.s   IL_006d

    IL_0066:  ldsfld     valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::Zero
    IL_006b:  br.s       IL_0083

    IL_006d:  ldloc.0
    IL_006e:  ldc.i4.5
    IL_006f:  ldc.i4.0
    IL_0070:  ldc.i4.0
    IL_0071:  ldc.i4.0
    IL_0072:  ldc.i4.2
    IL_0073:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32,
                                                                             int32,
                                                                             int32,
                                                                             bool,
                                                                             uint8)
    IL_0078:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                              valuetype [System.Runtime]System.Decimal)
    IL_007d:  ldc.i4.2
    IL_007e:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Math::Round(valuetype [System.Runtime]System.Decimal,
                                                                                                     int32)
    IL_0083:  stloc.1
    IL_0084:  ldloc.0
    IL_0085:  ldloc.1
    IL_0086:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Subtraction(valuetype [System.Runtime]System.Decimal,
                                                                                                                 valuetype [System.Runtime]System.Decimal)
    IL_008b:  ldarg.0
    IL_008c:  callvirt   instance string OrderLife.Order::get_Region()
    IL_0091:  call       valuetype [System.Runtime]System.Decimal OrderLife.Pricing::TaxRate(string)
    IL_0096:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                              valuetype [System.Runtime]System.Decimal)
    IL_009b:  ldc.i4.2
    IL_009c:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Math::Round(valuetype [System.Runtime]System.Decimal,
                                                                                                     int32)
    IL_00a1:  stloc.2
    IL_00a2:  ldloc.0
    IL_00a3:  ldloc.1
    IL_00a4:  ldloc.2
    IL_00a5:  newobj     instance void OrderLife.PriceQuote::.ctor(valuetype [System.Runtime]System.Decimal,
                                                                   valuetype [System.Runtime]System.Decimal,
                                                                   valuetype [System.Runtime]System.Decimal)
    IL_00aa:  ret
  } // end of method Pricing::Price

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          TaxRate(string region) cil managed
  {
    // Code size       75 (0x4b)
    .maxstack  5
    .locals init (valuetype [System.Runtime]System.Decimal V_0)
    IL_0000:  ldarg.0
    IL_0001:  ldstr      "NJ"
    IL_0006:  call       bool [System.Runtime]System.String::op_Equality(string,
                                                                         string)
    IL_000b:  brtrue.s   IL_001c

    IL_000d:  ldarg.0
    IL_000e:  ldstr      "CA"
    IL_0013:  call       bool [System.Runtime]System.String::op_Equality(string,
                                                                         string)
    IL_0018:  brtrue.s   IL_002d

    IL_001a:  br.s       IL_003e

    IL_001c:  ldc.i4     0x19e1
    IL_0021:  ldc.i4.0
    IL_0022:  ldc.i4.0
    IL_0023:  ldc.i4.0
    IL_0024:  ldc.i4.5
    IL_0025:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32,
                                                                             int32,
                                                                             int32,
                                                                             bool,
                                                                             uint8)
    IL_002a:  stloc.0
    IL_002b:  br.s       IL_0049

    IL_002d:  ldc.i4     0x2d5
    IL_0032:  ldc.i4.0
    IL_0033:  ldc.i4.0
    IL_0034:  ldc.i4.0
    IL_0035:  ldc.i4.4
    IL_0036:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32,
                                                                             int32,
                                                                             int32,
                                                                             bool,
                                                                             uint8)
    IL_003b:  stloc.0
    IL_003c:  br.s       IL_0049

    IL_003e:  ldc.i4.5
    IL_003f:  ldc.i4.0
    IL_0040:  ldc.i4.0
    IL_0041:  ldc.i4.0
    IL_0042:  ldc.i4.2
    IL_0043:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32,
                                                                             int32,
                                                                             int32,
                                                                             bool,
                                                                             uint8)
    IL_0048:  stloc.0
    IL_0049:  ldloc.0
    IL_004a:  ret
  } // end of method Pricing::TaxRate

} // end of class OrderLife.Pricing

.class public abstract auto ansi sealed beforefieldinit OrderLife.SampleOrders
       extends [System.Runtime]System.Object
{
  .method public hidebysig static class OrderLife.Order 
          Create([opt] int32 seed) cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    .param [1] = int32(0x00000000)
    // Code size       160 (0xa0)
    .maxstack  10
    .locals init (int32 V_0,
             valuetype [System.Runtime]System.Span`1<class OrderLife.OrderLine> V_1)
    IL_0000:  ldarg.0
    IL_0001:  ldc.i4.2
    IL_0002:  rem
    IL_0003:  brfalse.s  IL_000c

    IL_0005:  ldstr      "CA"
    IL_000a:  br.s       IL_0011

    IL_000c:  ldstr      "NJ"
    IL_0011:  ldc.i4.3
    IL_0012:  stloc.0
    IL_0013:  ldloc.0
    IL_0014:  newobj     instance void class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::.ctor(int32)
    IL_0019:  dup
    IL_001a:  ldloc.0
    IL_001b:  call       void [System.Runtime.InteropServices]System.Runtime.InteropServices.CollectionsMarshal::SetCount<class OrderLife.OrderLine>(class [System.Collections]System.Collections.Generic.List`1<!!0>,
                                                                                                                                                     int32)
    IL_0020:  dup
    IL_0021:  call       valuetype [System.Runtime]System.Span`1<!!0> [System.Runtime.InteropServices]System.Runtime.InteropServices.CollectionsMarshal::AsSpan<class OrderLife.OrderLine>(class [System.Collections]System.Collections.Generic.List`1<!!0>)
    IL_0026:  stloc.1
    IL_0027:  ldloca.s   V_1
    IL_0029:  ldc.i4.0
    IL_002a:  call       instance !0& valuetype [System.Runtime]System.Span`1<class OrderLife.OrderLine>::get_Item(int32)
    IL_002f:  ldstr      "WIDGET"
    IL_0034:  ldc.i4.3
    IL_0035:  ldc.i4     0x7cf
    IL_003a:  ldc.i4.0
    IL_003b:  ldc.i4.0
    IL_003c:  ldc.i4.0
    IL_003d:  ldc.i4.2
    IL_003e:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32,
                                                                             int32,
                                                                             int32,
                                                                             bool,
                                                                             uint8)
    IL_0043:  ldarg.0
    IL_0044:  ldc.i4.7
    IL_0045:  rem
    IL_0046:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
    IL_004b:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                              valuetype [System.Runtime]System.Decimal)
    IL_0050:  newobj     instance void OrderLife.OrderLine::.ctor(string,
                                                                  int32,
                                                                  valuetype [System.Runtime]System.Decimal)
    IL_0055:  stind.ref
    IL_0056:  ldloca.s   V_1
    IL_0058:  ldc.i4.1
    IL_0059:  call       instance !0& valuetype [System.Runtime]System.Span`1<class OrderLife.OrderLine>::get_Item(int32)
    IL_005e:  ldstr      "GADGET"
    IL_0063:  ldc.i4.1
    IL_0064:  ldc.i4     0x154a
    IL_0069:  ldc.i4.0
    IL_006a:  ldc.i4.0
    IL_006b:  ldc.i4.0
    IL_006c:  ldc.i4.2
    IL_006d:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32,
                                                                             int32,
                                                                             int32,
                                                                             bool,
                                                                             uint8)
    IL_0072:  newobj     instance void OrderLife.OrderLine::.ctor(string,
                                                                  int32,
                                                                  valuetype [System.Runtime]System.Decimal)
    IL_0077:  stind.ref
    IL_0078:  ldloca.s   V_1
    IL_007a:  ldc.i4.2
    IL_007b:  call       instance !0& valuetype [System.Runtime]System.Span`1<class OrderLife.OrderLine>::get_Item(int32)
    IL_0080:  ldstr      "CABLE"
    IL_0085:  ldc.i4.2
    IL_0086:  ldc.i4     0x2d5
    IL_008b:  ldc.i4.0
    IL_008c:  ldc.i4.0
    IL_008d:  ldc.i4.0
    IL_008e:  ldc.i4.2
    IL_008f:  newobj     instance void [System.Runtime]System.Decimal::.ctor(int32,
                                                                             int32,
                                                                             int32,
                                                                             bool,
                                                                             uint8)
    IL_0094:  newobj     instance void OrderLife.OrderLine::.ctor(string,
                                                                  int32,
                                                                  valuetype [System.Runtime]System.Decimal)
    IL_0099:  stind.ref
    IL_009a:  newobj     instance void OrderLife.Order::.ctor(string,
                                                              class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>)
    IL_009f:  ret
  } // end of method SampleOrders::Create

} // end of class OrderLife.SampleOrders

.class interface public abstract auto ansi beforefieldinit OrderLife.ILineAccumulator
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .method public hidebysig newslot abstract virtual 
          instance void  Add(class OrderLife.OrderLine line) cil managed
  {
  } // end of method ILineAccumulator::Add

  .method public hidebysig newslot specialname abstract virtual 
          instance valuetype [System.Runtime]System.Decimal 
          get_Subtotal() cil managed
  {
  } // end of method ILineAccumulator::get_Subtotal

  .property instance callconv(8) valuetype [System.Runtime]System.Decimal
          Subtotal()
  {
    .get instance valuetype [System.Runtime]System.Decimal OrderLife.ILineAccumulator::get_Subtotal()
  } // end of property ILineAccumulator::Subtotal
} // end of class OrderLife.ILineAccumulator

.class public auto ansi sealed beforefieldinit OrderLife.LineAccumulator
       extends [System.Runtime]System.Object
       implements OrderLife.ILineAccumulator
{
  .field private valuetype [System.Runtime]System.Decimal _subtotal
  .field private int32 _count
  .method public hidebysig newslot virtual final 
          instance void  Add(class OrderLife.OrderLine line) cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
    // Code size       54 (0x36)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldarg.0
    IL_0002:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.LineAccumulator::_subtotal
    IL_0007:  ldarg.1
    IL_0008:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
    IL_000d:  ldarg.1
    IL_000e:  callvirt   instance int32 OrderLife.OrderLine::get_Quantity()
    IL_0013:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
    IL_0018:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                              valuetype [System.Runtime]System.Decimal)
    IL_001d:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                              valuetype [System.Runtime]System.Decimal)
    IL_0022:  stfld      valuetype [System.Runtime]System.Decimal OrderLife.LineAccumulator::_subtotal
    IL_0027:  ldarg.0
    IL_0028:  ldarg.0
    IL_0029:  ldfld      int32 OrderLife.LineAccumulator::_count
    IL_002e:  ldc.i4.1
    IL_002f:  add
    IL_0030:  stfld      int32 OrderLife.LineAccumulator::_count
    IL_0035:  ret
  } // end of method LineAccumulator::Add

  .method public hidebysig newslot specialname virtual final 
          instance valuetype [System.Runtime]System.Decimal 
          get_Subtotal() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.LineAccumulator::_subtotal
    IL_0006:  ret
  } // end of method LineAccumulator::get_Subtotal

  .method public hidebysig specialname instance int32 
          get_Count() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  ldfld      int32 OrderLife.LineAccumulator::_count
    IL_0006:  ret
  } // end of method LineAccumulator::get_Count

  .method public hidebysig specialname rtspecialname 
          instance void  .ctor() cil managed
  {
    // Code size       7 (0x7)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
    IL_0006:  ret
  } // end of method LineAccumulator::.ctor

  .property instance callconv(8) valuetype [System.Runtime]System.Decimal
          Subtotal()
  {
    .get instance valuetype [System.Runtime]System.Decimal OrderLife.LineAccumulator::get_Subtotal()
  } // end of property LineAccumulator::Subtotal
  .property instance callconv(8) int32 Count()
  {
    .get instance int32 OrderLife.LineAccumulator::get_Count()
  } // end of property LineAccumulator::Count
} // end of class OrderLife.LineAccumulator

.class public abstract auto ansi sealed beforefieldinit OrderLife.Variants
       extends [System.Runtime]System.Object
{
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 01 00 00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
  .class auto ansi serializable sealed nested private beforefieldinit '<>c'
         extends [System.Runtime]System.Object
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public static initonly class OrderLife.Variants/'<>c' '<>9'
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
    .field public static class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal> '<>9__9_0'
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 02 00 00 00 00 01 00 00 ) 
    .method private hidebysig specialname rtspecialname static 
            void  .cctor() cil managed
    {
      // Code size       11 (0xb)
      .maxstack  8
      IL_0000:  newobj     instance void OrderLife.Variants/'<>c'::.ctor()
      IL_0005:  stsfld     class OrderLife.Variants/'<>c' OrderLife.Variants/'<>c'::'<>9'
      IL_000a:  ret
    } // end of method '<>c'::.cctor

    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c'::.ctor

    .method assembly hidebysig instance valuetype [System.Runtime]System.Decimal 
            '<LambdaNoCapture>b__9_0'(class OrderLife.OrderLine l) cil managed
    {
      // Code size       23 (0x17)
      .maxstack  8
      IL_0000:  ldarg.1
      IL_0001:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance int32 OrderLife.OrderLine::get_Quantity()
      IL_000c:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
      IL_0011:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0016:  ret
    } // end of method '<>c'::'<LambdaNoCapture>b__9_0'

  } // end of class '<>c'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass10_0'
         extends [System.Runtime]System.Object
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public valuetype [System.Runtime]System.Decimal factor
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass10_0'::.ctor

    .method assembly hidebysig instance valuetype [System.Runtime]System.Decimal 
            '<LambdaCapture>b__0'(class OrderLife.OrderLine l) cil managed
    {
      // Code size       34 (0x22)
      .maxstack  8
      IL_0000:  ldarg.1
      IL_0001:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance int32 OrderLife.OrderLine::get_Quantity()
      IL_000c:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
      IL_0011:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0016:  ldarg.0
      IL_0017:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.Variants/'<>c__DisplayClass10_0'::factor
      IL_001c:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0021:  ret
    } // end of method '<>c__DisplayClass10_0'::'<LambdaCapture>b__0'

  } // end of class '<>c__DisplayClass10_0'

  .class auto ansi sealed nested private beforefieldinit '<>c__DisplayClass11_0'
         extends [System.Runtime]System.Object
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.CompilerGeneratedAttribute::.ctor() = ( 01 00 00 00 ) 
    .field public valuetype [System.Runtime]System.Decimal factor
    .method public hidebysig specialname rtspecialname 
            instance void  .ctor() cil managed
    {
      // Code size       7 (0x7)
      .maxstack  8
      IL_0000:  ldarg.0
      IL_0001:  call       instance void [System.Runtime]System.Object::.ctor()
      IL_0006:  ret
    } // end of method '<>c__DisplayClass11_0'::.ctor

    .method assembly hidebysig instance valuetype [System.Runtime]System.Decimal 
            '<LambdaCaptureLinq>b__0'(class OrderLife.OrderLine l) cil managed
    {
      .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 00 00 00 ) 
      // Code size       34 (0x22)
      .maxstack  8
      IL_0000:  ldarg.1
      IL_0001:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
      IL_0006:  ldarg.1
      IL_0007:  callvirt   instance int32 OrderLife.OrderLine::get_Quantity()
      IL_000c:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
      IL_0011:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0016:  ldarg.0
      IL_0017:  ldfld      valuetype [System.Runtime]System.Decimal OrderLife.Variants/'<>c__DisplayClass11_0'::factor
      IL_001c:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0021:  ret
    } // end of method '<>c__DisplayClass11_0'::'<LambdaCaptureLinq>b__0'

  } // end of class '<>c__DisplayClass11_0'

  .field private static class OrderLife.LineAccumulator s_last
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
  .field public static initonly valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>[] All
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.TupleElementNamesAttribute::.ctor(string[]) = ( 01 00 02 00 00 00 04 4E 61 6D 65 03 52 75 6E 00   // .......Name.Run.
                                                                                                                        00 ) 
  .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8[]) = ( 01 00 05 00 00 00 01 00 01 01 01 00 00 ) 
  .method public hidebysig specialname static 
          class OrderLife.LineAccumulator 
          get_Last() cil managed
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableContextAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    // Code size       6 (0x6)
    .maxstack  8
    IL_0000:  ldsfld     class OrderLife.LineAccumulator OrderLife.Variants::s_last
    IL_0005:  ret
  } // end of method Variants::get_Last

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          NoHelper(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       86 (0x56)
    .maxstack  3
    .locals init (valuetype [System.Runtime]System.Decimal V_0,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_1,
             class OrderLife.OrderLine V_2)
    IL_0000:  ldloca.s   V_0
    IL_0002:  initobj    [System.Runtime]System.Decimal
    IL_0008:  ldarg.0
    IL_0009:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_000e:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0013:  stloc.1
    .try
    {
      IL_0014:  br.s       IL_003b

      IL_0016:  ldloca.s   V_1
      IL_0018:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_001d:  stloc.2
      IL_001e:  ldloc.0
      IL_001f:  ldloc.2
      IL_0020:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
      IL_0025:  ldloc.2
      IL_0026:  callvirt   instance int32 OrderLife.OrderLine::get_Quantity()
      IL_002b:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
      IL_0030:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0035:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_003a:  stloc.0
      IL_003b:  ldloca.s   V_1
      IL_003d:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_0042:  brtrue.s   IL_0016

      IL_0044:  leave.s    IL_0054

    }  // end .try
    finally
    {
      IL_0046:  ldloca.s   V_1
      IL_0048:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_004e:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_0053:  endfinally
    }  // end handler
    IL_0054:  ldloc.0
    IL_0055:  ret
  } // end of method Variants::NoHelper

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          Local(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       67 (0x43)
    .maxstack  2
    .locals init (class OrderLife.LineAccumulator V_0,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_1,
             class OrderLife.OrderLine V_2)
    IL_0000:  newobj     instance void OrderLife.LineAccumulator::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldarg.0
    IL_0007:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_000c:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0011:  stloc.1
    .try
    {
      IL_0012:  br.s       IL_0023

      IL_0014:  ldloca.s   V_1
      IL_0016:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_001b:  stloc.2
      IL_001c:  ldloc.0
      IL_001d:  ldloc.2
      IL_001e:  callvirt   instance void OrderLife.LineAccumulator::Add(class OrderLife.OrderLine)
      IL_0023:  ldloca.s   V_1
      IL_0025:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_002a:  brtrue.s   IL_0014

      IL_002c:  leave.s    IL_003c

    }  // end .try
    finally
    {
      IL_002e:  ldloca.s   V_1
      IL_0030:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_0036:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_003b:  endfinally
    }  // end handler
    IL_003c:  ldloc.0
    IL_003d:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.LineAccumulator::get_Subtotal()
    IL_0042:  ret
  } // end of method Variants::Local

  .method public hidebysig static class OrderLife.LineAccumulator 
          Build(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       62 (0x3e)
    .maxstack  2
    .locals init (class OrderLife.LineAccumulator V_0,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_1,
             class OrderLife.OrderLine V_2)
    IL_0000:  newobj     instance void OrderLife.LineAccumulator::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldarg.0
    IL_0007:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_000c:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0011:  stloc.1
    .try
    {
      IL_0012:  br.s       IL_0023

      IL_0014:  ldloca.s   V_1
      IL_0016:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_001b:  stloc.2
      IL_001c:  ldloc.0
      IL_001d:  ldloc.2
      IL_001e:  callvirt   instance void OrderLife.LineAccumulator::Add(class OrderLife.OrderLine)
      IL_0023:  ldloca.s   V_1
      IL_0025:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_002a:  brtrue.s   IL_0014

      IL_002c:  leave.s    IL_003c

    }  // end .try
    finally
    {
      IL_002e:  ldloca.s   V_1
      IL_0030:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_0036:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_003b:  endfinally
    }  // end handler
    IL_003c:  ldloc.0
    IL_003d:  ret
  } // end of method Variants::Build

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          Returned(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       12 (0xc)
    .maxstack  8
    IL_0000:  ldarg.0
    IL_0001:  call       class OrderLife.LineAccumulator OrderLife.Variants::Build(class OrderLife.Order)
    IL_0006:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.LineAccumulator::get_Subtotal()
    IL_000b:  ret
  } // end of method Variants::Returned

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          StoredInField(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       73 (0x49)
    .maxstack  2
    .locals init (class OrderLife.LineAccumulator V_0,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_1,
             class OrderLife.OrderLine V_2)
    IL_0000:  newobj     instance void OrderLife.LineAccumulator::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldarg.0
    IL_0007:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_000c:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0011:  stloc.1
    .try
    {
      IL_0012:  br.s       IL_0023

      IL_0014:  ldloca.s   V_1
      IL_0016:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_001b:  stloc.2
      IL_001c:  ldloc.0
      IL_001d:  ldloc.2
      IL_001e:  callvirt   instance void OrderLife.LineAccumulator::Add(class OrderLife.OrderLine)
      IL_0023:  ldloca.s   V_1
      IL_0025:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_002a:  brtrue.s   IL_0014

      IL_002c:  leave.s    IL_003c

    }  // end .try
    finally
    {
      IL_002e:  ldloca.s   V_1
      IL_0030:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_0036:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_003b:  endfinally
    }  // end handler
    IL_003c:  ldloc.0
    IL_003d:  stsfld     class OrderLife.LineAccumulator OrderLife.Variants::s_last
    IL_0042:  ldloc.0
    IL_0043:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.LineAccumulator::get_Subtotal()
    IL_0048:  ret
  } // end of method Variants::StoredInField

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          ThroughInterface(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       67 (0x43)
    .maxstack  2
    .locals init (class OrderLife.ILineAccumulator V_0,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_1,
             class OrderLife.OrderLine V_2)
    IL_0000:  newobj     instance void OrderLife.LineAccumulator::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldarg.0
    IL_0007:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_000c:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0011:  stloc.1
    .try
    {
      IL_0012:  br.s       IL_0023

      IL_0014:  ldloca.s   V_1
      IL_0016:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_001b:  stloc.2
      IL_001c:  ldloc.0
      IL_001d:  ldloc.2
      IL_001e:  callvirt   instance void OrderLife.ILineAccumulator::Add(class OrderLife.OrderLine)
      IL_0023:  ldloca.s   V_1
      IL_0025:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_002a:  brtrue.s   IL_0014

      IL_002c:  leave.s    IL_003c

    }  // end .try
    finally
    {
      IL_002e:  ldloca.s   V_1
      IL_0030:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_0036:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_003b:  endfinally
    }  // end handler
    IL_003c:  ldloc.0
    IL_003d:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.ILineAccumulator::get_Subtotal()
    IL_0042:  ret
  } // end of method Variants::ThroughInterface

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          LambdaNoCapture(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       103 (0x67)
    .maxstack  3
    .locals init (class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal> V_0,
             valuetype [System.Runtime]System.Decimal V_1,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_2,
             class OrderLife.OrderLine V_3)
    IL_0000:  ldsfld     class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal> OrderLife.Variants/'<>c'::'<>9__9_0'
    IL_0005:  dup
    IL_0006:  brtrue.s   IL_001f

    IL_0008:  pop
    IL_0009:  ldsfld     class OrderLife.Variants/'<>c' OrderLife.Variants/'<>c'::'<>9'
    IL_000e:  ldftn      instance valuetype [System.Runtime]System.Decimal OrderLife.Variants/'<>c'::'<LambdaNoCapture>b__9_0'(class OrderLife.OrderLine)
    IL_0014:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                      native int)
    IL_0019:  dup
    IL_001a:  stsfld     class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal> OrderLife.Variants/'<>c'::'<>9__9_0'
    IL_001f:  stloc.0
    IL_0020:  ldloca.s   V_1
    IL_0022:  initobj    [System.Runtime]System.Decimal
    IL_0028:  ldarg.0
    IL_0029:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_002e:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0033:  stloc.2
    .try
    {
      IL_0034:  br.s       IL_004c

      IL_0036:  ldloca.s   V_2
      IL_0038:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_003d:  stloc.3
      IL_003e:  ldloc.1
      IL_003f:  ldloc.0
      IL_0040:  ldloc.3
      IL_0041:  callvirt   instance !1 class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal>::Invoke(!0)
      IL_0046:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_004b:  stloc.1
      IL_004c:  ldloca.s   V_2
      IL_004e:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_0053:  brtrue.s   IL_0036

      IL_0055:  leave.s    IL_0065

    }  // end .try
    finally
    {
      IL_0057:  ldloca.s   V_2
      IL_0059:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_005f:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_0064:  endfinally
    }  // end handler
    IL_0065:  ldloc.1
    IL_0066:  ret
  } // end of method Variants::LambdaNoCapture

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          LambdaCapture(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       124 (0x7c)
    .maxstack  4
    .locals init (class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal> V_0,
             valuetype [System.Runtime]System.Decimal V_1,
             valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine> V_2,
             class OrderLife.OrderLine V_3)
    IL_0000:  newobj     instance void OrderLife.Variants/'<>c__DisplayClass10_0'::.ctor()
    IL_0005:  dup
    IL_0006:  ldarg.0
    IL_0007:  callvirt   instance string OrderLife.Order::get_Region()
    IL_000c:  ldstr      "NJ"
    IL_0011:  call       bool [System.Runtime]System.String::op_Equality(string,
                                                                         string)
    IL_0016:  brtrue.s   IL_001f

    IL_0018:  ldsfld     valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::One
    IL_001d:  br.s       IL_0024

    IL_001f:  ldsfld     valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::One
    IL_0024:  stfld      valuetype [System.Runtime]System.Decimal OrderLife.Variants/'<>c__DisplayClass10_0'::factor
    IL_0029:  ldftn      instance valuetype [System.Runtime]System.Decimal OrderLife.Variants/'<>c__DisplayClass10_0'::'<LambdaCapture>b__0'(class OrderLife.OrderLine)
    IL_002f:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                      native int)
    IL_0034:  stloc.0
    IL_0035:  ldloca.s   V_1
    IL_0037:  initobj    [System.Runtime]System.Decimal
    IL_003d:  ldarg.0
    IL_003e:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_0043:  callvirt   instance valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<!0> class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0048:  stloc.2
    .try
    {
      IL_0049:  br.s       IL_0061

      IL_004b:  ldloca.s   V_2
      IL_004d:  call       instance !0 valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::get_Current()
      IL_0052:  stloc.3
      IL_0053:  ldloc.1
      IL_0054:  ldloc.0
      IL_0055:  ldloc.3
      IL_0056:  callvirt   instance !1 class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal>::Invoke(!0)
      IL_005b:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0060:  stloc.1
      IL_0061:  ldloca.s   V_2
      IL_0063:  call       instance bool valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>::MoveNext()
      IL_0068:  brtrue.s   IL_004b

      IL_006a:  leave.s    IL_007a

    }  // end .try
    finally
    {
      IL_006c:  ldloca.s   V_2
      IL_006e:  constrained. valuetype [System.Collections]System.Collections.Generic.List`1/Enumerator<class OrderLife.OrderLine>
      IL_0074:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_0079:  endfinally
    }  // end handler
    IL_007a:  ldloc.1
    IL_007b:  ret
  } // end of method Variants::LambdaCapture

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          LambdaCaptureLinq(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       66 (0x42)
    .maxstack  3
    .locals init (class OrderLife.Variants/'<>c__DisplayClass11_0' V_0)
    IL_0000:  newobj     instance void OrderLife.Variants/'<>c__DisplayClass11_0'::.ctor()
    IL_0005:  stloc.0
    IL_0006:  ldloc.0
    IL_0007:  ldarg.0
    IL_0008:  callvirt   instance string OrderLife.Order::get_Region()
    IL_000d:  ldstr      "NJ"
    IL_0012:  call       bool [System.Runtime]System.String::op_Equality(string,
                                                                         string)
    IL_0017:  brtrue.s   IL_0020

    IL_0019:  ldsfld     valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::One
    IL_001e:  br.s       IL_0025

    IL_0020:  ldsfld     valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::One
    IL_0025:  stfld      valuetype [System.Runtime]System.Decimal OrderLife.Variants/'<>c__DisplayClass11_0'::factor
    IL_002a:  ldarg.0
    IL_002b:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_0030:  ldloc.0
    IL_0031:  ldftn      instance valuetype [System.Runtime]System.Decimal OrderLife.Variants/'<>c__DisplayClass11_0'::'<LambdaCaptureLinq>b__0'(class OrderLife.OrderLine)
    IL_0037:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.OrderLine,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                      native int)
    IL_003c:  call       valuetype [System.Runtime]System.Decimal [System.Linq]System.Linq.Enumerable::Sum<class OrderLife.OrderLine>(class [System.Runtime]System.Collections.Generic.IEnumerable`1<!!0>,
                                                                                                                                      class [System.Runtime]System.Func`2<!!0,valuetype [System.Runtime]System.Decimal>)
    IL_0041:  ret
  } // end of method Variants::LambdaCaptureLinq

  .method public hidebysig static valuetype [System.Runtime]System.Decimal 
          ForeachInterface(class OrderLife.Order order) cil managed noinlining
  {
    // Code size       80 (0x50)
    .maxstack  3
    .locals init (valuetype [System.Runtime]System.Decimal V_0,
             class [System.Runtime]System.Collections.Generic.IEnumerator`1<class OrderLife.OrderLine> V_1,
             class OrderLife.OrderLine V_2)
    IL_0000:  ldarg.0
    IL_0001:  callvirt   instance class [System.Collections]System.Collections.Generic.List`1<class OrderLife.OrderLine> OrderLife.Order::get_Lines()
    IL_0006:  ldloca.s   V_0
    IL_0008:  initobj    [System.Runtime]System.Decimal
    IL_000e:  callvirt   instance class [System.Runtime]System.Collections.Generic.IEnumerator`1<!0> class [System.Runtime]System.Collections.Generic.IEnumerable`1<class OrderLife.OrderLine>::GetEnumerator()
    IL_0013:  stloc.1
    .try
    {
      IL_0014:  br.s       IL_003a

      IL_0016:  ldloc.1
      IL_0017:  callvirt   instance !0 class [System.Runtime]System.Collections.Generic.IEnumerator`1<class OrderLife.OrderLine>::get_Current()
      IL_001c:  stloc.2
      IL_001d:  ldloc.0
      IL_001e:  ldloc.2
      IL_001f:  callvirt   instance valuetype [System.Runtime]System.Decimal OrderLife.OrderLine::get_UnitPrice()
      IL_0024:  ldloc.2
      IL_0025:  callvirt   instance int32 OrderLife.OrderLine::get_Quantity()
      IL_002a:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Implicit(int32)
      IL_002f:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Multiply(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0034:  call       valuetype [System.Runtime]System.Decimal [System.Runtime]System.Decimal::op_Addition(valuetype [System.Runtime]System.Decimal,
                                                                                                                valuetype [System.Runtime]System.Decimal)
      IL_0039:  stloc.0
      IL_003a:  ldloc.1
      IL_003b:  callvirt   instance bool [System.Runtime]System.Collections.IEnumerator::MoveNext()
      IL_0040:  brtrue.s   IL_0016

      IL_0042:  leave.s    IL_004e

    }  // end .try
    finally
    {
      IL_0044:  ldloc.1
      IL_0045:  brfalse.s  IL_004d

      IL_0047:  ldloc.1
      IL_0048:  callvirt   instance void [System.Runtime]System.IDisposable::Dispose()
      IL_004d:  endfinally
    }  // end handler
    IL_004e:  ldloc.0
    IL_004f:  ret
  } // end of method Variants::ForeachInterface

  .method private hidebysig specialname rtspecialname static 
          void  .cctor() cil managed
  {
    // Code size       274 (0x112)
    .maxstack  6
    IL_0000:  ldc.i4.s   9
    IL_0002:  newarr     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_0007:  dup
    IL_0008:  ldc.i4.0
    IL_0009:  ldstr      "NoHelper"
    IL_000e:  ldnull
    IL_000f:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::NoHelper(class OrderLife.Order)
    IL_0015:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_001a:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_001f:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_0024:  dup
    IL_0025:  ldc.i4.1
    IL_0026:  ldstr      "Local"
    IL_002b:  ldnull
    IL_002c:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::Local(class OrderLife.Order)
    IL_0032:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_0037:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_003c:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_0041:  dup
    IL_0042:  ldc.i4.2
    IL_0043:  ldstr      "Returned"
    IL_0048:  ldnull
    IL_0049:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::Returned(class OrderLife.Order)
    IL_004f:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_0054:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_0059:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_005e:  dup
    IL_005f:  ldc.i4.3
    IL_0060:  ldstr      "StoredInField"
    IL_0065:  ldnull
    IL_0066:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::StoredInField(class OrderLife.Order)
    IL_006c:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_0071:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_0076:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_007b:  dup
    IL_007c:  ldc.i4.4
    IL_007d:  ldstr      "ThroughInterface"
    IL_0082:  ldnull
    IL_0083:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::ThroughInterface(class OrderLife.Order)
    IL_0089:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_008e:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_0093:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_0098:  dup
    IL_0099:  ldc.i4.5
    IL_009a:  ldstr      "LambdaNoCapture"
    IL_009f:  ldnull
    IL_00a0:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::LambdaNoCapture(class OrderLife.Order)
    IL_00a6:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_00ab:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_00b0:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_00b5:  dup
    IL_00b6:  ldc.i4.6
    IL_00b7:  ldstr      "LambdaCapture"
    IL_00bc:  ldnull
    IL_00bd:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::LambdaCapture(class OrderLife.Order)
    IL_00c3:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_00c8:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_00cd:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_00d2:  dup
    IL_00d3:  ldc.i4.7
    IL_00d4:  ldstr      "LambdaCaptureLinq"
    IL_00d9:  ldnull
    IL_00da:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::LambdaCaptureLinq(class OrderLife.Order)
    IL_00e0:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_00e5:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_00ea:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_00ef:  dup
    IL_00f0:  ldc.i4.8
    IL_00f1:  ldstr      "ForeachInterface"
    IL_00f6:  ldnull
    IL_00f7:  ldftn      valuetype [System.Runtime]System.Decimal OrderLife.Variants::ForeachInterface(class OrderLife.Order)
    IL_00fd:  newobj     instance void class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>::.ctor(object,
                                                                                                                                                  native int)
    IL_0102:  newobj     instance void valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>::.ctor(!0,
                                                                                                                                                                                                        !1)
    IL_0107:  stelem     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>
    IL_010c:  stsfld     valuetype [System.Runtime]System.ValueTuple`2<string,class [System.Runtime]System.Func`2<class OrderLife.Order,valuetype [System.Runtime]System.Decimal>>[] OrderLife.Variants::All
    IL_0111:  ret
  } // end of method Variants::.cctor

  .property callconv(8) class OrderLife.LineAccumulator
          Last()
  {
    .custom instance void [System.Runtime]System.Runtime.CompilerServices.NullableAttribute::.ctor(uint8) = ( 01 00 02 00 00 ) 
    .get class OrderLife.LineAccumulator OrderLife.Variants::get_Last()
  } // end of property Variants::Last
} // end of class OrderLife.Variants


// =============================================================

// *********** DISASSEMBLY COMPLETE ***********************
