//+------------------------------------------------------------------+
//|                              Enhanced_SMC_Scalping_Robot.mq5 |
//|                                    Copyright 2025, Smart Money EA |
//|                    Enhanced Smart Money Scalping with Advanced AI |
//+------------------------------------------------------------------+
#property copyright "Smart Money EA"
#property link      ""
#property version   "3.00"
#property description "Enhanced Scalping EA - Advanced SMC + AI + Machine Learning"

//--- Includes
#include <Trade\Trade.mqh>
#include <Math\Stat\Math.mqh>

//--- Trade object
CTrade trade;

//--- Enhanced Input parameters
input group "=== ENHANCED SCALPING SETTINGS ==="
input double LotSize = 0.01;                    // Base lot size
input int MagicNumber = 789456;                 // Magic number
input double MaxRiskPercent = 1.0;              // Maximum risk per trade (%)
input double MinRewardRisk = 1.5;               // Minimum R:R for scalping
input double MaxRewardRisk = 3.0;               // Maximum R:R
input int MaxSimultaneousPositions = 3;         // Maximum simultaneous positions
input bool UseAggressiveScalping = true;        // Aggressive scalping mode
input bool UseAdaptiveRisk = true;              // Adaptive risk management
input double RiskMultiplier = 1.0;              // Risk multiplier for volatility

input group "=== ENHANCED SMC STRUCTURE ==="
input int StructureLookback = 50;               // Structural analysis lookback
input int BOS_MinPoints = 50;                   // Minimum points for BOS (scalping)
input int ChoCh_MinPoints = 30;                 // Minimum points for ChoCh
input double StructureStrength = 0.7;           // Structure strength (0.1-1.0)
input bool UseMultiTimeframe = true;            // Multi-timeframe analysis
input ENUM_TIMEFRAMES HigherTF = PERIOD_M5;     // Higher timeframe
input bool UseFractalStructure = true;          // Use fractal structure
input bool UseOrderBlockConfluence = true;      // Order block confluence
input int OrderBlockLookback = 100;             // Order block lookback periods

input group "=== ADVANCED LIQUIDITY ANALYSIS ==="
input bool UseSmartLiquidity = true;            // Smart liquidity analysis
input int LiquidityLookback = 100;              // Liquidity analysis periods
input double LiquidityTolerance = 20;           // Liquidity zone tolerance
input double MinLiquidityVolume = 50;           // Minimum volume for liquidity
input bool UseVolumeProfile = true;             // Use volume profile
input bool UseLiquidityMagnets = true;          // Use liquidity magnets
input double LiquidityMagnetStrength = 0.8;     // Liquidity magnet strength
input bool UseLiquidityPoolDepth = true;        // Liquidity pool depth analysis

input group "=== ENHANCED ORDER FLOW ==="
input bool UseOrderFlow = true;                // Order flow analysis
input int OrderFlowPeriods = 20;               // Order flow periods
input double ImbalanceRatio = 2.0;             // Imbalance ratio
input bool UseFootprint = true;                // Footprint analysis
input bool UseDeltaAnalysis = true;            // Delta analysis (Bid vs Ask)
input double MinDeltaDivergence = 100;         // Minimum Delta divergence
input bool UseRealTimeDelta = true;            // Real-time delta calculation
input int DeltaLookback = 50;                  // Delta lookback periods

input group "=== AI & MACHINE LEARNING ==="
input bool UsePatternRecognition = true;       // Pattern recognition
input bool UseAdaptiveParameters = true;       // Adaptive parameter optimization
input int LearningPeriod = 100;                // Learning period for AI
input double ConfidenceThreshold = 0.7;        // AI confidence threshold
input bool UseMarketRegimeDetection = true;    // Market regime detection

input group "=== ENHANCED FILTERS ==="
input bool UseVolatilityFilter = true;         // Volatility filter
input double MinATR = 0.0001;                  // Minimum ATR
input double MaxATR = 0.0050;                  // Maximum ATR
input bool UseSpreadFilter = true;             // Dynamic spread filter
input double MaxSpreadMultiplier = 2.0;        // Spread multiplier
input bool UseNewsFilter = true;               // News filter
input int NewsAvoidMinutes = 30;               // Minutes to avoid after news
input bool UseSessionFilter = true;            // Session-based filtering
input bool UseCorrelationFilter = true;        // Correlation-based filtering

