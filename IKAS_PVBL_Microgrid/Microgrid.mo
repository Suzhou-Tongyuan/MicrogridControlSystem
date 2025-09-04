model Microgrid
  import pi = Modelica.Constants.pi;
  annotation(Diagram(coordinateSystem(extent={{-100,-100},{100,100}}, 
grid={0.1,0.1}),graphics = {Rectangle(origin={-25,210}, 
fillColor={255,255,255}, 
pattern=LinePattern.Dash, 
lineThickness=0.5, 
extent={{-445,170},{445,-170}}), Text(origin={295,295}, 
lineColor={0,0,0}, 
extent={{-55,25},{55,-25}}, 
textString="MPPT控制", 
textStyle={TextStyle.None}, 
textColor={0,0,0}, 
horizontalAlignment=LinePattern.None), Rectangle(origin={-25,-295}, 
fillColor={255,255,255}, 
pattern=LinePattern.Dash, 
lineThickness=0.5, 
extent={{-445,301},{445,-301}}), Text(origin={304.7935,-254.826}, 
lineColor={0,0,0}, 
extent={{-89.2065,44.8265},{89.2065,-44.8265}}, 
textString="光储并网系统", 
textStyle={TextStyle.None}, 
textColor={0,0,0}, 
horizontalAlignment=LinePattern.None), Rectangle(origin={-122,-362}, 
fillColor={255,255,255}, 
pattern=LinePattern.Dash, 
lineThickness=0.5, 
extent={{-290,160},{290,-160}}), Text(origin={-354.529,-283.259}, 
lineColor={0,0,0}, 
extent={{-59.471,25},{59.471,-25}}, 
textString="储能系统", 
textStyle={TextStyle.None}, 
textColor={0,0,0}, 
horizontalAlignment=LinePattern.None)}), experiment(Algorithm=InlineImplicitEuler,InlineIntegrator=true,InlineStepSize=false,IntegratorStep=5e-05,Interval=5e-05,StartTime=0,StopTime=3,Tolerance=1e-08), __MWORKS(ContinueSimConfig(SaveContinueFile="false",SaveBeforeStop="false",NumberBeforeStop=1,FixedContinueInterval="false",ContinueIntervalLength=3,ContinueTimeVector),ResultViewerManager(resultViewers={
ResultViewer(name="Example", executeTrigger=executeTrigger.SimulationFinished, commands={
CreatePlot(id=2, y=["voltageSensor1.V"], legendLayout=13, legend=["光伏板输出电压 [V]"], xDisplayUnit="s", yDisplayUnit=["V"], yAxis=[1], leftTitleType=2, leftTitle="[V]", bottomTitleType=2, rightTitleType=2, fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(0, 250)), 
CreatePlot(id=2, y=["currentSensor1.I"], legendLayout=7, legend=["光伏板输出电流 [A]"], xDisplayUnit="s", yDisplayUnit=["A"], yAxis=[1], leftTitleType=2, leftTitle="[A]", bottomTitleType=2, rightTitleType=2, fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(8.5, 11), subPlot=(1, 2)), 
CreatePlot(id=2, y=["voltageSensor.v"], legendLayout=7, legend=["母线电压[V]"], xDisplayUnit="s", yDisplayUnit=["V"], yAxis=[1], leftTitleType=2, leftTitle="[V]", bottomTitleType=2, rightTitleType=2, fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(-50, 300), subPlot=(1, 3)), 
CreatePlot(id=2, y=["plugToPins.plug_p.pin[1].v", "plugToPins.plug_p.pin[2].v", "plugToPins.plug_p.pin[3].v"], legendLayout=7, legend=["A相电压[V]", "B相电压[V][V]", "C相电压[V]"], xDisplayUnit="s", yDisplayUnit=["V", "V", "V"], yAxis=[1, 1, 1], leftTitleType=2, leftTitle="[V]", bottomTitleType=2, rightTitleType=2, fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(-150, 150), subPlot=(2, 2)), 
CreatePlot(id=2, y=["plugToPins.plug_p.pin[1].i", "plugToPins.plug_p.pin[2].i", "plugToPins.plug_p.pin[3].i"], legendLayout=7, legend=["A相电流[A]", "B相电流[A]", "C相电流[A]"], xDisplayUnit="s", yDisplayUnit=["A", "A", "A"], yAxis=[1, 1, 1], leftTitleType=2, leftTitle="[A]", bottomTitleType=2, rightTitleType=2, fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(-15, 15), subPlot=(2, 3)), 
CreatePlot(id=2, y=["Ibus.I"], legendLayout=7, legend=["母线电流 [A]"], xDisplayUnit="s", yDisplayUnit=["A"], yAxis=[1], leftTitleType=2, leftTitle="[A]", bottomTitleType=2, rightTitleType=2, fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(-2, 10), subPlot=(2, 1)), 
CreatePlot(id=3, y=["powerSensor1ph.power"], legendLayout=7, legend=["光伏输出功率 [W]"], xDisplayUnit="s", yDisplayUnit=["W"], yAxis=[1], leftTitle="[W]", fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(-500, 2500)), 
CreatePlot(id=3, y=["basicBattery.OnlineSoC", "basicBattery.SOC.SOCini"], legendLayout=13, xDisplayUnit="s", yAxis=[1, 1], fixTimeRangeValue=0, zoomX=(0, 3), zoomY=(0.799998, 0.800001), subPlot=(1, 2))})
})),Icon(coordinateSystem(extent={{-100,-100},{100,100}}, 
grid={2,2})));
  //参数
  parameter Modelica.Units.SI.Time Ts = 5e-5 "采样时间";
  //实例化
  TYElectrical.Semiconductors.IdealIGBT idealIGBT2(Ron = 0.1, Vf = 0.8, Diode_Vf = 0.6, Diode_Ron = 0.3, ModelDynamics = "无动态特性") 
    annotation(Placement(transformation(origin = {-22.798, -104.957}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYElectricPower.DGLibrary.PVarray pVarray4(Npar = 2, Nser = 6, Ncell = 72, Pmax = 184.7016, Voc = 44.14, Vmp = 36.72, Isc = 5.43, Imp = 5.03, IL_ref = 5.4379, I0_ref = 1.8755e-10, N = 0.99182, Rsh = 257.1494, Rs = 0.37471) 
    annotation(Placement(transformation(origin = {-255.513, -94.947}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.RealExpression solar5(y = 1000) 
    annotation(Placement(transformation(origin = {-285.019, -84.938}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.RealExpression T5(y = 25) 
    annotation(Placement(transformation(origin = {-284.119, -107.066}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Ground ground5 
    annotation(Placement(transformation(origin={-196.829,-169.23217}, 
extent={{-10,-10},{10,10}})));
  TYElectrical.Semiconductors.Diode diode2(Vf = 0.8, Ron = 0.001) 
    annotation(Placement(transformation(origin={-9.48,-55.42}, 
extent={{-10,-10},{10,10}})));
  TYUtility.SignalRouting.From from3(redeclare connector OutputConnectorType = Modelica.Blocks.Interfaces.RealOutput, y = g_b1.u) 
    annotation(Placement(transformation(origin = {22.4495, -107.336}, 
    extent = {{-9.92952, -7.34785}, {9.92952, 7.34785}}, 
    rotation = 180)), HideResult = true);
  TYElectrical.Sensors.VoltageSensor voltageSensor1 
    annotation(Placement(transformation(origin = {-196.829, -96.7083}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYUtility.SignalRouting.Goto Vpv(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin={-178.76621,-131.13434}, 
extent={{-7.18434,-5.60379},{7.18434,5.31641}}, 
rotation=270)), HideResult = true);
  TYElectrical.Sensors.CurrentSensor currentSensor1 
    annotation(Placement(transformation(origin = {-172.508, -54.7876}, 
    extent = {{-10, -10}, {10, 10}})));
  TYUtility.SignalRouting.Goto Ipv(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin={-134.57,-23.05}, 
extent={{-10,-7.8},{10,7.4}})), HideResult = true);
  TYUtility.SignalRouting.Goto V_bus(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin = {58.338, -25.6927}, 
    extent = {{-10, -7.8}, {10, 7.4}}, 
    rotation = 90)), HideResult = true);
  Modelica.Electrical.Analog.Basic.Inductor inductor(L = 1e-2) 
    annotation(Placement(transformation(origin={-60.66,-55.27}, 
extent={{-10,-10},{10,10}})));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor1(C = 1e-2) 
    annotation(Placement(transformation(origin = {-109.261, -127.684}, 
    extent = {{-9.70779, -9.70779}, {9.70779, 9.70779}}, 
    rotation = 270)));
  Modelica.Electrical.Analog.Basic.Resistor resistor3(R = 0.01) 
    annotation(Placement(transformation(origin = {43.4065, -90.6173}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor3(C = 1e-2) 
    annotation(Placement(transformation(origin = {43.2725, -124.729}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYElectricPower.Secondary.VoltageSensor voltageSensor 
    annotation(Placement(transformation(origin = {72.904, -91.9743}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYUtility.SignalRouting.Goto g_b1(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin={350.82,243.56}, 
extent={{-10,-7.8},{10,7.4}}, 
rotation=90)), HideResult = true);
  Modelica.Blocks.Math.Product product1 
    annotation(Placement(transformation(origin={-371.1,165.5}, 
extent={{-10,-10},{10,10}})));
  TYUtility.SignalRouting.Goto P_pv(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin = {-338.924, 165.095}, 
    extent = {{-10, -7.8}, {10, 7.4}})), HideResult = true);
  TYUtility.SignalRouting.From from(redeclare connector OutputConnectorType = Modelica.Blocks.Interfaces.RealOutput, y = Vpv.u) 
    annotation(Placement(transformation(origin = {-428.354, 186.852}, 
    extent = {{-10, -7.4}, {10, 7.4}})), HideResult = true);
  TYUtility.SignalRouting.From from1(redeclare connector OutputConnectorType = Modelica.Blocks.Interfaces.RealOutput, y = Ipv.u) 
    annotation(Placement(transformation(origin = {-428.354, 143.76}, 
    extent = {{-10, -7.4}, {10, 7.4}})), HideResult = true);
  Modelica.Blocks.Discrete.ZeroOrderHold zeroOrderHold(samplePeriod = Ts / 10) 
    annotation(Placement(transformation(origin={-299.3,194}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Discrete.ZeroOrderHold zeroOrderHold1(samplePeriod = Ts / 10) 
    annotation(Placement(transformation(origin={-295,114.3}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Division division 
    annotation(Placement(transformation(origin = {-197.347, 238.592}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Feedback feedback 
    annotation(Placement(transformation(origin={-172.2,192.9}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Division division1 
    annotation(Placement(transformation(origin = {-123.667, 222}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Add add 
    annotation(Placement(transformation(origin={-80.7,276.9}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Abs abs1 
    annotation(Placement(transformation(origin={33.7,192.273}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Sign sign1 
    annotation(Placement(transformation(origin={-16.5,166.2}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const(k = 1) 
    annotation(Placement(transformation(origin={-16.5,135.7}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Feedback feedback1 
    annotation(Placement(transformation(origin = {-167.537, 114.927}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Abs abs2 
    annotation(Placement(transformation(origin={36.4,114.927}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Product product2 
    annotation(Placement(transformation(origin={35.2,160.6}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Sign sign2 
    annotation(Placement(transformation(origin={37.47,336.81}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const1(k = 1) 
    annotation(Placement(transformation(origin={36.9,306.5}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Product product3 
    annotation(Placement(transformation(origin={80.92,312.43}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Abs abs3 
    annotation(Placement(transformation(origin={37.19,276.16}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const2(k = 0) 
    annotation(Placement(transformation(origin={80.26,243.18}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Logical.Switch switch1 
    annotation(Placement(transformation(origin={125.29,272.59}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Logical.Switch switch2 
    annotation(Placement(transformation(origin={127.14,114.4}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const3(k = 0) 
    annotation(Placement(transformation(origin={78.98,82.18}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Logical.Switch switch3 
    annotation(Placement(transformation(origin = {167.852, 192.273}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Math.Product product4 
    annotation(Placement(transformation(origin={230.17,186.38}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const4(k = 0.0001) 
    annotation(Placement(transformation(origin={189.32,162.88}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.Feedback feedback2 
    annotation(Placement(transformation(origin={262.92,194.95}, 
extent={{-10,-10},{10,10}}, 
rotation=360)));
  Modelica.Electrical.PowerConverters.DCDC.Control.SignalPWM pwm(useConstantDutyCycle = false) 
    annotation(Placement(transformation(origin={356.45,195.55}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Nonlinear.Limiter limiter(uMin = 0) 
    annotation(Placement(transformation(origin={324.81,195.19}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Discrete.UnitDelay unitDelay(samplePeriod = Ts) 
    annotation(Placement(transformation(origin={-195.867,169.325}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.BooleanToReal Fire 
    annotation(Placement(transformation(origin={350.45,220.64}, 
extent={{-3.15512,-3.15512},{3.15512,3.15512}}, 
rotation=90)));
  Modelica.Blocks.Math.RealToBoolean realToBoolean 
    annotation(Placement(transformation(origin={79.22,114.46}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.RealToBoolean realToBoolean1 
    annotation(Placement(transformation(origin={79.93,192.35}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.RealToBoolean realToBoolean2 
    annotation(Placement(transformation(origin={80.43,276.49}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Discrete.UnitDelay unitDelay1(samplePeriod = Ts) 
    annotation(Placement(transformation(origin = {-197.73, 95.1299}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Discrete.UnitDelay unitDelay2(samplePeriod = Ts) 
    annotation(Placement(transformation(origin={291.59,195.1}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const5(k = 1) 
    annotation(Placement(transformation(origin = {-387.07, 216.304}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.BooleanStep booleanStep(startTime = 1) 
    annotation(Placement(transformation(origin = {-432.754, 267.279}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Logical.Switch switch4 
    annotation(Placement(transformation(origin = {-354.954, 235.925}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.Constant const6(k = 1) 
    annotation(Placement(transformation(origin={-433.246,80.6}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.BooleanStep booleanStep1(startTime = 1) 
    annotation(Placement(transformation(origin={-433.75,114.1699}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Logical.Switch switch5 
    annotation(Placement(transformation(origin={-355.4,113.5}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.BooleanStep booleanStep2(startTime = 2) 
    annotation(Placement(transformation(origin={-230.2,337.4}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const7(k = 10000) 
    annotation(Placement(transformation(origin={-197.747,347.9}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Logical.Switch switch6 
    annotation(Placement(transformation(origin={-118.4,305.5}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.BooleanStep booleanStep3(startTime = 1) 
    annotation(Placement(transformation(origin={-196.5,306.1}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Sources.Constant const8(k = 1000) 
    annotation(Placement(transformation(origin={-196.8,278.9}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Logical.Switch switch7 
    annotation(Placement(transformation(origin={-79.2,342.2}, 
extent={{-10,-10},{10,10}})));
  TYElectricPower.Secondary.PowerSensor1ph powerSensor1ph 
    annotation(Placement(transformation(origin = {-133.402, -55.3291}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Ground ground3 
    annotation(Placement(transformation(origin = {-134.324, -112.677}, 
    extent = {{-10, -10}, {10, 10}})));
  TYElectrical.Semiconductors.IdealIGBT idealIGBT1(Ron = 0.1) 
    annotation(Placement(transformation(origin = {-147.217, -324.387}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYUtility.SignalRouting.Goto s1(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin={70,-380.2}, 
extent={{-10,-7.8},{10,7.4}})), HideResult = true);
  TYUtility.SignalRouting.From from2(redeclare connector OutputConnectorType = Modelica.Blocks.Interfaces.RealOutput, y = s1.u) 
    annotation(Placement(transformation(origin = {-111.962, -324.516}, 
    extent = {{-10, -7.4}, {10, 7.4}}, 
    rotation = 180)), HideResult = true);
  TYElectrical.Semiconductors.IdealIGBT idealIGBT3 
    annotation(Placement(transformation(origin = {-80.9109, -295.369}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 180)));
  TYUtility.SignalRouting.Goto s2(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin={70,-400.715}, 
extent={{-10,-7.8},{10,7.4}})), HideResult = true);
  TYUtility.SignalRouting.From from4(redeclare connector OutputConnectorType = Modelica.Blocks.Interfaces.RealOutput, y = s2.u) 
    annotation(Placement(transformation(origin = {-81.5709, -328.441}, 
    extent = {{-10, -7.4}, {10, 7.4}}, 
    rotation = 90)), HideResult = true);
  Modelica.Blocks.Sources.RealExpression V_ref(y = 380) 
    annotation(Placement(transformation(origin={-210.412,-466.787}, 
extent={{-10,-10},{10,10}})));
  TYUtility.SignalRouting.Goto IB(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin={-176,-272.966}, 
extent={{-10,-7.8},{10,7.4}})), HideResult = true);
  Modelica.Blocks.Math.Feedback feedback3 
    annotation(Placement(transformation(origin={-172.179,-466.787}, 
extent={{-10,-10},{10,10}})));
  TYUtility.SignalRouting.From from5(redeclare connector OutputConnectorType = Modelica.Blocks.Interfaces.RealOutput, y = Vbat.u) 
    annotation(Placement(transformation(origin={-172.179,-502.223}, 
extent={{-9.77716,-7.23509},{9.77716,7.23509}}, 
rotation=90)), HideResult = true);
  TYUtility.SignalRouting.From from6(redeclare connector OutputConnectorType = Modelica.Blocks.Interfaces.RealOutput, y = IB.u) 
    annotation(Placement(transformation(origin={-111.962,-432.007}, 
extent={{-10,-7.4},{10,7.4}})), HideResult = true);
  Modelica.Blocks.Math.Feedback feedback4 
    annotation(Placement(transformation(origin={-79.543,-432.107}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Nonlinear.Limiter limiter1(uMin = 0) 
    annotation(Placement(transformation(origin={-8,-432.107}, 
extent={{-10,-10},{10,10}})));
  Modelica.Electrical.PowerConverters.DCDC.Control.SignalPWM pwm1(useConstantDutyCycle = false) 
    annotation(Placement(transformation(origin={31.124,-432.107}, 
extent={{-10,-10},{10,10}})));
  Modelica.Blocks.Math.BooleanToReal Fire1 
    annotation(Placement(transformation(origin={25.124,-411.155}, 
extent={{-3.15512,-3.15512},{3.15512,3.15512}}, 
rotation=90)));
  Modelica.Blocks.Math.BooleanToReal Notfire1 
    annotation(Placement(transformation(origin={37.124,-411.155}, 
extent={{-3.15512,-3.15512},{3.15512,3.15512}}, 
rotation=90)));
  Modelica.Electrical.Analog.Basic.Resistor resistor7(R = 0.01) 
    annotation(Placement(transformation(origin = {-191.304, -317.038}, 
    extent = {{-7.6, -7.6}, {7.6, 7.6}}, 
    rotation = 270)));
  Modelica.Electrical.Analog.Basic.Inductor inductor4(L = 1e-2) 
    annotation(Placement(transformation(origin = {-165.06, -295.102}, 
    extent = {{-7.6, -7.6}, {7.6, 7.6}})));
  Modelica.Electrical.Analog.Basic.Capacitor capacitor5(C = 1e-3) 
    annotation(Placement(transformation(origin = {-51.8494, -327.305}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYElectrical.Sources.Battery.BasicBattery basicBattery(isSelfDischarged = true, isInstrumented = true, ShowHeatPort = false, isFade = false, Vnom = 190, AH0 = 200, SOCini = 0.8) 
    annotation(Placement(transformation(origin = {-253.31, -331.023}, 
    extent = {{-10, -10}, {10, 10}})));
  TYUtility.SignalRouting.Goto SOC(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin = {-248.888, -298.259}, 
    extent = {{-10, -7.8}, {10, 7.4}}, 
    rotation = 90)), HideResult = true);
  TYElectrical.Sensors.CurrentSensor currentSensor 
    annotation(Placement(transformation(origin = {-214.308, -294.913}, 
    extent = {{-10, -10}, {10, 10}})));
  IKAS_PVBL_Microgrid.Discrete_PI discrete_PI2 
    annotation(Placement(transformation(origin={-133.946,-466.787}, 
extent={{-10,-10},{10,10}})), __MWORKS(SECInstance = true));
  IKAS_PVBL_Microgrid.Discrete_PI discrete_PI3 
    annotation(Placement(transformation(origin={-47.124,-432.107}, 
extent={{-10,-10},{10,10}})), __MWORKS(SECInstance = true));
  Modelica.Electrical.Analog.Basic.Resistor resistor1(R = 0.01) 
    annotation(Placement(transformation(origin = {-109.347, -98.8124}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYUtility.SignalRouting.Goto Ppv(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin = {-158.459, -87.4382}, 
    extent = {{-10, -7.8}, {10, 7.4}}, 
    rotation = 270)), HideResult = true);
  TYElectrical.Sensors.CurrentSensor Ibus 
    annotation(Placement(transformation(origin={87.89985,-55.63}, 
extent={{-6.76015,-7.18434},{6.76015,7.18434}})));
  TYUtility.SignalRouting.Goto I_bus(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin = {116.974, -30.1387}, 
    extent = {{-10, -7.8}, {10, 7.4}})), HideResult = true);
  Modelica.Electrical.Analog.Basic.Capacitor capacitor2(C = 1e-2) 
    annotation(Placement(transformation(origin = {-191.575, -342.052}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYElectrical.Sensors.VoltageSensor voltageSensor2 
    annotation(Placement(transformation(origin = {2.69185, -328.786}, 
    extent = {{-10, -10}, {10, 10}}, 
    rotation = 270)));
  TYUtility.SignalRouting.Goto Vbat(redeclare Modelica.Blocks.Interfaces.RealInput u) 
    annotation(Placement(transformation(origin = {42.6435, -344.061}, 
    extent = {{-10, -7.8}, {10, 7.4}})), HideResult = true);
  Modelica.Blocks.Nonlinear.Limiter limiter3(uMin = 0) 
    annotation(Placement(transformation(origin={-100.55,-466.498}, 
extent={{-10,-10},{10,10}})));
  TYElectricPower.Basic.Common.Impedance impedance 
    annotation(Placement(transformation(origin = {258.058, -91.2886}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Polyphase.Basic.Star star 
    annotation(Placement(transformation(origin = {358.058, -122.12}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Electrical.Analog.Basic.Ground ground 
    annotation(Placement(transformation(origin = {372.058, -150.04}, 
    extent = {{-10, -10}, {10, 10}})));
  TYElectricPower.Basic.Common.Impedance impedance1 
    annotation(Placement(transformation(origin = {321.058, -64.3323}, 
    extent = {{-10, -10}, {10, 10}})));
  TYElectricPower.Primary.Bus bus1 
    annotation(Placement(transformation(origin = {338.162, -65.7323}, 
    extent = {{-10, -10}, {9.89588, 10.0402}})));
  TYElectricPower.Basic.Common.Impedance impedance2 
    annotation(Placement(transformation(origin = {335.058, -122.02}, 
    extent = {{-10, -10}, {10, 10}})));
  TYElectricPower.Primary.Inverter inverter1 
    annotation(Placement(transformation(origin = {204.058, -91.2886}, 
    extent = {{-10, -10}, {10, 10}})));
  Modelica.Blocks.Sources.RealExpression Uref1[3](y = {sin(100 * Modelica.Constants.pi * time), sin(100 * Modelica.Constants.pi * time - 2 * pi / 3), sin(100 * Modelica.Constants.pi * time - 4 * pi / 3)}) annotation(Placement(transformation(origin={204.101,-123.3}, 
extent={{-10,-10},{10,10}}, 
rotation=90)));
  TYElectricPower.Primary.Bus bus2 
    annotation(Placement(transformation(origin = {272.162, -91.9886}, 
    extent = {{-10, -10}, {9.89588, 10.0402}})));
  TYElectricPower.Primary.Transformer transformer 
    annotation(Placement(transformation(origin = {298.058, -64.4323}, 
    extent = {{-10, -10}, {10, 10}})));
  TYElectricPower.Primary.Transformer transformer1 
    annotation(Placement(transformation(origin = {300.058, -122.02}, 
    extent = {{-10, -10}, {10, 10}})));
  TYElectricPower.Interfaces.Electrical.PlugToPins_p plugToPins 
    annotation(Placement(transformation(origin = {238.058, -91.2886}, 
    extent = {{10, -10}, {-10, 10}})));
  TYElectricPower.Load.AcLoadThree Load 
    annotation(Placement(transformation(origin = {366.058, -65.7323}, 
    extent = {{-10, -10}, {10, 10}})));
  TYElectricPower.Load.AcLoadThree Load1 
    annotation(Placement(transformation(origin = {335.058, -144.772}, 
    extent = {{-10, -10}, {10, 10}})));
equation
  connect(T5.y, pVarray4.T) 
    annotation(Line(origin = {-273.019, -93.233}, 
    points = {{-0.1, -13.833}, {1.50624, -13.833}, {1.50624, -5.9627}, {5.506, -5.9627}}, 
    color = {0, 0, 127}));
  connect(pVarray4.Irradiance, solar5.y) 
    annotation(Line(origin = {-273.019, -85.233}, 
    points = {{5.506, -5.43896}, {1.50624, -5.43896}, {1.50624, 0.295}, {-1, 0.295}}, 
    color = {0, 0, 127}));
  connect(diode2.A, idealIGBT2.C) 
    annotation(Line(origin={-22.087,-76.7363}, 
points={{2.607,21.3163},{-0.711,21.3163},{-0.711,-18.2207}}, 
color={0,0,255}));
  connect(from3.y, idealIGBT2.G_PS) 
    annotation(Line(origin = {-4.08705, -104.736}, 
    points = {{15.0183, -2.5}, {-8.911, -2.5}, {-8.911, -0.281952}}, 
    color = {0, 0, 127}));
  connect(Vpv.u, voltageSensor1.V) 
    annotation(Line(origin={-356.874,-109.951}, 
points={{178.108,-12.5621},{178.108,-6.29669},{166.645,-6.29669},{166.645,1.8427}}, 
color={0,0,127}));
  connect(currentSensor1.I, Ipv.u) 
    annotation(Line(origin={-153.662,-38.1136}, 
points={{-7.371,-10.874},{-0.530455,-10.874},{-0.530455,15.0636},{7.092,15.0636}}, 
color={0,0,127}));
  connect(inductor.n, diode2.A) 
    annotation(Line(origin={-42.907,-59.1447}, 
points={{-7.753,3.8747},{23.427,3.8747},{23.427,3.7247}}, 
color={0,0,255}));
  connect(idealIGBT2.E, capacitor1.n) 
    annotation(Line(origin = {-43.907, -118.145}, 
    points = {{21.109, 3.1874}, {21.109, -28.4942}, {-65.3541, -28.4942}, {-65.3541, -19.2475}}, 
    color = {0, 0, 255}));
  connect(resistor3.n, capacitor3.p) 
    annotation(Line(origin = {45.714, -85.4329}, 
    points = {{-2.3075, -15.1844}, {-2.3075, -29.29647}, {-2.4415, -29.29647}}, 
    color = {0, 0, 255}));
  connect(diode2.K, resistor3.p) 
    annotation(Line(origin={22.093,-58.1447}, 
points={{-21.573,2.7247},{21.3135,2.7247},{21.3135,-22.4726}}, 
color={0,0,255}));
  connect(idealIGBT2.E, capacitor3.n) 
    annotation(Line(origin = {10.093, -112.145}, 
    points = {{-32.891, -2.8126}, {-32.891, -34.385}, {33.1795, -34.385}, {33.1795, -22.5847}}, 
    color = {0, 0, 255}));
  connect(voltageSensor.p, resistor3.p) 
    annotation(Line(origin={58.093,-70.1447}, 
points={{14.811,-11.8296},{14.811,14.5291},{-14.6865,14.5291},{-14.6865,-10.4726}}, 
color={0,0,255}));
  connect(voltageSensor.n, capacitor3.n) 
    annotation(Line(origin={58.093,-106.145}, 
points={{14.811,4.1707},{14.811,-40.4734},{-14.8205,-40.4734},{-14.8205,-28.584}}, 
color={0,0,255}));
  connect(voltageSensor.v, V_bus.u) 
    annotation(Line(origin = {62.093, -65.1447}, 
    points = {{-0.189, -26.8296}, {-3.755, -26.8296}, {-3.755, 27.452}}, 
    color = {0, 0, 127}));
  connect(product1.y, P_pv.u) 
    annotation(Line(origin={-357.694,165.491}, 
points={{-2.406,0.009},{6.77,0.009},{6.77,-0.396}}, 
color={0,0,127}));
  connect(from.y, product1.u1) 
    annotation(Line(origin={-402.594,179.103}, 
points={{-14.16,7.649},{11.07,7.649},{11.07,-7.603},{19.494,-7.603}}, 
color={0,0,127}));
  connect(from1.y, product1.u2) 
    annotation(Line(origin={-402.594,151.103}, 
points={{-14.16,-7.443},{11.07,-7.443},{11.07,8.397},{19.494,8.397}}, 
color={0,0,127}));
  connect(zeroOrderHold1.y, division.u1) 
    annotation(Line(origin={-247.594,186.103}, 
points={{-36.406,-71.803},{25.9963,-71.803},{25.9963,58.489},{38.247,58.489}}, 
color={0,0,127}));
  connect(sign1.y, product2.u1) 
    annotation(Line(origin={9.6461,169.927}, 
points={{-15.1461,-3.727},{13.5539,-3.727},{13.5539,-3.327}}, 
color={0,0,127}));
  connect(const.y, product2.u2) 
    annotation(Line(origin={9.6461,148.927}, 
points={{-15.1461,-13.227},{0.297932,-13.227},{0.297932,5.673},{13.5539,5.673}}, 
color={0,0,127}));
  connect(sign2.y, product3.u1) 
    annotation(Line(origin={51.4065,342.103}, 
points={{-2.9365,-5.293},{8.92452,-5.293},{8.92452,-23.673},{17.5135,-23.673}}, 
color={0,0,127}));
  connect(const1.y, product3.u2) 
    annotation(Line(origin={51.4065,319.103}, 
points={{-3.5065,-12.603},{17.5135,-12.673}}, 
color={0,0,127}));
  connect(product3.y, switch1.u1) 
    annotation(Line(origin={103.406,316.103}, 
points={{-11.486,-3.673},{5.88429,-3.673},{5.88429,-35.513},{9.884,-35.513}}, 
color={0,0,127}));
  connect(const2.y, switch1.u3) 
    annotation(Line(origin={73.4065,258.103}, 
points={{17.8535,-14.923},{31.5784,-14.923},{31.5784,6.487},{39.8835,6.487}}, 
color={0,0,127}));
  connect(const3.y, switch2.u3) 
    annotation(Line(origin={60.4065,94.1029}, 
points={{29.5735,-11.9229},{41.1878,-11.9229},{41.1878,12.2971},{54.7335,12.2971}}, 
color={0,0,127}));
  connect(switch1.y, switch3.u1) 
    annotation(Line(origin={146.406,238.103}, 
points={{-10.116,34.487},{5.44593,34.487},{5.44593,-37.83},{9.446,-37.83}}, 
color={0,0,127}));
  connect(switch2.y, switch3.u3) 
    annotation(Line(origin={142.406,149.103}, 
points={{-4.266,-34.703},{5.94871,-34.703},{5.94871,35.17},{13.446,35.17}}, 
color={0,0,127}));
  connect(switch3.y, product4.u1) 
    annotation(Line(origin={201.406,192.103}, 
points={{-22.554,0.17},{16.764,0.17},{16.764,0.277}}, 
color={0,0,127}));
  connect(const4.y, product4.u2) 
    annotation(Line(origin={209.406,161.103}, 
points={{-9.086,1.777},{-0.369007,1.777},{-0.369007,19.277},{8.764,19.277}}, 
color={0,0,127}));
  connect(product4.y, feedback2.u2) 
    annotation(Line(origin={258.406,184.103}, 
points={{-17.236,2.277},{4.514,2.277},{4.514,2.847}}, 
color={0,0,127}));
  connect(zeroOrderHold.y, feedback.u1) 
    annotation(Line(origin={-222.594,201.103}, 
points={{-65.706,-7.103},{42.394,-7.103},{42.394,-8.203}}, 
color={0,0,127}));
  connect(zeroOrderHold.y, division.u2) 
    annotation(Line(origin={-238.594,212.103}, 
points={{-49.706,-18.103},{24.172,-18.103},{24.172,20.489},{29.247,20.489}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(zeroOrderHold1.y, feedback1.u1) 
    annotation(Line(origin={-221.594,125.103}, 
points={{-62.406,-10.803},{46.057,-10.803},{46.057,-10.176}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(feedback1.y, abs2.u) 
    annotation(Line(origin={-97.5934,118.103}, 
points={{-60.9436,-3.176},{121.993,-3.176}}, 
color={0,0,127}));
  connect(division.y, add.u1) 
    annotation(Line(origin={-140.593,235.103}, 
points={{-45.754,3.489},{36.6244,3.489},{36.6244,47.797},{47.893,47.797}}, 
color={0,0,127}));
  connect(feedback.y, abs1.u) 
    annotation(Line(origin={-98.5934,197.103}, 
points={{-64.6066,-4.203},{120.2934,-4.203},{120.2934,-4.83}}, 
color={0,0,127}));
  connect(feedback1.y, sign1.u) 
    annotation(Line(origin={-146.593,144.103}, 
points={{-11.944,-29.176},{7.067,-29.176},{7.067,22.097},{118.093,22.097}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(feedback1.y, division1.u1) 
    annotation(Line(origin = {-147.593, 171.103}, 
    points = {{-10.944, -56.176}, {-1.69525, -56.176}, {-1.69525, 56.897}, {11.926, 56.897}}, 
    color = {0, 0, 127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(division1.y, add.u2) 
    annotation(Line(origin={-103.593,224.103}, 
points={{-9.074,-2.103},{5.643,-2.103},{5.643,46.797},{10.893,46.797}}, 
color={0,0,127}));
  connect(add.y, abs3.u) 
    annotation(Line(origin={2.71007,253.677}, 
points={{-72.41007,23.223},{22.4799,23.223},{22.4799,22.483}}, 
color={0,0,127}));
  connect(add.y, sign2.u) 
    annotation(Line(origin={2.71007,288.677}, 
points={{-72.41007,-11.777},{5.00993,-11.777},{5.00993,48.133},{22.7599,48.133}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(product2.y, switch2.u1) 
    annotation(Line(origin={21.4065,141.103}, 
points={{24.7935,19.497},{80.1878,19.497},{80.1878,-18.703},{93.7335,-18.703}}, 
color={0,0,127}));
  connect(limiter.y, pwm.dutyCycle) 
    annotation(Line(origin={331.406,151.103}, 
points={{4.404,44.087},{13.044,44.087},{13.044,44.447}}, 
color={0,0,127}));
  connect(pwm.fire, Fire.u) 
    annotation(Line(origin={345.406,165.103}, 
points={{5.044,41.447},{5.044,51.750856}}, 
color={255,0,255}));
  connect(Fire.y, g_b1.u) 
    annotation(Line(origin={366.406,164.103}, 
points={{-15.956,60.007632},{-15.956,67.457},{-15.586,67.457}}, 
color={0,0,127}));
  connect(abs2.y, realToBoolean.u) 
    annotation(Line(origin={2.40655,115.103}, 
points={{44.9934,-0.176},{64.81345,-0.176},{64.81345,-0.643}}, 
color={0,0,127}));
  connect(realToBoolean.y, switch2.u2) 
    annotation(Line(origin={73.4065,115.103}, 
points={{16.8135,-0.643},{41.7335,-0.703}}, 
color={255,0,255}));
  connect(realToBoolean1.y, switch3.u2) 
    annotation(Line(origin={114.406,192.103}, 
points={{-23.476,0.247},{41.446,0.17}}, 
color={255,0,255}));
  connect(realToBoolean1.u, abs1.y) 
    annotation(Line(origin={16.4066,196.103}, 
points={{51.5234,-3.753},{28.2934,-3.83}}, 
color={0,0,127}));
  connect(abs3.y, realToBoolean2.u) 
    annotation(Line(origin={42.4065,274.103}, 
points={{5.7835,2.057},{26.0235,2.057},{26.0235,2.387}}, 
color={0,0,127}));
  connect(realToBoolean2.y, switch1.u2) 
    annotation(Line(origin={94.4065,275.103}, 
points={{-2.9765,1.387},{18.8835,1.387},{18.8835,-2.513}}, 
color={255,0,255}));
  connect(unitDelay.u, zeroOrderHold.y) 
    annotation(Line(origin={-238.594,190.103}, 
points={{30.727,-20.778},{23.9941,-20.778},{23.9941,3.897},{-49.706,3.897}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(unitDelay.y, feedback.u2) 
    annotation(Line(origin={-178.856,176.686}, 
points={{-6.011,-7.361},{6.656,-7.361},{6.656,8.214}}, 
color={0,0,127}));
  connect(unitDelay1.y, feedback1.u2) 
    annotation(Line(origin = {-177.593, 101.103}, 
    points = {{-9.1361, -5.973}, {10.056, -5.973}, {10.056, 5.824}}, 
    color = {0, 0, 127}));
  connect(zeroOrderHold1.y, unitDelay1.u) 
    annotation(Line(origin={-238.594,115.103}, 
points={{-45.406,-0.803},{16.9963,-0.803},{16.9963,-19.9731},{28.864,-19.9731}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(unitDelay2.y, limiter.u) 
    annotation(Line(origin={295.406,150.103}, 
points={{7.184,44.997},{17.404,45.087}}, 
color={0,0,127}));
  connect(feedback2.y, unitDelay2.u) 
    annotation(Line(origin={271.406,162.103}, 
points={{0.514,32.847},{8.184,32.847},{8.184,32.997}}, 
color={0,0,127}));
  connect(unitDelay2.y, feedback2.u1) 
    annotation(Line(origin={286.406,173.103}, 
points={{16.184,21.997},{21.3355,21.997},{21.3355,47.6283},{-36.9363,47.6283},{-36.9363,21.847},{-31.486,21.847}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(booleanStep.y, switch4.u2) 
    annotation(Line(origin = {-401.574, 261.72}, 
    points = {{-20.18, 5.559}, {17.0136, 5.559}, {17.0136, -25.795}, {34.62, -25.795}}, 
    color = {255, 0, 255}));
  connect(switch4.u1, from.y) 
    annotation(Line(origin = {-398.574, 225.72}, 
    points = {{31.62, 18.205}, {-14.58, 18.205}, {-14.58, -38.968}, {-18.18, -38.968}}, 
    color = {0, 0, 127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(const5.y, switch4.u3) 
    annotation(Line(origin = {-394.574, 231.72}, 
    points = {{18.504, -15.416}, {23.6205, -15.416}, {23.6205, -3.795}, {27.62, -3.795}}, 
    color = {0, 0, 127}));
  connect(switch4.y, zeroOrderHold.u) 
    annotation(Line(origin={-316.574,217.72}, 
points={{-27.38,18.205},{-9.65406,18.205},{-9.65406,-23.72},{5.274,-23.72}}, 
color={0,0,127}));
  connect(booleanStep1.y, switch5.u2) 
    annotation(Line(origin={-482.25,124.635}, 
points={{59.5,-10.4651},{114.85,-10.4651},{114.85,-11.135}}, 
color={255,0,255}));
  connect(const6.y, switch5.u3) 
    annotation(Line(origin={-475.25,94.6349}, 
points={{53.004,-14.0349},{78.6214,-14.0349},{78.6214,10.8651},{107.85,10.8651}}, 
color={0,0,127}));
  connect(from1.y, switch5.u1) 
    annotation(Line(origin={-404.574,120.72}, 
points={{-12.18,22.94},{8.38743,22.94},{8.38743,0.78},{37.174,0.78}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(switch5.y, zeroOrderHold1.u) 
    annotation(Line(origin={-319.574,116.72}, 
points={{-24.826,-3.22},{12.574,-3.22},{12.574,-2.42}}, 
color={0,0,127}));
  connect(const7.y, switch6.u1) 
    annotation(Line(origin={-182.574,309.72}, 
points={{-4.173,38.18},{14.574,38.18},{14.574,3.78},{52.174,3.78}}, 
color={0,0,127}));
  connect(booleanStep3.y, switch6.u2) 
    annotation(Line(origin={-171.573,291.72}, 
points={{-13.927,14.38},{41.173,14.38},{41.173,13.78}}, 
color={255,0,255}));
  connect(const8.y, switch6.u3) 
    annotation(Line(origin={-181.573,277.72}, 
points={{-4.227,1.18},{24.985,1.18},{24.985,19.78},{51.173,19.78}}, 
color={0,0,127}));
  connect(switch6.y, switch7.u3) 
    annotation(Line(origin={-120.573,315.72}, 
points={{13.173,-10.22},{24.4342,-10.22},{24.4342,18.48},{29.373,18.48}}, 
color={0,0,127}));
  connect(feedback.y, switch7.u1) 
    annotation(Line(origin={-134.573,275.72}, 
points={{-28.627,-82.82},{-28.627,74.48},{43.373,74.48}}, 
color={0,0,127}), __MWORKS(BlockSystem(NamedSignal)));
  connect(switch7.y, division1.u2) 
    annotation(Line(origin={-113.573,279.72}, 
points={{45.373,62.48},{57.3067,62.48},{57.3067,-80.5655},{-27.7038,-80.5655},{-27.7038,-63.72},{-22.094,-63.72}}, 
color={0,0,127}));
  connect(powerSensor1ph.nc, inductor.p) 
    annotation(Line(origin={-77.4985,-57.8521}, 
points={{-45.9035,2.523},{6.8385,2.5821}}, 
color={0,0,255}));
  connect(powerSensor1ph.nv, ground3.p) 
    annotation(Line(origin = {-94.4985, -71.8521}, 
    points = {{-38.9031, 6.523}, {-38.9031, -30.8247}, {-39.8253, -30.8247}}, 
    color = {0, 0, 255}));
  connect(inverter1.n, capacitor3.n) 
    annotation(Line(origin={80.5015,-97.8521}, 
points={{113.5565,2.1635},{110.556,2.1635},{110.556,-48.6422},{-37.229,-48.6422},{-37.229,-36.8769}}, 
color={0,0,255}));
  connect(from2.y, idealIGBT1.G_PS) 
    annotation(Line(origin = {-116.567, -324.639}, 
    points = {{-6.995, 0.223}, {-20.85, 0.223}, {-20.85, 0.191048}}, 
    color = {0, 0, 127}));
  connect(from4.y, idealIGBT3.G_PS) 
    annotation(Line(origin = {-81.5669, -312.639}, 
    points = {{0.096, -4.202}, {0.096, 7.47}, {0.595052, 7.47}}, 
    color = {0, 0, 127}));
  connect(V_ref.y, feedback3.u1) 
    annotation(Line(origin={-188.939,-466.545}, 
points={{-10.473,-0.24216},{8.76,-0.24216}}, 
color={0,0,127}));
  connect(from5.y, feedback3.u2) 
    annotation(Line(origin={-168.939,-483.545}, 
points={{-3.14223,-7.33649},{-3.24,8.75784}}, 
color={0,0,127}));
  connect(from6.y, feedback4.u1) 
    annotation(Line(origin={-108.09,-432.437}, 
points={{7.728,0.33},{20.547,0.33}}, 
color={0,0,127}));
  connect(pwm1.fire, Fire1.u) 
    annotation(Line(origin={41.58,-419.893}, 
points={{-16.456,-1.214},{-16.456,4.95186}}, 
color={255,0,255}));
  connect(pwm1.notFire, Notfire1.u) 
    annotation(Line(origin={53.58,-418.893}, 
points={{-16.456,-2.214},{-16.456,3.95186}}, 
color={255,0,255}));
  connect(limiter1.y, pwm1.dutyCycle) 
    annotation(Line(origin={21.91,-434.437}, 
points={{-18.91,2.33},{-2.786,2.33}}, 
color={0,0,127}));
  connect(Fire1.y, s1.u) 
    annotation(Line(origin={43.91,-395.437}, 
points={{-18.786,-12.2474},{-18.786,15.237},{14.09,15.237}}, 
color={0,0,127}));
  connect(Notfire1.y, s2.u) 
    annotation(Line(origin={59.91,-405.437}, 
points={{-22.786,-2.24737},{-22.786,4.722},{-1.91,4.722}}, 
color={0,0,127}));
  connect(inductor4.n, idealIGBT1.C) 
    annotation(Line(origin = {-162.567, -306.639}, 
    points = {{5.1074, 11.537}, {15.35, 11.537}, {15.35, -7.748}}, 
    color = {0, 0, 255}));
  connect(inductor4.n, idealIGBT3.E) 
    annotation(Line(origin = {-134.567, -296.639}, 
    points = {{-22.8926, 1.537}, {43.656, 1.537}, {43.656, 1.27}}, 
    color = {0, 0, 255}));
  connect(idealIGBT3.C, capacitor5.p) 
    annotation(Line(origin = {-61.5669, -306.639}, 
    points = {{-9.344, 11.27}, {9.7175, 11.27}, {9.7175, -10.666}}, 
    color = {0, 0, 255}));
  connect(capacitor5.n, idealIGBT1.E) 
    annotation(Line(origin = {-99.5669, -337.639}, 
    points = {{47.7175, 0.334}, {47.7175, -25.0348}, {-47.65, -25.0348}, {-47.65, 3.252}}, 
    color = {0, 0, 255}));
  connect(basicBattery.OnlineSoC, SOC.u) 
    annotation(Line(origin = {-249.776, -341.381}, 
    points = {{0.534232, 21.3222}, {0.534232, 31.122}, {0.888, 31.122}}, 
    color = {0, 0, 127}));
  connect(basicBattery.n, idealIGBT1.E) 
    annotation(Line(origin = {-205.568, -353.704}, 
    points = {{-37.742, 17.681}, {-26.5295, 17.681}, {-26.5295, -8.86551}, {58.3506, -8.86551}, {58.3506, 19.317}}, 
    color = {0, 0, 255}));
  connect(basicBattery.p, currentSensor.p) 
    annotation(Line(origin = {-230.568, -295.639}, 
    points = {{-12.742, -30.384}, {-2.42313, -30.384}, {-2.42313, 0.671793}, {6.15764, 0.671793}}, 
    color = {0, 0, 255}));
  connect(currentSensor.n, resistor7.p) 
    annotation(Line(origin = {-204.568, -280.639}, 
    points = {{0.388803, -14.2604}, {13.264, -14.2604}, {13.264, -28.799}}, 
    color = {0, 0, 255}));
  connect(currentSensor.I, IB.u) 
    annotation(Line(origin={-198.568,-280.639}, 
points={{-4.265,-8.474},{1.05135,-8.474},{1.05135,7.673},{10.568,7.673}}, 
color={0,0,127}));
  connect(capacitor5.p, inverter1.p) 
    annotation(Line(origin={33.7235,-158.005}, 
points={{-85.5729,-159.3},{-85.5729,-137.699},{69.4814,-137.699},{69.4814,102.202},{157.334,102.202},{157.334,71.1219},{160.3345,71.1219}}, 
color={0,0,255}));
  connect(capacitor5.n, inverter1.n) 
    annotation(Line(origin={48.7235,-174.005}, 
points={{-100.5729,-163.3},{-100.5729,-187.971},{79.0537,-187.971},{79.0537,27.4065},{142.336,27.4065},{142.336,78.3164},{145.3345,78.3164}}, 
color={0,0,255}));
  connect(feedback3.y, discrete_PI2.inport) 
    annotation(Line(origin={-159.136,-467.182}, 
points={{-4.043,0.395},{13.39,0.395}}, 
color={0,0,127}));
  connect(feedback4.y, discrete_PI3.inport) 
    annotation(Line(origin={-61.136,-432.182}, 
points={{-9.407,0.075},{2.212,0.075}}, 
color={0,0,127}));
  connect(discrete_PI3.outport, limiter1.u) 
    annotation(Line(origin={-20.136,-433.182}, 
points={{-15.188,1.075},{0.136,1.075}}, 
color={0,0,0}));
  connect(voltageSensor1.p, pVarray4.pin_p) 
    annotation(Line(origin = {-220.466, -79.6588}, 
    points = {{23.5828, -6.94716}, {23.5828, 24.4885}, {-0.840287, 24.4885}, {-0.840287, -13.1075}, {-25.047, -13.1075}}, 
    color = {0, 0, 255}));
  connect(voltageSensor1.n, pVarray4.pin_n) 
    annotation(Line(origin = {-220.466, -93.6588}, 
    points = {{23.6506, -13.1783}, {23.6506, -54.2968}, {0.123633, -54.2968}, {0.123633, -5.1369}, {-25.047, -5.1369}}, 
    color = {0, 0, 255}));
  connect(voltageSensor1.p, currentSensor1.p) 
    annotation(Line(origin = {-189.499, -70.8521}, 
    points = {{-7.38421, -15.7538}, {-7.38421, 16.0103}, {6.88784, 16.0103}}, 
    color = {0, 0, 255}));
  connect(currentSensor1.n, powerSensor1ph.pc) 
    annotation(Line(origin = {-133.499, -55.8521}, 
    points = {{-28.881, 1.07807}, {-9.9031, 1.07807}, {-9.9031, 0.523}}, 
    color = {0, 0, 255}));
  connect(voltageSensor1.n, capacitor1.n) 
    annotation(Line(origin = {-167.499, -122.852}, 
    points = {{-29.3164, 16.015}, {-29.3164, -24.7694}, {58.2374, -24.7694}, {58.2374, -14.5401}}, 
    color = {0, 0, 255}));
  connect(resistor1.n, capacitor1.p) 
    annotation(Line(origin = {-108.862, -113.54}, 
    points = {{-0.4842, 4.7279}, {-0.4842, -4.43631}, {-0.3987, -4.43631}}, 
    color = {0, 0, 255}));
  connect(powerSensor1ph.nc, resistor1.p) 
    annotation(Line(origin = {-116.499, -71.8521}, 
    points = {{-6.9031, 16.523}, {7.1519, 16.523}, {7.1519, -16.9603}}, 
    color = {0, 0, 255}));
  connect(powerSensor1ph.power, Ppv.u) 
    annotation(Line(origin = {-150.499, -70.8521}, 
    points = {{7.0969, 4.523}, {-7.9602, 4.523}, {-7.9602, -4.58613}}, 
    color = {0, 0, 127}));
  connect(currentSensor1.n, powerSensor1ph.pv) 
    annotation(Line(origin = {-147.499, -48.8521}, 
    points = {{-14.881, -5.92193}, {1.0969, -5.92193}, {1.0969, 6.523}, {14.0969, 6.523}, {14.0969, 3.523}}, 
    color = {0, 0, 255}));
  connect(Ibus.p, voltageSensor.p) 
    annotation(Line(origin={76.5015,-69.8521}, 
points={{4.569,14.1832},{-3.5975,14.1832},{-3.5975,-12.1222}}, 
color={0,0,255}));
  connect(Ibus.n, inverter1.p) 
    annotation(Line(origin={106.501,-67.8521}, 
points={{-11.7539,12.2318},{84.5566,12.2318},{84.5566,-19.031},{87.557,-19.031}}, 
color={0,0,255}));
  connect(Ibus.I, I_bus.u) 
    annotation(Line(origin={102.501,-46.8521}, 
points={{-6.84388,-4.61098},{-1.52682,-4.61098},{-1.52682,16.7134},{2.473,16.7134}}, 
color={0,0,127}));
  connect(resistor7.n, capacitor2.p) 
    annotation(Line(origin = {-191.499, -327.852}, 
    points = {{0.195, 3.214}, {0.195, -4.2}, {-0.076, -4.2}}, 
    color = {0, 0, 255}));
  connect(capacitor2.n, basicBattery.n) 
    annotation(Line(origin = {-217.499, -345.852}, 
    points = {{25.924, -6.2}, {25.924, -16.4956}, {-14.4205, -16.4956}, {-14.4205, 9.829}, {-25.811, 9.829}}, 
    color = {0, 0, 255}));
  connect(currentSensor.n, inductor4.p) 
    annotation(Line(origin = {-188.499, -295.852}, 
    points = {{-15.6802, 0.95257}, {15.839, 0.95257}, {15.839, 0.75}}, 
    color = {0, 0, 255}));
  connect(capacitor5.p, voltageSensor2.p) 
    annotation(Line(origin = {-25.4985, -313.852}, 
    points = {{-26.3509, -3.453}, {-26.3509, 18.1445}, {28.1362, 18.1445}, {28.1362, -4.83164}}, 
    color = {0, 0, 255}));
  connect(voltageSensor2.n, capacitor5.n) 
    annotation(Line(origin={-25.4985,-336.852}, 
points={{28.2039,-2.0628},{28.2039,-25.148},{-26.3509,-25.148},{-26.3509,-0.453}}, 
color={0,0,255}));
  connect(voltageSensor2.V, Vbat.u) 
    annotation(Line(origin = {16.5015, -334.852}, 
    points = {{-7.2096, -5.334}, {-7.2096, -9.209}, {14.142, -9.209}}, 
    color = {0, 0, 127}));
  connect(discrete_PI2.outport, limiter3.u) 
    annotation(Line(origin={-117.136,-466.182}, 
points={{-5.01,-0.605},{4.586,-0.605},{4.586,-0.316}}, 
color={0,0,0}));
  connect(limiter3.y, feedback4.u2) 
    annotation(Line(origin={-84.136,-453.182}, 
points={{-5.414,-13.316},{4.593,-13.316},{4.593,13.075}}, 
color={0,0,127}));
  connect(ground.p, star.pin_n) 
    annotation(Line(origin = {437.058, -137.04}, 
    points = {{-65, -3}, {-65, 14.9199}, {-69, 14.9199}}, 
    color = {0, 0, 255}));
  connect(impedance1.n, bus1.positivePlug) 
    annotation(Line(origin = {341.058, -66.6492}, 
    points = {{-9.9, 2.21688}, {-4.09588, 2.21688}, {-4.09588, 1.51688}}, 
    color = {0, 0, 255}));
  connect(impedance2.n, star.plug_p) 
    annotation(Line(origin = {363.058, -122.14}, 
    points = {{-17.9, 0.0198819}, {-15, 0.0198819}, {-15, 0.0198819}}, 
    color = {0, 0, 255}));
  connect(Uref1.y, inverter1.uref) 
    annotation(Line(origin={140.058,-105.084}, 
points={{64.0427,-7.216},{64.0427,2.7954}}, 
color={0,0,127}));
  connect(impedance.n, bus2.positivePlug) 
    annotation(Line(origin = {268.058, -101.289}, 
    points = {{0.1, 9.9}, {2.90412, 9.9}, {2.90412, 9.9}}, 
    color = {0, 0, 255}));
  connect(bus2.negativePlug, transformer.positivePlug) 
    annotation(Line(origin = {289.058, -99.2886}, 
    points = {{-15.7959, 7.9}, {-7, 7.9}, {-7, 34.8563}, {-1, 34.8563}}, 
    color = {0, 0, 255}));
  connect(bus2.negativePlug, transformer1.positivePlug) 
    annotation(Line(origin = {289.058, -120.289}, 
    points = {{-15.7959, 28.9}, {-7, 28.9}, {-7, -1.73162}, {1, -1.73162}}, 
    color = {0, 0, 255}));
  connect(transformer.positivePlug1, impedance1.p) 
    annotation(Line(origin = {304.058, -67.0323}, 
    points = {{4, 2.6}, {6.9, 2.6}, {6.9, 2.6}}, 
    color = {0, 0, 255}));
  connect(transformer1.positivePlug1, impedance2.p) 
    annotation(Line(origin = {349.058, -122.423}, 
    points = {{-39, 0.403}, {-24.1, 0.403}, {-24.1, 0.303}}, 
    color = {0, 0, 255}));
  connect(plugToPins.plug_p, impedance.p) 
    annotation(Line(origin = {246.058, -57.0401}, 
    points = {{-6, -34.2485}, {1.9, -34.2485}, {1.9, -34.3485}}, 
    color = {0, 0, 255}));
  connect(inverter1.A, plugToPins.pin_p[1]) 
    annotation(Line(origin = {232.058, -53.0401}, 
    points = {{-17.6, -32.2485}, {-10, -32.2485}, {-10, -38.2485}, {4, -38.2485}}, 
    color = {0, 0, 255}));
  connect(inverter1.B, plugToPins.pin_p[2]) 
    annotation(Line(origin = {232.058, -56.0401}, 
    points = {{-17.6, -35.2662}, {4, -35.2662}, {4, -35.2485}}, 
    color = {0, 0, 255}));
  connect(inverter1.C, plugToPins.pin_p[3]) 
    annotation(Line(origin = {232.058, -60.0401}, 
    points = {{-17.6, -39.2485}, {-10, -39.2485}, {-10, -31.2485}, {4, -31.2485}}, 
    color = {0, 0, 255}));
  connect(bus1.negativePlug, Load.positivePlug) 
    annotation(Line(origin = {346.058, -65.3808}, 
    points = {{-6.79588, 0.2485}, {10, 0.2485}, {10, -0.3515}}, 
    color = {0, 0, 255}));
  connect(Load1.positivePlug, transformer1.positivePlug1) 
    annotation(Line(origin = {318.058, -133.772}, 
    points = {{7, -11}, {-8, -11}, {-8, 11.7515}}, 
    color = {0, 0, 255}));
  connect(switch7.u2, realToBoolean1.y) 
    annotation(Line(origin={-19,268}, 
points={{-72.2,74.2},{-85.9991,74.2},{-85.9991,44},{-25,44},{-25,-48},{156.825,-48},{156.825,-75.65},{109.93,-75.65}}, 
color={255,0,255}));
  connect(ground5.p, pVarray4.pin_n) 
  annotation(Line(origin={-221,-129}, 
points={{24.171,-30.2322},{24.171,-19.0444},{0.657633,-19.0444},{0.657633,30.2043},{-24.513,30.2043}}, 
color={0,0,255}));
end Microgrid;