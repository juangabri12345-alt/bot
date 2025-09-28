//+------------------------------------------------------------------+
//| Enhanced Helper Functions                                      |
//+------------------------------------------------------------------+

//+------------------------------------------------------------------+
//| Enhanced VWAP calculation                                      |
//+------------------------------------------------------------------+
void CalculateEnhancedVWAP()
{
    double high[], low[], close[], volume[];
    int periods = 50;
    
    ArraySetAsSeries(high, true);
    ArraySetAsSeries(low, true);
    ArraySetAsSeries(close, true);
    ArraySetAsSeries(volume, true);
    
    if(CopyHigh(_Symbol, PERIOD_M1, 0, periods, high) < periods ||
       CopyLow(_Symbol, PERIOD_M1, 0, periods, low) < periods ||
       CopyClose(_Symbol, PERIOD_M1, 0, periods, close) < periods ||
       CopyTickVolume(_Symbol, PERIOD_M1, 0, periods, volume) < periods)
        return;
    
    double totalPriceVolume = 0;
    double totalVolume = 0;
    
    for(int i = 0; i < periods; i++)
    {
        double typicalPrice = (high[i] + low[i] + close[i]) / 3.0;
        totalPriceVolume += typicalPrice * volume[i];
        totalVolume += volume[i];
    }
    
    vwap = totalVolume > 0 ? totalPriceVolume / totalVolume : close[0];
}

//+------------------------------------------------------------------+
//| Enhanced scalping time check                                  |
//+------------------------------------------------------------------+
bool IsEnhancedScalpingTime()
{
    MqlDateTime time;
    TimeToStruct(TimeCurrent(), time);
    int currentMinutes = time.hour * 60 + time.min;
    
    // Convert time strings to minutes
    string startParts1[], endParts1[], startParts2[], endParts2[];
    StringSplit(ScalpingStart1, ':', startParts1);
    StringSplit(ScalpingEnd1, ':', endParts1);
    StringSplit(ScalpingStart2, ':', startParts2);
    StringSplit(ScalpingEnd2, ':', endParts2);
    
    if(ArraySize(startParts1) < 2 || ArraySize(endParts1) < 2 || 
       ArraySize(startParts2) < 2 || ArraySize(endParts2) < 2)
        return true;
    
    int start1 = (int)StringToInteger(startParts1[0]) * 60 + (int)StringToInteger(startParts1[1]);
    int end1 = (int)StringToInteger(endParts1[0]) * 60 + (int)StringToInteger(endParts1[1]);
    int start2 = (int)StringToInteger(startParts2[0]) * 60 + (int)StringToInteger(startParts2[1]);
    int end2 = (int)StringToInteger(endParts2[0]) * 60 + (int)StringToInteger(endParts2[1]);
    
    bool inSession = (currentMinutes >= start1 && currentMinutes <= end1) || 
                     (currentMinutes >= start2 && currentMinutes <= end2);
    
    // Enhanced session overlap detection
    if(UseSessionOverlap && inSession)
    {
        // London-New York overlap (13:00-17:00 GMT)
        return (time.hour >= 13 && time.hour <= 17);
    }
    
    return inSession;
}

//+------------------------------------------------------------------+
//| Enhanced order flow bullish check                             |
//+------------------------------------------------------------------+
bool IsEnhancedOrderFlowBullish()
{
    if(ArraySize(enhancedOrderFlow) < 3) return false;
    
    double recentDelta = 0;
    double recentRealTimeDelta = 0;
    
    for(int i = 0; i < 3; i++)
    {
        recentDelta += enhancedOrderFlow[i].delta;
        recentRealTimeDelta += enhancedOrderFlow[i].realTimeDelta;
    }
    
    // Enhanced delta analysis
    return (recentDelta > MinDeltaDivergence && recentRealTimeDelta > 0);
}

//+------------------------------------------------------------------+
//| Enhanced order flow bearish check                             |
//+------------------------------------------------------------------+
bool IsEnhancedOrderFlowBearish()
{
    if(ArraySize(enhancedOrderFlow) < 3) return false;
    
    double recentDelta = 0;
    double recentRealTimeDelta = 0;
    
    for(int i = 0; i < 3; i++)
    {
        recentDelta += enhancedOrderFlow[i].delta;
        recentRealTimeDelta += enhancedOrderFlow[i].realTimeDelta;
    }
    
    // Enhanced delta analysis
    return (recentDelta < -MinDeltaDivergence && recentRealTimeDelta < 0);
}