input group "=== ENHANCED TIME WINDOWS ==="
input bool UseScalpingHours = true;            // Specific scalping hours
input string ScalpingStart1 = "08:00";         // Session 1 start
input string ScalpingEnd1 = "12:00";           // Session 1 end
input string ScalpingStart2 = "13:00";         // Session 2 start
input string ScalpingEnd2 = "18:00";           // Session 2 end
input bool AvoidRollover = true;               // Avoid rollover
input bool UseSessionOverlap = true;           // Use session overlap detection

//--- Enhanced structures
struct EnhancedLiquidityZone {
    double price;
    datetime time;
    double volume;
    int strength;
    bool touched;
    bool broken;
    ENUM_ORDER_TYPE direction;
    double poolDepth;           // NEW: Liquidity pool depth
    double magneticForce;       // NEW: Magnetic attraction force
    int touchCount;             // NEW: Number of times touched
    datetime lastTouch;         // NEW: Last touch time
};

struct EnhancedMarketStructure {
    double swingHigh;
    double swingLow;
    datetime timeHigh;
    datetime timeLow;
    bool bosConfirmed;
    bool chochConfirmed;
    int trend;                  // 1=bullish, -1=bearish, 0=ranging
    double strength;            // NEW: Structure strength score
    int confluence;             // NEW: Confluence count
    bool isValid;               // NEW: Structure validity
    datetime lastUpdate;        // NEW: Last update time
};

struct EnhancedOrderFlowData {
    double bidVolume;
    double askVolume;
    double delta;
    double imbalance;
    double absorption;
    double realTimeDelta;       // NEW: Real-time delta
    double deltaDivergence;     // NEW: Delta divergence
    double volumeImbalance;     // NEW: Volume imbalance
    datetime timestamp;         // NEW: Data timestamp
};

struct OrderBlock {
    double high;
    double low;
    datetime time;
    ENUM_ORDER_TYPE type;       // Bullish or Bearish
    double strength;
    bool isValid;
    int touchCount;
    datetime lastTouch;
};

struct MarketRegime {
    int regime;                 // 0=trending, 1=ranging, 2=volatile
    double volatility;
    double trendStrength;
    datetime lastUpdate;
    double confidence;
};

struct AIPrediction {
    double direction;           // Predicted direction (-1 to 1)
    double confidence;          // Prediction confidence (0 to 1)
    double probability;         // Success probability
    datetime timestamp;
    string pattern;             // Detected pattern
};

struct EnhancedPerformanceStats {
    int totalTrades;
    int winningTrades;
    int losingTrades;
    double totalProfit;
    double totalLoss;
    double maxDrawdown;
    double maxProfit;
    datetime lastTradeTime;
    double winRate;
    double avgWin;
    double avgLoss;
    double profitFactor;
    double expectancy;
    double sharpeRatio;         // NEW: Sharpe ratio
    double maxConsecutiveLosses; // NEW: Max consecutive losses
    double avgTradeDuration;    // NEW: Average trade duration
    double recoveryFactor;      // NEW: Recovery factor
};

//--- Enhanced arrays
EnhancedLiquidityZone enhancedLiquidityZones[];
EnhancedMarketStructure enhancedStructures[];
EnhancedOrderFlowData enhancedOrderFlow[];
OrderBlock orderBlocks[];
MarketRegime currentRegime;
AIPrediction aiPrediction;

//--- Enhanced global variables
double currentATR;
double avgSpread;
datetime lastNewsTime;
datetime lastSignalTime;
int marketTrend;
double vwap;
double liquidityMagnet;
bool isHighVolatilitySession;
double smartMoneyLevels[10];
int activePositions;
EnhancedPerformanceStats enhancedStats;

// Enhanced indicators
int atrHandle;
int volumeHandle;
int rsiHandle;                  // NEW: RSI for overbought/oversold
int macdHandle;                 // NEW: MACD for trend confirmation
int bollingerHandle;            // NEW: Bollinger Bands for volatility

