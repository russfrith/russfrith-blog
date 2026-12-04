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
