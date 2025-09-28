//+------------------------------------------------------------------+
//| Enhanced Expert tick function                                   |
//+------------------------------------------------------------------+
void OnTick()
{
    // Update enhanced market data
    if(!UpdateEnhancedMarketData())
        return;
    
    // Apply enhanced filters
    if(!PassEnhancedFilters())
        return;
    
    // Check enhanced risk limits
    if(!CheckEnhancedRiskLimits())
        return;
    
    // Enhanced structural analysis
    AnalyzeEnhancedStructure();
    
    // Enhanced liquidity analysis
    if(UseSmartLiquidity)
        AnalyzeEnhancedLiquidity();
    
    // Enhanced order flow analysis
    if(UseOrderFlow)
        AnalyzeEnhancedOrderFlow();
    
    // AI pattern recognition
    if(UsePatternRecognition)
        PerformAIPatternRecognition();
    
    // Market regime detection
    if(UseMarketRegimeDetection)
        DetectMarketRegime();
    
    // Detect enhanced scalping opportunities
    DetectEnhancedScalpingOpportunities();
    
    // Enhanced position management
    ManageEnhancedScalpingPositions();
    
    // Update enhanced info display
    UpdateEnhancedInfoDisplay();
    
    // Adaptive parameter optimization
    if(UseAdaptiveParameters && !isOptimizing)
        PerformAdaptiveOptimization();
}

//+------------------------------------------------------------------+
//| Update enhanced market data                                    |
//+------------------------------------------------------------------+
bool UpdateEnhancedMarketData()
{
    // ATR for volatility
    if(CopyBuffer(atrHandle, 0, 0, 3, atrBuffer) <= 0)
        return false;
    currentATR = atrBuffer[0];
    
    // Volume
    if(CopyBuffer(volumeHandle, 0, 0, OrderFlowPeriods, volumeBuffer) < OrderFlowPeriods)
        return false;
    
    // Enhanced indicators
    if(CopyBuffer(rsiHandle, 0, 0, 3, rsiBuffer) <= 0)
        return false;
    
    if(CopyBuffer(macdHandle, 0, 0, 3, macdMainBuffer) <= 0 ||
       CopyBuffer(macdHandle, 1, 0, 3, macdSignalBuffer) <= 0)
        return false;
    
    if(CopyBuffer(bollingerHandle, 1, 0, 3, bollingerUpperBuffer) <= 0 ||
       CopyBuffer(bollingerHandle, 2, 0, 3, bollingerLowerBuffer) <= 0)
        return false;
    
    // Calculate enhanced VWAP
    CalculateEnhancedVWAP();
    
    // Determine high volatility session
    isHighVolatilitySession = IsHighVolatilitySession();
    
    // Count active positions
    activePositions = CountActivePositions();
    
    // Update market regime
    if(UseMarketRegimeDetection)
        UpdateMarketRegimeData();
    
    return true;
}

//+------------------------------------------------------------------+
//| Enhanced filters for scalping                                 |
//+------------------------------------------------------------------+
bool PassEnhancedFilters()
{
    // Volatility filter
    if(UseVolatilityFilter && (currentATR < MinATR || currentATR > MaxATR))
        return false;
    
    // Dynamic spread filter
    if(UseSpreadFilter)
    {
        double currentSpread = SymbolInfoInteger(_Symbol, SYMBOL_SPREAD) * _Point;
        if(currentSpread > avgSpread * MaxSpreadMultiplier)
            return false;
    }
    
    // Enhanced scalping hours filter
    if(UseScalpingHours && !IsEnhancedScalpingTime())
        return false;
    
    // News filter
    if(UseNewsFilter && IsNewsTime())
        return false;
    
    // Position limit
    if(activePositions >= MaxSimultaneousPositions)
        return false;
    
    // Rollover filter
    if(AvoidRollover && IsRolloverTime())
        return false;
    
    // Session filter
    if(UseSessionFilter && !IsOptimalSession())
        return false;
    
    // Correlation filter
    if(UseCorrelationFilter && !PassCorrelationFilter())
        return false;
    
    // Market regime filter
    if(UseMarketRegimeDetection && !IsOptimalRegime())
        return false;
    
    // AI confidence filter
    if(UsePatternRecognition && aiPrediction.confidence < ConfidenceThreshold)
        return false;
    
    return true;
}