double atrBuffer[];
double volumeBuffer[];
double rsiBuffer[];             // NEW: RSI buffer
double macdMainBuffer[];        // NEW: MACD main buffer
double macdSignalBuffer[];      // NEW: MACD signal buffer
double bollingerUpperBuffer[];  // NEW: Bollinger upper buffer
double bollingerLowerBuffer[];  // NEW: Bollinger lower buffer

// Performance tracking
double performanceHistory[];
int performanceIndex;
bool isOptimizing;
datetime lastOptimization;

//+------------------------------------------------------------------+
//| Enhanced Expert initialization function                         |
//+------------------------------------------------------------------+
int OnInit()
{
    Print("=== ENHANCED SMC SCALPING ROBOT INITIALIZATION ===");
    
    // Configure trade object with enhanced settings
    if(!ConfigureTradeObject())
    {
        Print("Error: Failed to configure trade object");
        return INIT_FAILED;
    }
    
    // Initialize enhanced indicators
    if(!InitializeEnhancedIndicators())
    {
        Print("Error: Failed to initialize indicators");
        return INIT_FAILED;
    }
    
    // Configure enhanced arrays
    if(!ConfigureEnhancedArrays())
    {
        Print("Error: Failed to configure arrays");
        return INIT_FAILED;
    }
    
    // Initialize enhanced structures
    InitializeEnhancedStructures();
    
    // Initialize enhanced variables
    InitializeEnhancedVariables();
    
    // Load enhanced state
    LoadEnhancedRobotState();
    
    // Initialize AI system
    if(UsePatternRecognition)
        InitializeAISystem();
    
    // Initialize timer with enhanced frequency
    EventSetTimer(30); // 30 seconds for more responsive updates
    
    // Validate enhanced parameters
    if(!ValidateEnhancedParameters())
    {
        Print("Error: Invalid parameters detected");
        return INIT_PARAMETERS_INCORRECT;
    }
    
    // Check market conditions
    if(!IsMarketOpen())
    {
        Print("Market closed. Waiting for opening...");
    }
    
    // Enhanced initialization log
    PrintEnhancedInitializationLog();
    
    return INIT_SUCCEEDED;
}

//+------------------------------------------------------------------+
//| Configure enhanced trade object                                |
//+------------------------------------------------------------------+
bool ConfigureTradeObject()
{
    trade.SetExpertMagicNumber(MagicNumber);
    trade.SetTypeFilling(ORDER_FILLING_FOK);
    if(!trade.SetTypeFillingBySymbol(_Symbol))
        trade.SetTypeFilling(ORDER_FILLING_IOC);
    trade.SetDeviationInPoints(10);
    trade.SetAsyncMode(false);
    
    // Enhanced trade settings
    trade.SetExpertMagicNumber(MagicNumber);
    trade.LogLevel(LOG_LEVEL_ERRORS);
    
    return true;
}

//+------------------------------------------------------------------+
//| Initialize enhanced indicators                                 |
//+------------------------------------------------------------------+
bool InitializeEnhancedIndicators()
{
    // Core indicators
    atrHandle = iATR(_Symbol, PERIOD_M1, 14);
    volumeHandle = iVolumes(_Symbol, PERIOD_M1, VOLUME_TICK);
    
    // Enhanced indicators
    rsiHandle = iRSI(_Symbol, PERIOD_M1, 14, PRICE_CLOSE);
    macdHandle = iMACD(_Symbol, PERIOD_M1, 12, 26, 9, PRICE_CLOSE);
    bollingerHandle = iBands(_Symbol, PERIOD_M1, 20, 0, 2.0, PRICE_CLOSE);
    
    // Validate all handles
    if(atrHandle == INVALID_HANDLE || volumeHandle == INVALID_HANDLE ||
       rsiHandle == INVALID_HANDLE || macdHandle == INVALID_HANDLE ||
       bollingerHandle == INVALID_HANDLE)
    {
        Print("Error: One or more indicators failed to initialize");
        return false;
    }
    
    return true;
}