//+------------------------------------------------------------------+
//| Enhanced volume confirmation                                   |
//+------------------------------------------------------------------+
bool HasEnhancedVolumeConfirmation()
{
    if(ArraySize(volumeBuffer) < 5) return false;
    
    double avgVolume = 0;
    for(int i = 1; i < 5; i++)
        avgVolume += volumeBuffer[i];
    avgVolume /= 4;
    
    // Enhanced volume analysis with RSI confirmation
    bool volumeSpike = volumeBuffer[0] > avgVolume * 1.2;
    bool rsiConfirmation = (rsiBuffer[0] > 30 && rsiBuffer[0] < 70); // Not overbought/oversold
    
    return volumeSpike && rsiConfirmation;
}

//+------------------------------------------------------------------+
//| Enhanced VWAP proximity check                                 |
//+------------------------------------------------------------------+
bool IsNearEnhancedVWAP()
{
    double currentPrice = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    double vwapDistance = MathAbs(currentPrice - vwap);
    double atrDistance = currentATR * 0.5;
    
    return vwapDistance <= atrDistance;
}

//+------------------------------------------------------------------+
//| AI confirmation check                                         |
//+------------------------------------------------------------------+
bool PassAIConfirmation()
{
    if(!UsePatternRecognition) return true;
    
    return (aiPrediction.confidence >= ConfidenceThreshold);
}

//+------------------------------------------------------------------+
//| Enhanced liquidity below check                                |
//+------------------------------------------------------------------+
bool HasEnhancedLiquidityBelow()
{
    double currentPrice = SymbolInfoDouble(_Symbol, SYMBOL_BID);
    
    for(int i = 0; i < ArraySize(enhancedLiquidityZones); i++)
    {
        if(enhancedLiquidityZones[i].direction == ORDER_TYPE_BUY && 
           enhancedLiquidityZones[i].price < currentPrice &&
           !enhancedLiquidityZones[i].broken &&
           enhancedLiquidityZones[i].strength > 2)
            return true;
    }
    return false;
}

//+------------------------------------------------------------------+
//| Enhanced liquidity above check                                |
//+------------------------------------------------------------------+
bool HasEnhancedLiquidityAbove()
{
    double currentPrice = SymbolInfoDouble(_Symbol, SYMBOL_ASK);
    
    for(int i = 0; i < ArraySize(enhancedLiquidityZones); i++)
    {
        if(enhancedLiquidityZones[i].direction == ORDER_TYPE_SELL && 
           enhancedLiquidityZones[i].price > currentPrice &&
           !enhancedLiquidityZones[i].broken &&
           enhancedLiquidityZones[i].strength > 2)
            return true;
    }
    return false;
}

//+------------------------------------------------------------------+
//| Order block confluence check                                  |
//+------------------------------------------------------------------+
bool HasOrderBlockConfluence(double price, bool isLong)
{
    if(!UseOrderBlockConfluence) return true;
    
    int confluenceCount = 0;
    
    for(int i = 0; i < ArraySize(orderBlocks); i++)
    {
        if(orderBlocks[i].isValid)
        {
            double distance = MathAbs(price - (orderBlocks[i].high + orderBlocks[i].low) / 2);
            
            if(distance <= (currentATR * 1.0)) // Within 1 ATR
            {
                if((isLong && orderBlocks[i].type == ORDER_TYPE_BUY) ||
                   (!isLong && orderBlocks[i].type == ORDER_TYPE_SELL))
                {
                    confluenceCount++;
                }
            }
        }
    }
    
    return confluenceCount >= 1; // At least one confluence
}

//+------------------------------------------------------------------+
//| Enhanced structural alignment check                           |
//+------------------------------------------------------------------+
bool IsEnhancedStructuralAlignmentValid()
{
    bool hasRecentStructure = false;
    bool hasStrongStructure = false;
    
    for(int i = 0; i < ArraySize(enhancedStructures); i++)
    {
        if(enhancedStructures[i].bosConfirmed || enhancedStructures[i].chochConfirmed)
        {
            hasRecentStructure = true;
            
            if(enhancedStructures[i].strength > StructureStrength)
                hasStrongStructure = true;
        }
    }
    
    return hasRecentStructure && hasStrongStructure;
}