//+------------------------------------------------------------------+
//| Enhanced structural analysis                                   |
//+------------------------------------------------------------------+
void AnalyzeEnhancedStructure()
{
    // Multi-timeframe analysis
    if(UseMultiTimeframe)
        AnalyzeEnhancedHigherTimeframe();
    
    // Detect enhanced fractal structures
    if(UseFractalStructure)
        DetectEnhancedFractalStructures();
    
    // Identify precise structural breaks
    IdentifyEnhancedStructuralBreaks();
    
    // Evaluate enhanced structural strength
    EvaluateEnhancedStructuralStrength();
    
    // Map enhanced smart money levels
    MapEnhancedSmartMoneyLevels();
    
    // Order block analysis
    if(UseOrderBlockConfluence)
        AnalyzeOrderBlocks();
}

//+------------------------------------------------------------------+
//| Enhanced liquidity analysis                                    |
//+------------------------------------------------------------------+
void AnalyzeEnhancedLiquidity()
{
    // Identify enhanced liquidity zones
    IdentifyEnhancedLiquidityZones();
    
    // Detect enhanced liquidity magnets
    if(UseLiquidityMagnets)
        DetectEnhancedLiquidityMagnets();
    
    // Analyze enhanced volume profile
    if(UseVolumeProfile)
        AnalyzeEnhancedVolumeProfile();
    
    // Identify swept liquidity
    IdentifyEnhancedSweptLiquidity();
    
    // Calculate enhanced liquidity probability
    CalculateEnhancedLiquidityProbability();
    
    // Liquidity pool depth analysis
    if(UseLiquidityPoolDepth)
        AnalyzeLiquidityPoolDepth();
}

//+------------------------------------------------------------------+
//| Enhanced order flow analysis                                   |
//+------------------------------------------------------------------+
void AnalyzeEnhancedOrderFlow()
{
    MqlTick ticks[];
    int ticksReceived = CopyTicks(_Symbol, ticks, COPY_TICKS_ALL, 0, 1000);
    
    if(ticksReceived < 10)
        return;
    
    double bidVolume = 0, askVolume = 0, totalVolume = 0;
    
    // Calculate enhanced bid/ask volumes
    for(int i = 0; i < ticksReceived; i++)
    {
        if((ticks[i].flags & TICK_FLAG_BUY) != 0)
            askVolume += (double)ticks[i].volume;
        else if((ticks[i].flags & TICK_FLAG_SELL) != 0)
            bidVolume += (double)ticks[i].volume;
        
        totalVolume += (double)ticks[i].volume;
    }
    
    // Calculate enhanced delta
    double delta = askVolume - bidVolume;
    double imbalance = totalVolume > 0 ? MathAbs(delta) / totalVolume : 0;
    
    // Store enhanced order flow data
    EnhancedOrderFlowData currentFlow;
    currentFlow.bidVolume = bidVolume;
    currentFlow.askVolume = askVolume;
    currentFlow.delta = delta;
    currentFlow.imbalance = imbalance;
    currentFlow.absorption = DetectEnhancedAbsorption(ticks, ticksReceived);
    currentFlow.realTimeDelta = CalculateRealTimeDelta(ticks, ticksReceived);
    currentFlow.deltaDivergence = CalculateDeltaDivergence();
    currentFlow.volumeImbalance = CalculateVolumeImbalance();
    currentFlow.timestamp = TimeCurrent();
    
    // Add to enhanced array (FIFO)
    for(int i = OrderFlowPeriods - 1; i > 0; i--)
        enhancedOrderFlow[i] = enhancedOrderFlow[i-1];
    enhancedOrderFlow[0] = currentFlow;
}