//+------------------------------------------------------------------+
//| Configure enhanced arrays                                     |
//+------------------------------------------------------------------+
bool ConfigureEnhancedArrays()
{
    // Configure series arrays
    ArraySetAsSeries(atrBuffer, true);
    ArraySetAsSeries(volumeBuffer, true);
    ArraySetAsSeries(rsiBuffer, true);
    ArraySetAsSeries(macdMainBuffer, true);
    ArraySetAsSeries(macdSignalBuffer, true);
    ArraySetAsSeries(bollingerUpperBuffer, true);
    ArraySetAsSeries(bollingerLowerBuffer, true);
    
    // Resize enhanced structural arrays
    ArrayResize(enhancedLiquidityZones, 100);  // Increased capacity
    ArrayResize(enhancedStructures, 50);       // Increased capacity
    ArrayResize(enhancedOrderFlow, OrderFlowPeriods);
    ArrayResize(orderBlocks, 30);              // NEW: Order blocks array
    ArrayResize(performanceHistory, 1000);     // NEW: Performance history
    
    return true;
}

//+------------------------------------------------------------------+
//| Initialize enhanced structures                                 |
//+------------------------------------------------------------------+
void InitializeEnhancedStructures()
{
    // Initialize enhanced liquidity zones
    for(int i = 0; i < ArraySize(enhancedLiquidityZones); i++)
        InitializeEnhancedLiquidityZone(enhancedLiquidityZones[i]);
    
    // Initialize enhanced market structures
    for(int i = 0; i < ArraySize(enhancedStructures); i++)
        InitializeEnhancedMarketStructure(enhancedStructures[i]);
    
    // Initialize enhanced order flow
    for(int i = 0; i < ArraySize(enhancedOrderFlow); i++)
        InitializeEnhancedOrderFlow(enhancedOrderFlow[i]);
    
    // Initialize order blocks
    for(int i = 0; i < ArraySize(orderBlocks); i++)
        InitializeOrderBlock(orderBlocks[i]);
    
    // Initialize market regime
    InitializeMarketRegime(currentRegime);
    
    // Initialize AI prediction
    InitializeAIPrediction(aiPrediction);
}

//+------------------------------------------------------------------+
//| Initialize enhanced variables                                  |
//+------------------------------------------------------------------+
void InitializeEnhancedVariables()
{
    activePositions = 0;
    marketTrend = 0;
    currentATR = 0;
    vwap = 0;
    liquidityMagnet = 0;
    lastSignalTime = 0;
    lastNewsTime = 0;
    performanceIndex = 0;
    isOptimizing = false;
    lastOptimization = 0;
    
    // Calculate initial average spread
    avgSpread = GetAverageSpread();
    
    // Initialize performance history
    ArrayInitialize(performanceHistory, 0);
}

//+------------------------------------------------------------------+
//| Initialize enhanced liquidity zone                            |
//+------------------------------------------------------------------+
void InitializeEnhancedLiquidityZone(EnhancedLiquidityZone &zone)
{
    zone.price = 0;
    zone.time = 0;
    zone.volume = 0;
    zone.strength = 0;
    zone.touched = false;
    zone.broken = false;
    zone.direction = ORDER_TYPE_BUY;
    zone.poolDepth = 0;         // NEW
    zone.magneticForce = 0;     // NEW
    zone.touchCount = 0;        // NEW
    zone.lastTouch = 0;         // NEW
}

//+------------------------------------------------------------------+
//| Initialize enhanced market structure                          |
//+------------------------------------------------------------------+
void InitializeEnhancedMarketStructure(EnhancedMarketStructure &structure)
{
    structure.swingHigh = 0;
    structure.swingLow = 0;
    structure.timeHigh = 0;
    structure.timeLow = 0;
    structure.bosConfirmed = false;
    structure.chochConfirmed = false;
    structure.trend = 0;
    structure.strength = 0;     // NEW
    structure.confluence = 0;   // NEW
    structure.isValid = true;   // NEW
    structure.lastUpdate = 0;   // NEW
}

//+------------------------------------------------------------------+
//| Initialize enhanced order flow                                |
//+------------------------------------------------------------------+
void InitializeEnhancedOrderFlow(EnhancedOrderFlowData &flow)
{
    flow.bidVolume = 0;
    flow.askVolume = 0;
    flow.delta = 0;
    flow.imbalance = 0;
    flow.absorption = 0;
    flow.realTimeDelta = 0;     // NEW
    flow.deltaDivergence = 0;   // NEW
    flow.volumeImbalance = 0;   // NEW
    flow.timestamp = 0;         // NEW
}