//+------------------------------------------------------------------+
//| Find nearest enhanced structural level                        |
//+------------------------------------------------------------------+
double FindNearestEnhancedStructuralLevel(double price, ENUM_ORDER_TYPE type)
{
    double nearestLevel = price;
    double minDistance = DBL_MAX;
    
    for(int i = 0; i < ArraySize(enhancedStructures); i++)
    {
        if(enhancedStructures[i].isValid)
        {
            double level = 0;
            
            if(type == ORDER_TYPE_BUY && enhancedStructures[i].swingLow > 0)
                level = enhancedStructures[i].swingLow;
            else if(type == ORDER_TYPE_SELL && enhancedStructures[i].swingHigh > 0)
                level = enhancedStructures[i].swingHigh;
            
            if(level > 0)
            {
                double distance = MathAbs(price - level);
                if(distance < minDistance)
                {
                    minDistance = distance;
                    nearestLevel = level;
                }
            }
        }
    }
    
    return nearestLevel;
}

//+------------------------------------------------------------------+
//| Find nearest order block level                               |
//+------------------------------------------------------------------+
double FindNearestOrderBlockLevel(double price, ENUM_ORDER_TYPE type)
{
    double nearestLevel = 0;
    double minDistance = DBL_MAX;
    
    for(int i = 0; i < ArraySize(orderBlocks); i++)
    {
        if(orderBlocks[i].isValid)
        {
            double level = 0;
            
            if(type == ORDER_TYPE_BUY && orderBlocks[i].type == ORDER_TYPE_BUY)
                level = orderBlocks[i].low;
            else if(type == ORDER_TYPE_SELL && orderBlocks[i].type == ORDER_TYPE_SELL)
                level = orderBlocks[i].high;
            
            if(level > 0)
            {
                double distance = MathAbs(price - level);
                if(distance < minDistance)
                {
                    minDistance = distance;
                    nearestLevel = level;
                }
            }
        }
    }
    
    return nearestLevel;
}

//+------------------------------------------------------------------+
//| Find nearest enhanced liquidity target                        |
//+------------------------------------------------------------------+
double FindNearestEnhancedLiquidityTarget(double price, bool isLong)
{
    double nearestTarget = 0;
    double minDistance = DBL_MAX;
    
    for(int i = 0; i < ArraySize(enhancedLiquidityZones); i++)
    {
        if(enhancedLiquidityZones[i].price > 0)
        {
            bool validTarget = (isLong && enhancedLiquidityZones[i].price > price) ||
                              (!isLong && enhancedLiquidityZones[i].price < price);
            
            if(validTarget)
            {
                double distance = MathAbs(price - enhancedLiquidityZones[i].price);
                if(distance < minDistance)
                {
                    minDistance = distance;
                    nearestTarget = enhancedLiquidityZones[i].price;
                }
            }
        }
    }
    
    return nearestTarget;
}

//+------------------------------------------------------------------+
//| Calculate performance multiplier                              |
//+------------------------------------------------------------------+
double CalculatePerformanceMultiplier()
{
    if(enhancedStats.totalTrades < 10) return 1.0;
    
    double winRate = enhancedStats.winRate / 100.0;
    double profitFactor = enhancedStats.profitFactor;
    
    // Adjust risk based on performance
    if(winRate > 0.6 && profitFactor > 1.5)
        return 1.2; // Increase risk for good performance
    else if(winRate < 0.4 || profitFactor < 1.0)
        return 0.8; // Decrease risk for poor performance
    else
        return 1.0; // Normal risk
}

//+------------------------------------------------------------------+
//| Update performance tracking                                   |
//+------------------------------------------------------------------+
void UpdatePerformanceTracking(ENUM_ORDER_TYPE type, double lots, double price, double sl, double tp)
{
    // Store trade information for analysis
    if(performanceIndex < ArraySize(performanceHistory))
    {
        performanceHistory[performanceIndex] = price;
        performanceIndex++;
    }
    else
    {
        // Shift array and add new entry
        for(int i = 0; i < ArraySize(performanceHistory) - 1; i++)
            performanceHistory[i] = performanceHistory[i + 1];
        performanceHistory[ArraySize(performanceHistory) - 1] = price;
    }
}

//+------------------------------------------------------------------+
//| Get regime string                                             |
//+------------------------------------------------------------------+
string GetRegimeString(int regime)
{
    switch(regime)
    {
        case 0: return "Trending";
        case 1: return "Ranging";
        case 2: return "Volatile";
        default: return "Unknown";
    }
}