//+------------------------------------------------------------------+
//| AI pattern recognition                                         |
//+------------------------------------------------------------------+
void PerformAIPatternRecognition()
{
    // Analyze recent price action for patterns
    double close[];
    ArraySetAsSeries(close, true);
    
    if(CopyClose(_Symbol, PERIOD_M1, 0, LearningPeriod, close) < LearningPeriod)
        return;
    
    // Pattern 1: Trend continuation
    double trendContinuationScore = AnalyzeTrendContinuationPattern(close);
    
    // Pattern 2: Reversal patterns
    double reversalScore = AnalyzeReversalPatterns(close);
    
    // Pattern 3: Consolidation patterns
    double consolidationScore = AnalyzeConsolidationPatterns(close);
    
    // Pattern 4: Breakout patterns
    double breakoutScore = AnalyzeBreakoutPatterns(close);
    
    // Combine pattern scores
    double combinedScore = (trendContinuationScore + reversalScore + consolidationScore + breakoutScore) / 4.0;
    
    // Update AI prediction
    aiPrediction.direction = combinedScore > 0.5 ? 1.0 : -1.0;
    aiPrediction.confidence = MathAbs(combinedScore - 0.5) * 2.0;
    aiPrediction.probability = MathAbs(combinedScore);
    aiPrediction.timestamp = TimeCurrent();
    
    // Determine pattern type
    if(trendContinuationScore > 0.7)
        aiPrediction.pattern = "Trend Continuation";
    else if(reversalScore > 0.7)
        aiPrediction.pattern = "Reversal";
    else if(consolidationScore > 0.7)
        aiPrediction.pattern = "Consolidation";
    else if(breakoutScore > 0.7)
        aiPrediction.pattern = "Breakout";
    else
        aiPrediction.pattern = "Mixed";
}

//+------------------------------------------------------------------+
//| Market regime detection                                        |
//+------------------------------------------------------------------+
void DetectMarketRegime()
{
    double close[];
    ArraySetAsSeries(close, true);
    
    if(CopyClose(_Symbol, PERIOD_M1, 0, 100, close) < 100)
        return;
    
    // Calculate volatility
    double volatility = CalculateVolatility(close, 100);
    
    // Calculate trend strength
    double trendStrength = CalculateTrendStrength(close, 100);
    
    // Determine regime
    if(volatility > currentATR * 2.0)
    {
        currentRegime.regime = 2; // Volatile
        currentRegime.confidence = 0.8;
    }
    else if(trendStrength > 0.6)
    {
        currentRegime.regime = 0; // Trending
        currentRegime.confidence = trendStrength;
    }
    else
    {
        currentRegime.regime = 1; // Ranging
        currentRegime.confidence = 1.0 - trendStrength;
    }
    
    currentRegime.volatility = volatility;
    currentRegime.trendStrength = trendStrength;
    currentRegime.lastUpdate = TimeCurrent();
}

//+------------------------------------------------------------------+
//| Detect enhanced scalping opportunities                         |
//+------------------------------------------------------------------+
void DetectEnhancedScalpingOpportunities()
{
    // Check enhanced structural alignment
    if(!IsEnhancedStructuralAlignmentValid())
        return;
    
    // Look for enhanced scalping setups
    CheckEnhancedBOSScalpingSetup();
    CheckEnhancedChoCHScalpingSetup();
    CheckEnhancedLiquidityGrabSetup();
    CheckEnhancedOrderBlockRetestSetup();
    CheckEnhancedImbalanceSetup();
    
    // AI-based setups
    if(UsePatternRecognition)
        CheckAIBasedSetups();
    
    // Enhanced setups for aggressive scalping
    if(UseAggressiveScalping)
    {
        CheckEnhancedMicroStructureSetup();
        CheckEnhancedLiquidityMagnetSetup();
        CheckEnhancedDeltaDivergenceSetup();
    }
}