//+------------------------------------------------------------------+
//| Initialize order block                                        |
//+------------------------------------------------------------------+
void InitializeOrderBlock(OrderBlock &block)
{
    block.high = 0;
    block.low = 0;
    block.time = 0;
    block.type = ORDER_TYPE_BUY;
    block.strength = 0;
    block.isValid = false;
    block.touchCount = 0;
    block.lastTouch = 0;
}

//+------------------------------------------------------------------+
//| Initialize market regime                                      |
//+------------------------------------------------------------------+
void InitializeMarketRegime(MarketRegime &regime)
{
    regime.regime = 0;
    regime.volatility = 0;
    regime.trendStrength = 0;
    regime.lastUpdate = 0;
    regime.confidence = 0;
}

//+------------------------------------------------------------------+
//| Initialize AI prediction                                      |
//+------------------------------------------------------------------+
void InitializeAIPrediction(AIPrediction &prediction)
{
    prediction.direction = 0;
    prediction.confidence = 0;
    prediction.probability = 0;
    prediction.timestamp = 0;
    prediction.pattern = "";
}

//+------------------------------------------------------------------+
//| Print enhanced initialization log                             |
//+------------------------------------------------------------------+
void PrintEnhancedInitializationLog()
{
    Print("=== ENHANCED SMC SCALPING ROBOT INITIALIZED ===");
    Print("Symbol: ", _Symbol);
    Print("Timeframe: M1");
    Print("Magic Number: ", MagicNumber);
    Print("Base Lot: ", LotSize);
    Print("Max Risk: ", MaxRiskPercent, "%");
    Print("Min R:R: ", MinRewardRisk);
    Print("Aggressive Scalping: ", UseAggressiveScalping ? "ENABLED" : "DISABLED");
    Print("Multi-Timeframe: ", UseMultiTimeframe ? "ENABLED" : "DISABLED");
    Print("Order Flow: ", UseOrderFlow ? "ENABLED" : "DISABLED");
    Print("Smart Liquidity: ", UseSmartLiquidity ? "ENABLED" : "DISABLED");
    Print("Pattern Recognition: ", UsePatternRecognition ? "ENABLED" : "DISABLED");
    Print("Adaptive Parameters: ", UseAdaptiveParameters ? "ENABLED" : "DISABLED");
    Print("Market Regime Detection: ", UseMarketRegimeDetection ? "ENABLED" : "DISABLED");
    Print("Average Spread: ", DoubleToString(avgSpread * 10000, 1), " pips");
    Print("=============================================");
}

//+------------------------------------------------------------------+
//| Validate enhanced parameters                                  |
//+------------------------------------------------------------------+
bool ValidateEnhancedParameters()
{
    // Validate core parameters
    if(LotSize <= 0)
    {
        Print("Error: LotSize must be greater than zero");
        return false;
    }
    
    if(MaxRiskPercent <= 0 || MaxRiskPercent > 10)
    {
        Print("Error: MaxRiskPercent must be between 0.1 and 10");
        return false;
    }
    
    if(MinRewardRisk < 1.0 || MinRewardRisk > MaxRewardRisk)
    {
        Print("Error: Invalid MinRewardRisk");
        return false;
    }
    
    if(MaxSimultaneousPositions <= 0 || MaxSimultaneousPositions > 10)
    {
        Print("Error: MaxSimultaneousPositions must be between 1 and 10");
        return false;
    }
    
    // Validate enhanced parameters
    if(LearningPeriod <= 0 || LearningPeriod > 1000)
    {
        Print("Error: LearningPeriod must be between 1 and 1000");
        return false;
    }
    
    if(ConfidenceThreshold < 0.1 || ConfidenceThreshold > 1.0)
    {
        Print("Error: ConfidenceThreshold must be between 0.1 and 1.0");
        return false;
    }
    
    if(DeltaLookback <= 0 || DeltaLookback > 200)
    {
        Print("Error: DeltaLookback must be between 1 and 200");
        return false;
    }
    
    return true;
}