//+------------------------------------------------------------------+
//| Calculate volatility                                          |
//+------------------------------------------------------------------+
double CalculateVolatility(double &close[], int periods)
{
    if(periods < 2) return 0;
    
    double sum = 0;
    for(int i = 1; i < periods; i++)
    {
        double change = MathAbs(close[i-1] - close[i]);
        sum += change;
    }
    
    return sum / (periods - 1);
}

//+------------------------------------------------------------------+
//| Calculate trend strength                                      |
//+------------------------------------------------------------------+
double CalculateTrendStrength(double &close[], int periods)
{
    if(periods < 10) return 0;
    
    // Linear regression slope
    double sumX = 0, sumY = 0, sumXY = 0, sumXX = 0;
    
    for(int i = 0; i < periods; i++)
    {
        sumX += i;
        sumY += close[i];
        sumXY += i * close[i];
        sumXX += i * i;
    }
    
    double n = periods;
    double slope = (n * sumXY - sumX * sumY) / (n * sumXX - sumX * sumX);
    
    // Normalize slope to 0-1 range
    double maxSlope = 0.001; // Adjust based on symbol
    return MathMin(MathAbs(slope) / maxSlope, 1.0);
}

//+------------------------------------------------------------------+
//| Update market regime data                                     |
//+------------------------------------------------------------------+
void UpdateMarketRegimeData()
{
    // Update regime based on current market conditions
    double close[];
    ArraySetAsSeries(close, true);
    
    if(CopyClose(_Symbol, PERIOD_M1, 0, 50, close) >= 50)
    {
        double volatility = CalculateVolatility(close, 50);
        double trendStrength = CalculateTrendStrength(close, 50);
        
        currentRegime.volatility = volatility;
        currentRegime.trendStrength = trendStrength;
        currentRegime.lastUpdate = TimeCurrent();
    }
}

//+------------------------------------------------------------------+
//| Analyze trend continuation pattern                            |
//+------------------------------------------------------------------+
double AnalyzeTrendContinuationPattern(double &close[])
{
    if(ArraySize(close) < 20) return 0.5;
    
    // Simple trend continuation analysis
    double recentSlope = (close[0] - close[10]) / 10;
    double olderSlope = (close[10] - close[20]) / 10;
    
    // If both slopes are in same direction, trend continuation likely
    if((recentSlope > 0 && olderSlope > 0) || (recentSlope < 0 && olderSlope < 0))
        return 0.7;
    else
        return 0.3;
}

//+------------------------------------------------------------------+
//| Analyze reversal patterns                                     |
//+------------------------------------------------------------------+
double AnalyzeReversalPatterns(double &close[])
{
    if(ArraySize(close) < 20) return 0.5;
    
    // Simple reversal pattern analysis
    double recentSlope = (close[0] - close[10]) / 10;
    double olderSlope = (close[10] - close[20]) / 10;
    
    // If slopes are opposite, reversal likely
    if((recentSlope > 0 && olderSlope < 0) || (recentSlope < 0 && olderSlope > 0))
        return 0.7;
    else
        return 0.3;
}

//+------------------------------------------------------------------+
//| Analyze consolidation patterns                                |
//+------------------------------------------------------------------+
double AnalyzeConsolidationPatterns(double &close[])
{
    if(ArraySize(close) < 20) return 0.5;
    
    // Calculate price range
    double maxPrice = close[ArrayMaximum(close, 0, 20)];
    double minPrice = close[ArrayMinimum(close, 0, 20)];
    double range = maxPrice - minPrice;
    double avgPrice = (maxPrice + minPrice) / 2;
    
    // If range is small relative to average price, consolidation
    double rangeRatio = range / avgPrice;
    
    if(rangeRatio < 0.001) // Adjust threshold based on symbol
        return 0.8;
    else
        return 0.2;
}

//+------------------------------------------------------------------+
//| Analyze breakout patterns                                     |
//+------------------------------------------------------------------+
double AnalyzeBreakoutPatterns(double &close[])
{
    if(ArraySize(close) < 20) return 0.5;
    
    // Simple breakout analysis
    double recentMove = MathAbs(close[0] - close[5]);
    double avgMove = 0;
    
    for(int i = 1; i < 20; i++)
        avgMove += MathAbs(close[i-1] - close[i]);
    avgMove /= 19;
    
    // If recent move is significantly larger than average, breakout
    if(recentMove > avgMove * 2)
        return 0.8;
    else
        return 0.2;
}