//+------------------------------------------------------------------+
//| Enhanced BOS scalping setup                                   |
//+------------------------------------------------------------------+
void CheckEnhancedBOSScalpingSetup()
{
    double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
    double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    
    // Check recent bullish BOS with enhanced confluences
    for(int i = 0; i < ArraySize(enhancedStructures); i++)
    {
        if(enhancedStructures[i].bosConfirmed && enhancedStructures[i].trend == 1)
        {
            // Look for structure retest with enhanced confluences
            if(IsNearLevel(ask, enhancedStructures[i].swingHigh, BOS_MinPoints * _Point))
            {
                // Enhanced confluence check
                if(HasEnhancedLiquidityBelow() && IsEnhancedOrderFlowBullish() && 
                   HasOrderBlockConfluence(ask, true) && PassAIConfirmation())
                {
                    OpenEnhancedScalpingPosition(ORDER_TYPE_BUY, "Enhanced BOS Retest Long");
                    break;
                }
            }
        }
        else if(enhancedStructures[i].bosConfirmed && enhancedStructures[i].trend == -1)
        {
            // Bearish BOS with enhanced confluences
            if(IsNearLevel(bid, enhancedStructures[i].swingLow, BOS_MinPoints * _Point))
            {
                if(HasEnhancedLiquidityAbove() && IsEnhancedOrderFlowBearish() && 
                   HasOrderBlockConfluence(bid, false) && PassAIConfirmation())
                {
                    OpenEnhancedScalpingPosition(ORDER_TYPE_SELL, "Enhanced BOS Retest Short");
                    break;
                }
            }
        }
    }
}

//+------------------------------------------------------------------+
//| Enhanced ChoCH scalping setup                                 |
//+------------------------------------------------------------------+
void CheckEnhancedChoCHScalpingSetup()
{
    double ask = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
    double bid = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    
    // Check change of character with enhanced analysis
    for(int i = 0; i < ArraySize(enhancedStructures); i++)
    {
        if(enhancedStructures[i].chochConfirmed)
        {
            // Bullish ChoCH for long with enhanced confluences
            if(enhancedStructures[i].trend == 1 && 
               IsNearLevel(ask, enhancedStructures[i].swingLow, ChoCh_MinPoints * _Point) &&
               IsEnhancedOrderFlowBullish() && HasEnhancedVolumeConfirmation() &&
               PassAIConfirmation())
            {
                OpenEnhancedScalpingPosition(ORDER_TYPE_BUY, "Enhanced ChoCH Long");
                break;
            }
            // Bearish ChoCH for short with enhanced confluences
            else if(enhancedStructures[i].trend == -1 &&
                    IsNearLevel(bid, enhancedStructures[i].swingHigh, ChoCh_MinPoints * _Point) &&
                    IsEnhancedOrderFlowBearish() && HasEnhancedVolumeConfirmation() &&
                    PassAIConfirmation())
            {
                OpenEnhancedScalpingPosition(ORDER_TYPE_SELL, "Enhanced ChoCH Short");
                break;
            }
        }
    }
}