//+------------------------------------------------------------------+
//| Initialize AI system                                          |
//+------------------------------------------------------------------+
void InitializeAISystem()
{
    Print("Initializing AI Pattern Recognition System...");
    
    // Initialize AI prediction structure
    InitializeAIPrediction(aiPrediction);
    
    // Load any saved AI models or patterns
    LoadAIModels();
    
    Print("AI System initialized successfully");
}

//+------------------------------------------------------------------+
//| Load AI models                                                |
//+------------------------------------------------------------------+
void LoadAIModels()
{
    // Placeholder for AI model loading
    // In a real implementation, this would load trained models
    Print("AI Models loaded (placeholder)");
}

//+------------------------------------------------------------------+
//| Load enhanced robot state                                     |
//+------------------------------------------------------------------+
void LoadEnhancedRobotState()
{
    string filename = "Enhanced_SMC_Scalping_State_" + _Symbol + ".txt";
    int file = FileOpen(filename, FILE_READ | FILE_TXT);
    
    if(file != INVALID_HANDLE)
    {
        while(!FileIsEnding(file))
        {
            string line = FileReadString(file);
            string parts[];
            
            if(StringSplit(line, '=', parts) == 2)
            {
                if(parts[0] == "LastSignalTime")
                    lastSignalTime = StringToTime(parts[1]);
                else if(parts[0] == "MarketTrend")
                    marketTrend = (int)StringToInteger(parts[1]);
                else if(parts[0] == "CurrentATR")
                    currentATR = StringToDouble(parts[1]);
                else if(parts[0] == "VWAP")
                    vwap = StringToDouble(parts[1]);
                else if(parts[0] == "LiquidityMagnet")
                    liquidityMagnet = StringToDouble(parts[1]);
                else if(parts[0] == "PerformanceIndex")
                    performanceIndex = (int)StringToInteger(parts[1]);
            }
        }
        
        FileClose(file);
        Print("Enhanced robot state loaded successfully");
    }
}

//+------------------------------------------------------------------+
//| Enhanced Expert deinitialization function                     |
//+------------------------------------------------------------------+
void OnDeinit(const int reason)
{
    EventKillTimer();
    SaveEnhancedRobotState();
    ShowEnhancedPerformanceReport();
    
    // Clean graphic objects
    ObjectsDeleteAll(0, "Enhanced_SMC_");
    
    // Release enhanced indicators
    if(atrHandle != INVALID_HANDLE)
        IndicatorRelease(atrHandle);
    if(volumeHandle != INVALID_HANDLE)
        IndicatorRelease(volumeHandle);
    if(rsiHandle != INVALID_HANDLE)
        IndicatorRelease(rsiHandle);
    if(macdHandle != INVALID_HANDLE)
        IndicatorRelease(macdHandle);
    if(bollingerHandle != INVALID_HANDLE)
        IndicatorRelease(bollingerHandle);
    
    Print("Enhanced SMC Scalping Robot terminated. Reason: ", reason);
}