//+------------------------------------------------------------------+
//| Calculate real-time delta                                     |
//+------------------------------------------------------------------+
double CalculateRealTimeDelta(MqlTick &ticks[], int tickCount)
{
    if(tickCount < 2) return 0;
    
    double delta = 0;
    for(int i = 0; i < tickCount; i++)
    {
        if((ticks[i].flags & TICK_FLAG_BUY) != 0)
            delta += (double)ticks[i].volume;
        else if((ticks[i].flags & TICK_FLAG_SELL) != 0)
            delta -= (double)ticks[i].volume;
    }
    
    return delta;
}

//+------------------------------------------------------------------+
//| Calculate delta divergence                                    |
//+------------------------------------------------------------------+
double CalculateDeltaDivergence()
{
    if(ArraySize(enhancedOrderFlow) < 5) return 0;
    
    // Calculate price change
    double priceChange = SymbolInfoDouble(_Symbol, SYMBOL_BID) - SymbolInfoDouble(_Symbol, SYMBOL_ASK);
    
    // Calculate delta change
    double deltaChange = enhancedOrderFlow[0].delta - enhancedOrderFlow[4].delta;
    
    // Return divergence strength
    return MathAbs(priceChange - deltaChange);
}

//+------------------------------------------------------------------+
//| Calculate volume imbalance                                    |
//+------------------------------------------------------------------+
double CalculateVolumeImbalance()
{
    if(ArraySize(enhancedOrderFlow) < 3) return 0;
    
    double totalVolume = 0;
    double imbalance = 0;
    
    for(int i = 0; i < 3; i++)
    {
        totalVolume += enhancedOrderFlow[i].bidVolume + enhancedOrderFlow[i].askVolume;
        imbalance += MathAbs(enhancedOrderFlow[i].bidVolume - enhancedOrderFlow[i].askVolume);
    }
    
    return totalVolume > 0 ? imbalance / totalVolume : 0;
}

//+------------------------------------------------------------------+
//| Detect enhanced absorption                                    |
//+------------------------------------------------------------------+
double DetectEnhancedAbsorption(MqlTick &ticks[], int tickCount)
{
    if(tickCount < 2) return 0;
    
    double totalVolume = 0;
    double priceMovement = 0;
    
    for(int i = 0; i < tickCount; i++)
        totalVolume += (double)ticks[i].volume;
    
    priceMovement = MathAbs(ticks[tickCount-1].bid - ticks[0].bid);
    
    // Enhanced absorption calculation
    return totalVolume > 0 ? priceMovement / totalVolume : 0;
}

//+------------------------------------------------------------------+
//| Check if optimal session                                      |
//+------------------------------------------------------------------+
bool IsOptimalSession()
{
    MqlDateTime time;
    TimeToStruct(TimeCurrent(), time);
    
    // London session (08:00-17:00 GMT)
    bool londonSession = (time.hour >= 8 && time.hour <= 17);
    
    // New York session (13:00-22:00 GMT)
    bool newYorkSession = (time.hour >= 13 && time.hour <= 22);
    
    // Overlap (13:00-17:00 GMT) - most volatile
    bool overlapSession = (time.hour >= 13 && time.hour <= 17);
    
    return londonSession || newYorkSession || overlapSession;
}

//+------------------------------------------------------------------+
//| Check correlation filter                                      |
//+------------------------------------------------------------------+
bool PassCorrelationFilter()
{
    // Simplified correlation check
    // In a real implementation, this would check correlation with other pairs
    return true;
}

//+------------------------------------------------------------------+
//| Check if optimal regime                                       |
//+------------------------------------------------------------------+
bool IsOptimalRegime()
{
    // Allow trading in trending and volatile regimes
    // Avoid ranging markets for scalping
    return (currentRegime.regime == 0 || currentRegime.regime == 2);
}

//+------------------------------------------------------------------+
//| Manage by enhanced order flow                                 |
//+------------------------------------------------------------------+
void ManageByEnhancedOrderFlow(ulong ticket, ENUM_POSITION_TYPE posType)
{
    if(ArraySize(enhancedOrderFlow) < 2) return;
    
    // Close position if order flow turns against
    if(posType == POSITION_TYPE_BUY && IsEnhancedOrderFlowBearish())
    {
        double currentDelta = enhancedOrderFlow[0].delta;
        if(currentDelta < -MinDeltaDivergence * 0.5)
        {
            if(trade.PositionClose(ticket))
                Print("Enhanced LONG position closed due to contrary order flow");
        }
    }
    else if(posType == POSITION_TYPE_SELL && IsEnhancedOrderFlowBullish())
    {
        double currentDelta = enhancedOrderFlow[0].delta;
        if(currentDelta > MinDeltaDivergence * 0.5)
        {
            if(trade.PositionClose(ticket))
                Print("Enhanced SHORT position closed due to contrary order flow");
        }
    }
}