//+------------------------------------------------------------------+
//| Enhanced liquidity grab setup                                  |
//+------------------------------------------------------------------+
void CheckEnhancedLiquidityGrabSetup()
{
    double currentPrice = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    
    // Check recent liquidity grabs with enhanced analysis
    for(int i = 0; i < ArraySize(enhancedLiquidityZones); i++)
    {
        if(enhancedLiquidityZones[i].broken && !enhancedLiquidityZones[i].touched)
        {
            // Enhanced liquidity broken upward (look for short)
            if(enhancedLiquidityZones[i].direction == ORDER_TYPE_SELL && 
               currentPrice < enhancedLiquidityZones[i].price &&
               IsEnhancedOrderFlowBearish() && IsNearEnhancedVWAP() &&
               PassAIConfirmation())
            {
                OpenEnhancedScalpingPosition(ORDER_TYPE_SELL, "Enhanced Liquidity Grab Short");
                enhancedLiquidityZones[i].touched = true;
                enhancedLiquidityZones[i].touchCount++;
                enhancedLiquidityZones[i].lastTouch = TimeCurrent();
                break;
            }
            // Enhanced liquidity broken downward (look for long)
            else if(enhancedLiquidityZones[i].direction == ORDER_TYPE_BUY &&
                    currentPrice > enhancedLiquidityZones[i].price &&
                    IsEnhancedOrderFlowBullish() && IsNearEnhancedVWAP() &&
                    PassAIConfirmation())
            {
                OpenEnhancedScalpingPosition(ORDER_TYPE_BUY, "Enhanced Liquidity Grab Long");
                enhancedLiquidityZones[i].touched = true;
                enhancedLiquidityZones[i].touchCount++;
                enhancedLiquidityZones[i].lastTouch = TimeCurrent();
                break;
            }
        }
    }
}

//+------------------------------------------------------------------+
//| Enhanced order block retest setup                             |
//+------------------------------------------------------------------+
void CheckEnhancedOrderBlockRetestSetup()
{
    double currentPrice = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    
    // Look for nearby order blocks with enhanced analysis
    for(int i = 0; i < ArraySize(orderBlocks); i++)
    {
        if(orderBlocks[i].isValid)
        {
            double distance = MathAbs(currentPrice - (orderBlocks[i].high + orderBlocks[i].low) / 2);
            
            if(distance <= (currentATR * 0.5)) // Close to order block
            {
                // Bullish order block retest
                if(orderBlocks[i].type == ORDER_TYPE_BUY && 
                   currentPrice >= orderBlocks[i].low && currentPrice <= orderBlocks[i].high &&
                   IsEnhancedOrderFlowBullish() && PassAIConfirmation())
                {
                    OpenEnhancedScalpingPosition(ORDER_TYPE_BUY, "Enhanced OB Retest Long");
                    orderBlocks[i].touchCount++;
                    orderBlocks[i].lastTouch = TimeCurrent();
                    break;
                }
                // Bearish order block retest
                else if(orderBlocks[i].type == ORDER_TYPE_SELL && 
                        currentPrice >= orderBlocks[i].low && currentPrice <= orderBlocks[i].high &&
                        IsEnhancedOrderFlowBearish() && PassAIConfirmation())
                {
                    OpenEnhancedScalpingPosition(ORDER_TYPE_SELL, "Enhanced OB Retest Short");
                    orderBlocks[i].touchCount++;
                    orderBlocks[i].lastTouch = TimeCurrent();
                    break;
                }
            }
        }
    }
}

//+------------------------------------------------------------------+
//| Enhanced imbalance setup                                       |
//+------------------------------------------------------------------+
void CheckEnhancedImbalanceSetup()
{
    if(ArraySize(enhancedOrderFlow) < 3) return;
    
    double avgImbalance = 0;
    for(int i = 0; i < 3; i++)
        avgImbalance += enhancedOrderFlow[i].imbalance;
    avgImbalance /= 3;
    
    // Enhanced imbalance analysis with AI confirmation
    if(avgImbalance > ImbalanceRatio && IsEnhancedOrderFlowBullish() && PassAIConfirmation())
    {
        OpenEnhancedScalpingPosition(ORDER_TYPE_BUY, "Enhanced Imbalance Long");
    }
    else if(avgImbalance > ImbalanceRatio && IsEnhancedOrderFlowBearish() && PassAIConfirmation())
    {
        OpenEnhancedScalpingPosition(ORDER_TYPE_SELL, "Enhanced Imbalance Short");
    }
}