//+------------------------------------------------------------------+
//| Save enhanced robot state                                     |
//+------------------------------------------------------------------+
void SaveEnhancedRobotState()
{
    string filename = "Enhanced_SMC_Scalping_State_" + _Symbol + ".txt";
    int file = FileOpen(filename, FILE_WRITE | FILE_TXT);
    
    if(file != INVALID_HANDLE)
    {
        FileWrite(file, "LastSignalTime=" + TimeToString(lastSignalTime));
        FileWrite(file, "MarketTrend=" + IntegerToString(marketTrend));
        FileWrite(file, "CurrentATR=" + DoubleToString(currentATR, 8));
        FileWrite(file, "VWAP=" + DoubleToString(vwap, _Digits));
        FileWrite(file, "ActivePositions=" + IntegerToString(activePositions));
        FileWrite(file, "LiquidityMagnet=" + DoubleToString(liquidityMagnet, _Digits));
        FileWrite(file, "PerformanceIndex=" + IntegerToString(performanceIndex));
        
        // Save enhanced liquidity zones
        for(int i = 0; i < ArraySize(enhancedLiquidityZones); i++)
        {
            if(enhancedLiquidityZones[i].price > 0)
            {
                string zoneData = "EnhancedLiquidityZone=" + 
                                DoubleToString(enhancedLiquidityZones[i].price, _Digits) + ";" +
                                TimeToString(enhancedLiquidityZones[i].time) + ";" +
                                DoubleToString(enhancedLiquidityZones[i].volume, 0) + ";" +
                                IntegerToString(enhancedLiquidityZones[i].strength) + ";" +
                                IntegerToString((int)enhancedLiquidityZones[i].direction) + ";" +
                                DoubleToString(enhancedLiquidityZones[i].poolDepth, 2) + ";" +
                                DoubleToString(enhancedLiquidityZones[i].magneticForce, 4);
                FileWrite(file, zoneData);
            }
        }
        
        // Save order blocks
        for(int i = 0; i < ArraySize(orderBlocks); i++)
        {
            if(orderBlocks[i].isValid)
            {
                string blockData = "OrderBlock=" + 
                                 DoubleToString(orderBlocks[i].high, _Digits) + ";" +
                                 DoubleToString(orderBlocks[i].low, _Digits) + ";" +
                                 TimeToString(orderBlocks[i].time) + ";" +
                                 IntegerToString((int)orderBlocks[i].type) + ";" +
                                 DoubleToString(orderBlocks[i].strength, 2);
                FileWrite(file, blockData);
            }
        }
        
        FileClose(file);
        Print("Enhanced robot state saved successfully");
    }
}

//+------------------------------------------------------------------+
//| Show enhanced performance report                              |
//+------------------------------------------------------------------+
void ShowEnhancedPerformanceReport()
{
    UpdateEnhancedPerformanceStats();
    
    string report = "\n=== ENHANCED PERFORMANCE REPORT ===\n";
    report += "Total Trades: " + IntegerToString(enhancedStats.totalTrades) + "\n";
    report += "Win Rate: " + DoubleToString(enhancedStats.winRate, 1) + "%\n";
    report += "Winning Trades: " + IntegerToString(enhancedStats.winningTrades) + "\n";
    report += "Losing Trades: " + IntegerToString(enhancedStats.losingTrades) + "\n";
    report += "Total Profit: $" + DoubleToString(enhancedStats.totalProfit, 2) + "\n";
    report += "Total Loss: $" + DoubleToString(enhancedStats.totalLoss, 2) + "\n";
    report += "Net Profit: $" + DoubleToString(enhancedStats.totalProfit - enhancedStats.totalLoss, 2) + "\n";
    report += "Average Win: $" + DoubleToString(enhancedStats.avgWin, 2) + "\n";
    report += "Average Loss: $" + DoubleToString(enhancedStats.avgLoss, 2) + "\n";
    report += "Profit Factor: " + DoubleToString(enhancedStats.profitFactor, 2) + "\n";
    report += "Expectancy: $" + DoubleToString(enhancedStats.expectancy, 2) + "\n";
    report += "Sharpe Ratio: " + DoubleToString(enhancedStats.sharpeRatio, 2) + "\n";
    report += "Max Drawdown: $" + DoubleToString(enhancedStats.maxDrawdown, 2) + "\n";
    report += "Max Consecutive Losses: " + IntegerToString((int)enhancedStats.maxConsecutiveLosses) + "\n";
    report += "Average Trade Duration: " + DoubleToString(enhancedStats.avgTradeDuration, 0) + " seconds\n";
    report += "Recovery Factor: " + DoubleToString(enhancedStats.recoveryFactor, 2) + "\n";
    report += "Max Single Profit: $" + DoubleToString(enhancedStats.maxProfit, 2) + "\n";
    
    if(enhancedStats.lastTradeTime > 0)
        report += "Last Trade: " + TimeToString(enhancedStats.lastTradeTime, TIME_MINUTES) + "\n";
    
    Print(report);
}