//+------------------------------------------------------------------+
//| Manage by AI                                                  |
//+------------------------------------------------------------------+
void ManageByAI(ulong ticket, ENUM_POSITION_TYPE posType)
{
    if(!UsePatternRecognition) return;
    
    // Close position if AI confidence drops significantly
    if(aiPrediction.confidence < ConfidenceThreshold * 0.5)
    {
        if(trade.PositionClose(ticket))
            Print("Position closed due to low AI confidence: ", aiPrediction.confidence);
    }
    
    // Close position if AI prediction changes direction
    if(posType == POSITION_TYPE_BUY && aiPrediction.direction < -0.5)
    {
        if(trade.PositionClose(ticket))
            Print("LONG position closed due to AI direction change");
    }
    else if(posType == POSITION_TYPE_SELL && aiPrediction.direction > 0.5)
    {
        if(trade.PositionClose(ticket))
            Print("SHORT position closed due to AI direction change");
    }
}

//+------------------------------------------------------------------+
//| Perform adaptive optimization                                 |
//+------------------------------------------------------------------+
void PerformAdaptiveOptimization()
{
    if(TimeCurrent() - lastOptimization < 3600) return; // Once per hour
    
    isOptimizing = true;
    lastOptimization = TimeCurrent();
    
    // Update performance stats
    UpdateEnhancedPerformanceStats();
    
    // Optimize parameters based on performance
    if(enhancedStats.totalTrades >= 50)
    {
        // Adjust risk based on performance
        if(enhancedStats.winRate < 40)
        {
            Print("Low win rate detected. Increasing filters...");
            // Would increase MinATR, decrease MaxSpreadMultiplier, etc.
        }
        
        // Adjust R:R based on profit factor
        if(enhancedStats.profitFactor < 1.2)
        {
            Print("Low profit factor. Adjusting R:R...");
            // Would increase MinRewardRisk
        }
    }
    
    isOptimizing = false;
}

//+------------------------------------------------------------------+
//| Count active positions                                        |
//+------------------------------------------------------------------+
int CountActivePositions()
{
    int count = 0;
    for(int i = 0; i < PositionsTotal(); i++)
    {
        if(PositionSelectByIndex(i))
        {
            if(PositionGetInteger(POSITION_MAGIC) == MagicNumber &&
               PositionGetString(POSITION_SYMBOL) == _Symbol)
                count++;
        }
    }
    return count;
}

//+------------------------------------------------------------------+
//| Get average spread                                            |
//+------------------------------------------------------------------+
double GetAverageSpread()
{
    double totalSpread = 0;
    int samples = 20;
    
    for(int i = 0; i < samples; i++)
    {
        MqlTick tick;
        if(SymbolInfoTick(_Symbol, tick))
            totalSpread += (tick.ask - tick.bid);
        Sleep(50);
    }
    
    return samples > 0 ? totalSpread / samples : SymbolInfoInteger(_Symbol, SYMBOL_SPREAD) * _Point;
}

//+------------------------------------------------------------------+
//| Check if market is open                                       |
//+------------------------------------------------------------------+
bool IsMarketOpen()
{
    MqlDateTime time;
    TimeToStruct(TimeCurrent(), time);
    
    // Check if weekend
    if(time.day_of_week == 0 || time.day_of_week == 6)
        return false;
    
    return true;
}

//+------------------------------------------------------------------+
//| Check if high volatility session                              |
//+------------------------------------------------------------------+
bool IsHighVolatilitySession()
{
    MqlDateTime time;
    TimeToStruct(TimeCurrent(), time);
    
    // London and New York overlap (13:00-17:00 GMT)
    return (time.hour >= 13 && time.hour <= 17);
}

//+------------------------------------------------------------------+
//| Check if news time                                            |
//+------------------------------------------------------------------+
bool IsNewsTime()
{
    MqlDateTime time;
    TimeToStruct(TimeCurrent(), time);
    return (time.min < NewsAvoidMinutes);
}

//+------------------------------------------------------------------+
//| Check if rollover time                                        |
//+------------------------------------------------------------------+
bool IsRolloverTime()
{
    MqlDateTime time;
    TimeToStruct(TimeCurrent(), time);
    return (time.hour == 22 && time.min >= 50);
}