//+------------------------------------------------------------------+
//| AI-based setups                                               |
//+------------------------------------------------------------------+
void CheckAIBasedSetups()
{
    if(aiPrediction.confidence < ConfidenceThreshold)
        return;
    
    double currentPrice = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    
    // AI predicts bullish direction
    if(aiPrediction.direction > 0 && aiPrediction.confidence > 0.7)
    {
        // Additional confluences for AI long
        if(IsEnhancedOrderFlowBullish() && HasEnhancedVolumeConfirmation() && 
           IsNearEnhancedVWAP() && currentRegime.regime != 1) // Not ranging
        {
            OpenEnhancedScalpingPosition(ORDER_TYPE_BUY, "AI Pattern: " + aiPrediction.pattern);
        }
    }
    // AI predicts bearish direction
    else if(aiPrediction.direction < 0 && aiPrediction.confidence > 0.7)
    {
        // Additional confluences for AI short
        if(IsEnhancedOrderFlowBearish() && HasEnhancedVolumeConfirmation() && 
           IsNearEnhancedVWAP() && currentRegime.regime != 1) // Not ranging
        {
            OpenEnhancedScalpingPosition(ORDER_TYPE_SELL, "AI Pattern: " + aiPrediction.pattern);
        }
    }
}

//+------------------------------------------------------------------+
//| Open enhanced scalping position                               |
//+------------------------------------------------------------------+
void OpenEnhancedScalpingPosition(ENUM_ORDER_TYPE type, string comment)
{
    double price = (type == ORDER_TYPE_BUY) ? SymbolInfoDouble(_Symbol, SYMBOL_ASK) : SymbolInfoDouble(_Symbol, SYMBOL_BID);
    
    // Calculate enhanced stop loss and take profit
    double sl, tp;
    if(!CalculateEnhancedScalpingSLTP(type, price, sl, tp))
        return;
    
    // Check enhanced R:R
    double risk = MathAbs(price - sl);
    double reward = MathAbs(tp - price);
    double rr = (risk > 0) ? reward / risk : 0;
    
    if(rr < MinRewardRisk || rr > MaxRewardRisk)
        return;
    
    // Calculate enhanced lot based on adaptive risk
    double lots = CalculateEnhancedScalpingLotSize(risk);
    if(lots <= 0)
        return;
    
    // Open enhanced position
    bool result = false;
    if(type == ORDER_TYPE_BUY)
        result = trade.Buy(lots, _Symbol, price, sl, tp, comment);
    else
        result = trade.Sell(lots, _Symbol, price, sl, tp, comment);
    
    if(result)
    {
        activePositions++;
        lastSignalTime = TimeCurrent();
        
        // Log enhanced trade information
        string logMessage = "Enhanced Scalping " + (type == ORDER_TYPE_BUY ? "LONG" : "SHORT") + " opened: " + comment;
        logMessage += " | R:R = " + DoubleToString(rr, 2);
        logMessage += " | AI Confidence = " + DoubleToString(aiPrediction.confidence, 2);
        logMessage += " | Regime = " + GetRegimeString(currentRegime.regime);
        logMessage += " | Lots = " + DoubleToString(lots, 2);
        
        Print(logMessage);
        
        // Update performance tracking
        UpdatePerformanceTracking(type, lots, price, sl, tp);
    }
    else
    {
        Print("Error opening enhanced position: ", trade.ResultRetcode(), " - ", trade.ResultRetcodeDescription());
    }
}