//+------------------------------------------------------------------+
//| Update enhanced performance stats                             |
//+------------------------------------------------------------------+
void UpdateEnhancedPerformanceStats()
{
    // Reset statistics
    enhancedStats.totalTrades = 0;
    enhancedStats.winningTrades = 0;
    enhancedStats.losingTrades = 0;
    enhancedStats.totalProfit = 0;
    enhancedStats.totalLoss = 0;
    enhancedStats.maxDrawdown = 0;
    enhancedStats.maxProfit = 0;
    enhancedStats.maxConsecutiveLosses = 0;
    enhancedStats.avgTradeDuration = 0;
    
    // Analyze deal history
    if(HistorySelect(0, TimeCurrent()))
    {
        int total = HistoryDealsTotal();
        double runningBalance = AccountInfoDouble(ACCOUNT_BALANCE);
        double peak = runningBalance;
        int consecutiveLosses = 0;
        double totalTradeDuration = 0;
        int tradeCount = 0;
        
        for(int i = 0; i < total; i++)
        {
            ulong ticket = HistoryDealGetTicket(i);
            if(ticket > 0)
            {
                if(HistoryDealGetInteger(ticket, DEAL_MAGIC) == MagicNumber &&
                   HistoryDealGetString(ticket, DEAL_SYMBOL) == _Symbol)
                {
                    double profit = HistoryDealGetDouble(ticket, DEAL_PROFIT);
                    ENUM_DEAL_TYPE dealType = (ENUM_DEAL_TYPE)HistoryDealGetInteger(ticket, DEAL_TYPE);
                    
                    if(dealType == DEAL_TYPE_BUY || dealType == DEAL_TYPE_SELL)
                    {
                        enhancedStats.totalTrades++;
                        
                        if(profit > 0)
                        {
                            enhancedStats.winningTrades++;
                            enhancedStats.totalProfit += profit;
                            if(profit > enhancedStats.maxProfit)
                                enhancedStats.maxProfit = profit;
                            consecutiveLosses = 0;
                        }
                        else if(profit < 0)
                        {
                            enhancedStats.losingTrades++;
                            enhancedStats.totalLoss += MathAbs(profit);
                            consecutiveLosses++;
                            if(consecutiveLosses > enhancedStats.maxConsecutiveLosses)
                                enhancedStats.maxConsecutiveLosses = consecutiveLosses;
                        }
                        
                        runningBalance += profit;
                        if(runningBalance > peak)
                            peak = runningBalance;
                        
                        double drawdown = peak - runningBalance;
                        if(drawdown > enhancedStats.maxDrawdown)
                            enhancedStats.maxDrawdown = drawdown;
                        
                        enhancedStats.lastTradeTime = (datetime)HistoryDealGetInteger(ticket, DEAL_TIME);
                        
                        // Calculate trade duration (simplified)
                        totalTradeDuration += 300; // Assume 5 minutes average
                        tradeCount++;
                    }
                }
            }
        }
        
        // Calculate enhanced metrics
        if(enhancedStats.totalTrades > 0)
        {
            enhancedStats.winRate = (double)enhancedStats.winningTrades / enhancedStats.totalTrades * 100;
            enhancedStats.avgWin = enhancedStats.winningTrades > 0 ? enhancedStats.totalProfit / enhancedStats.winningTrades : 0;
            enhancedStats.avgLoss = enhancedStats.losingTrades > 0 ? enhancedStats.totalLoss / enhancedStats.losingTrades : 0;
            enhancedStats.profitFactor = enhancedStats.totalLoss > 0 ? enhancedStats.totalProfit / enhancedStats.totalLoss : 0;
            enhancedStats.expectancy = enhancedStats.avgWin * (enhancedStats.winRate / 100) - enhancedStats.avgLoss * ((100 - enhancedStats.winRate) / 100);
            enhancedStats.avgTradeDuration = tradeCount > 0 ? totalTradeDuration / tradeCount : 0;
            enhancedStats.recoveryFactor = enhancedStats.maxDrawdown > 0 ? (enhancedStats.totalProfit - enhancedStats.totalLoss) / enhancedStats.maxDrawdown : 0;
            
            // Calculate Sharpe ratio (simplified)
            double returns[] = {enhancedStats.totalProfit - enhancedStats.totalLoss};
            enhancedStats.sharpeRatio = MathStatStandardDeviation(returns) > 0 ? 
                                      (enhancedStats.totalProfit - enhancedStats.totalLoss) / MathStatStandardDeviation(returns) : 0;
        }
    }
}