//+------------------------------------------------------------------+
//| Calculate enhanced SL and TP for scalping                     |
//+------------------------------------------------------------------+
bool CalculateEnhancedScalpingSLTP(ENUM_ORDER_TYPE type, double entry, double &sl, double &tp)
{
    if(currentATR <= 0)
        return false;
    
    // Enhanced SL based on ATR, structure, and volatility
    double atrSL = currentATR * (UseAdaptiveRisk ? (0.3 + (currentRegime.volatility / currentATR) * 0.2) : 0.5);
    double structuralSL = FindNearestEnhancedStructuralLevel(entry, type);
    double orderBlockSL = FindNearestOrderBlockLevel(entry, type);
    
    // Use most conservative SL
    double slDistance = atrSL;
    if(structuralSL > 0)
        slDistance = MathMin(slDistance, MathAbs(entry - structuralSL));
    if(orderBlockSL > 0)
        slDistance = MathMin(slDistance, MathAbs(entry - orderBlockSL));
    
    // Apply risk multiplier for volatility
    if(UseAdaptiveRisk)
        slDistance *= RiskMultiplier;
    
    if(type == ORDER_TYPE_BUY)
    {
        sl = entry - slDistance;
        tp = entry + (slDistance * MinRewardRisk);
        
        // Adjust TP for enhanced liquidity levels
        double liquidityTP = FindNearestEnhancedLiquidityTarget(entry, true);
        if(liquidityTP > entry && liquidityTP < tp)
            tp = liquidityTP;
    }
    else
    {
        sl = entry + slDistance;
        tp = entry - (slDistance * MinRewardRisk);
        
        // Adjust TP for enhanced liquidity levels
        double liquidityTP = FindNearestEnhancedLiquidityTarget(entry, false);
        if(liquidityTP < entry && liquidityTP > tp)
            tp = liquidityTP;
    }
    
    // Normalize prices
    sl = NormalizeDouble(sl, _Digits);
    tp = NormalizeDouble(tp, _Digits);
    
    return true;
}

//+------------------------------------------------------------------+
//| Calculate enhanced scalping lot size                          |
//+------------------------------------------------------------------+
double CalculateEnhancedScalpingLotSize(double slDistance)
{
    double balance = AccountInfoDouble(ACCOUNT_BALANCE);
    double riskAmount = balance * (MaxRiskPercent / 100.0);
    
    // Apply adaptive risk based on performance
    if(UseAdaptiveRisk)
    {
        double performanceMultiplier = CalculatePerformanceMultiplier();
        riskAmount *= performanceMultiplier;
    }
    
    double tickValue = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_VALUE);
    double tickSize = SymbolInfoDouble(_Symbol, SYMBOL_TRADE_TICK_SIZE);
    
    if(tickValue <= 0 || tickSize <= 0 || slDistance <= 0)
        return 0;
    
    double lots = (riskAmount * tickSize) / (slDistance * tickValue);
    
    // Symbol limits
    double minLot = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MIN);
    double maxLot = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_MAX);
    double stepLot = SymbolInfoDouble(_Symbol, SYMBOL_VOLUME_STEP);
    
    if(stepLot > 0)
        lots = MathFloor(lots / stepLot) * stepLot;
    
    lots = MathMax(lots, minLot);
    lots = MathMin(lots, maxLot);
    
    return lots;
}

//+------------------------------------------------------------------+
//| Enhanced position management                                   |
//+------------------------------------------------------------------+
void ManageEnhancedScalpingPositions()
{
    for(int i = PositionsTotal() - 1; i >= 0; i--)
    {
        if(!PositionSelectByIndex(i))
            continue;
            
        if(PositionGetInteger(POSITION_MAGIC) != MagicNumber)
            continue;
            
        string symbol = PositionGetString(POSITION_SYMBOL);
        if(symbol != _Symbol)
            continue;
        
        ulong ticket = PositionGetInteger(POSITION_TICKET);
        ENUM_POSITION_TYPE posType = (ENUM_POSITION_TYPE)PositionGetInteger(POSITION_TYPE);
        datetime posTime = (datetime)PositionGetInteger(POSITION_TIME);
        
        // Enhanced time-based management
        int secondsOpen = (int)(TimeCurrent() - posTime);
        
        // Close position if open too long (anti-scalp)
        if(secondsOpen > 300) // 5 minutes
        {
            if(trade.PositionClose(ticket))
            {
                Print("Enhanced position closed by timeout - Ticket: ", ticket);
                continue;
            }
        }
        
        // Enhanced trailing stop for scalping
        ApplyEnhancedScalpingTrailingStop(ticket, posType);
        
        // Enhanced quick breakeven
        ApplyEnhancedQuickBreakeven(ticket, posType);
        
        // Enhanced order flow management
        if(UseOrderFlow)
            ManageByEnhancedOrderFlow(ticket, posType);
        
        // AI-based management
        if(UsePatternRecognition)
            ManageByAI(ticket, posType);
    }
}

//+------------------------------------------------------------------+
//| Enhanced trailing stop for scalping                           |
//+------------------------------------------------------------------+
void ApplyEnhancedScalpingTrailingStop(ulong ticket, ENUM_POSITION_TYPE posType)
{
    double currentPrice = (posType == POSITION_TYPE_BUY) ? 
                         SymbolInfoDouble(_Symbol, SYMBOL_BID) : 
                         SymbolInfoDouble(_Symbol, SYMBOL_ASK);
    
    double openPrice = PositionGetDouble(POSITION_PRICE_OPEN);
    double currentSL = PositionGetDouble(POSITION_SL);
    double trailDistance = currentATR * (UseAdaptiveRisk ? 0.2 : 0.3); // Enhanced trail
    
    // Apply regime-based trail adjustment
    if(currentRegime.regime == 2) // Volatile regime
        trailDistance *= 1.5;
    else if(currentRegime.regime == 1) // Ranging regime
        trailDistance *= 0.8;
    
    double newSL = 0;
    bool shouldModify = false;
    
    if(posType == POSITION_TYPE_BUY)
    {
        newSL = currentPrice - trailDistance;
        if(newSL > currentSL && newSL > openPrice)
            shouldModify = true;
    }
    else
    {
        newSL = currentPrice + trailDistance;
        if((currentSL == 0 || newSL < currentSL) && newSL < openPrice)
            shouldModify = true;
    }
    
    if(shouldModify)
    {
        newSL = NormalizeDouble(newSL, _Digits);
        trade.PositionModify(ticket, newSL, PositionGetDouble(POSITION_TP));
    }
}

//+------------------------------------------------------------------+
//| Apply enhanced quick breakeven                                |
//+------------------------------------------------------------------+
void ApplyEnhancedQuickBreakeven(ulong ticket, ENUM_POSITION_TYPE posType)
{
    double openPrice = PositionGetDouble(POSITION_PRICE_OPEN);
    double currentSL = PositionGetDouble(POSITION_SL);
    double currentPrice = (posType == POSITION_TYPE_BUY) ? 
                         SymbolInfoDouble(_Symbol, SYMBOL_BID) : 
                         SymbolInfoDouble(_Symbol, SYMBOL_ASK);
    
    double breakEvenDistance = currentATR * (UseAdaptiveRisk ? 0.15 : 0.2); // Enhanced BE
    
    if(posType == POSITION_TYPE_BUY)
    {
        if(currentPrice >= openPrice + breakEvenDistance && currentSL < openPrice)
        {
            double newSL = NormalizeDouble(openPrice + (2 * _Point), _Digits);
            trade.PositionModify(ticket, newSL, PositionGetDouble(POSITION_TP));
            Print("Enhanced breakeven applied - Ticket: ", ticket);
        }
    }
    else
    {
        if(currentPrice <= openPrice - breakEvenDistance && (currentSL == 0 || currentSL > openPrice))
        {
            double newSL = NormalizeDouble(openPrice - (2 * _Point), _Digits);
            trade.PositionModify(ticket, newSL, PositionGetDouble(POSITION_TP));
            Print("Enhanced breakeven applied - Ticket: ", ticket);
        }
    }
}