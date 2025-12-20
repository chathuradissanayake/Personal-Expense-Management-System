-- Main.hs
module Main where

import DataTypes
import Processing
import IOHandler
import Utils
import System.IO
import Control.Monad (when, unless)

-- ============================================================================
-- MAIN FUNCTION
-- ============================================================================

main :: IO ()
main = do
    putStrLn "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    putStrLn "     PERSONAL EXPENSE MANAGEMENT SYSTEM (Haskell FP)"
    putStrLn "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
    putStrLn ""
    
    -- Load data
    users <- loadUsers "data/synthetic_personal_finance_dataset.csv"
    
    if null users
        then putStrLn "No data loaded. Exiting..."
        else mainMenu users

-- ============================================================================
-- MENU SYSTEM
-- ============================================================================

mainMenu :: [User] -> IO ()
mainMenu users = do
    putStrLn "\n╔════════════════════════════════════════════════════════════╗"
    putStrLn "║                       MAIN MENU                            ║"
    putStrLn "╠════════════════════════════════════════════════════════════╣"
    putStrLn "║  1. View Dataset Statistics                                ║"
    putStrLn "║  2. Filter & Search Users                                  ║"
    putStrLn "║  3. Financial Analysis Reports                             ║"
    putStrLn "║  4. Loan Analysis                                          ║"
    putStrLn "║  5. User Recommendations                                   ║"
    putStrLn "║  6. Regional Comparison                                    ║"
    putStrLn "║  7. Risk Assessment                                        ║"
    putStrLn "║  8. Export Filtered Data                                   ║"
    putStrLn "║  9. Advanced Queries                                       ║"
    putStrLn "║  0. Exit                                                   ║"
    putStrLn "╚════════════════════════════════════════════════════════════╝"
    putStr "\nEnter your choice: "
    hFlush stdout
    
    choice <- getLine
    putStrLn ""
    
    case choice of
        "1" -> viewStatistics users >> mainMenu users
        "2" -> filterMenu users >> mainMenu users
        "3" -> financialAnalysisMenu users >> mainMenu users
        "4" -> loanAnalysisMenu users >> mainMenu users
        "5" -> recommendationMenu users >> mainMenu users
        "6" -> regionalComparisonMenu users >> mainMenu users
        "7" -> riskAssessmentMenu users >> mainMenu users
        "8" -> exportMenu users >> mainMenu users
        "9" -> advancedQueriesMenu users >> mainMenu users
        "0" -> putStrLn "Thank you for using the system. Goodbye!"
        _   -> do
            putStrLn "Invalid choice. Please try again."
            mainMenu users


-- ============================================================================
-- 1. VIEW DATASET STATISTICS
-- ============================================================================

viewStatistics :: [User] -> IO ()
viewStatistics users = do
    let summary = generateFinancialSummary users
    
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                    DATASET STATISTICS"
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn $ "Total Users:              " ++ show (totalUsers summary)
    putStrLn $ "Users with Loans:         " ++ show (usersWithLoans summary)
    putStrLn $ "Users without Loans:      " ++ show (totalUsers summary - usersWithLoans summary)
    putStrLn ""
    putStrLn "Financial Averages:"
    putStrLn $ "  Average Monthly Income:   " ++ formatCurrency (avgIncome summary)      -- Changed
    putStrLn $ "  Average Monthly Expenses: " ++ formatCurrency (avgExpenses summary)    -- Changed
    putStrLn $ "  Average Savings:          " ++ formatCurrency (avgSavings summary)     -- Changed
    putStrLn $ "  Average Credit Score:     " ++ show (round $ avgCreditScore summary)   -- Changed
    putStrLn ""
    putStrLn "Additional Metrics:"
    putStrLn $ "  Average DTI Ratio:        " ++ formatPercentage (averageDebtToIncomeRatio users)
    putStrLn $ "  Total Loan Amount:        " ++ formatCurrency (totalLoanAmount users)
    putStrLn $ "  Average Loan Amount:      " ++ formatCurrency (averageLoanAmount users)
    putStrLn "═══════════════════════════════════════════════════════════════"
    
    waitForEnter


-- ============================================================================
-- 2. FILTER & SEARCH USERS
-- ============================================================================

filterMenu :: [User] -> IO ()
filterMenu users = do
    putStrLn "╔════════════════════════════════════════════════════════════╗"
    putStrLn "║                   FILTER & SEARCH MENU                     ║"
    putStrLn "╠════════════════════════════════════════════════════════════╣"
    putStrLn "║  1. Filter by Income Range                                 ║"
    putStrLn "║  2. Filter by Age Range                                    ║"
    putStrLn "║  3. Filter by Region                                       ║"
    putStrLn "║  4. Filter by Loan Status                                  ║"
    putStrLn "║  5. Filter by Employment Status                            ║"
    putStrLn "║  6. Search by User ID                                      ║"
    putStrLn "║  7. Filter High Risk Users                                 ║"
    putStrLn "║  0. Back to Main Menu                                      ║"
    putStrLn "╚════════════════════════════════════════════════════════════╝"
    putStr "\nEnter your choice: "
    hFlush stdout
    
    choice <- getLine
    putStrLn ""
    
    case choice of
        "1" -> filterByIncomeRangeMenu users
        "2" -> filterByAgeRangeMenu users
        "3" -> filterByRegionMenu users
        "4" -> filterByLoanStatusMenu users
        "5" -> filterByEmploymentMenu users
        "6" -> searchByIdMenu users
        "7" -> filterHighRiskMenu users
        "0" -> return ()
        _   -> do
            putStrLn "Invalid choice."
            waitForEnter
            filterMenu users

filterByIncomeRangeMenu :: [User] -> IO ()
filterByIncomeRangeMenu users = do
    putStr "Enter minimum income: "
    hFlush stdout
    minIncome <- getLine
    putStr "Enter maximum income: "
    hFlush stdout
    maxIncome <- getLine
    
    let filtered = filterByIncomeRange (read minIncome) (read maxIncome) users
    putStrLn $ "\nFound " ++ show (length filtered) ++ " users"
    displayUsers filtered
    waitForEnter

filterByAgeRangeMenu :: [User] -> IO ()
filterByAgeRangeMenu users = do
    putStr "Enter minimum age: "
    hFlush stdout
    minAge <- getLine
    putStr "Enter maximum age: "
    hFlush stdout
    maxAge <- getLine
    
    let filtered = filterByAgeRange (read minAge) (read maxAge) users
    putStrLn $ "\nFound " ++ show (length filtered) ++ " users"
    displayUsers filtered
    waitForEnter

filterByRegionMenu :: [User] -> IO ()
filterByRegionMenu users = do
    putStrLn "Select Region:"
    putStrLn "1. North America"
    putStrLn "2. Europe"
    putStrLn "3. Asia"
    putStrLn "4. Africa"
    putStrLn "5. South America"
    putStrLn "6. Oceania"
    putStr "Enter choice: "
    hFlush stdout
    
    choice <- getLine
    let selectedRegion = case choice of
            "1" -> NorthAmerica
            "2" -> Europe
            "3" -> Asia
            "4" -> Africa
            "5" -> SouthAmerica
            "6" -> Oceania
            _   -> OtherRegion
    
    let filtered = filterByRegion selectedRegion users
    putStrLn $ "\nFound " ++ show (length filtered) ++ " users in " ++ show selectedRegion
    displayUsers filtered
    waitForEnter

filterByLoanStatusMenu :: [User] -> IO ()
filterByLoanStatusMenu users = do
    putStrLn "Filter by:"
    putStrLn "1. Users with loans"
    putStrLn "2. Users without loans"
    putStr "Enter choice: "
    hFlush stdout
    
    choice <- getLine
    let hasLoanStatus = choice == "1"
    let filtered = filterByLoanStatus hasLoanStatus users
    putStrLn $ "\nFound " ++ show (length filtered) ++ " users"
    displayUsers filtered
    waitForEnter

filterByEmploymentMenu :: [User] -> IO ()
filterByEmploymentMenu users = do
    putStrLn "Select Employment Status:"
    putStrLn "1. Employed"
    putStrLn "2. Self-employed"
    putStrLn "3. Student"
    putStrLn "4. Unemployed"
    putStr "Enter choice: "
    hFlush stdout
    
    choice <- getLine
    let status = case choice of
            "1" -> Employed
            "2" -> SelfEmployed
            "3" -> Student
            _   -> Unemployed
    
    let filtered = filterByEmploymentStatus status users
    putStrLn $ "\nFound " ++ show (length filtered) ++ " users"
    displayUsers filtered
    waitForEnter

searchByIdMenu :: [User] -> IO ()
searchByIdMenu users = do
    putStr "Enter User ID: "
    hFlush stdout
    userId' <- getLine
    
    case findUserById userId' users of
        Just user -> displayUser user
        Nothing   -> putStrLn "User not found."
    waitForEnter

filterHighRiskMenu :: [User] -> IO ()
filterHighRiskMenu users = do
    let highRisk = filterByRiskCategory HighRisk users
    putStrLn $ "\nFound " ++ show (length highRisk) ++ " high-risk users"
    displayUsers highRisk
    waitForEnter


-- ============================================================================
-- 3. FINANCIAL ANALYSIS REPORTS
-- ============================================================================

financialAnalysisMenu :: [User] -> IO ()
financialAnalysisMenu users = do
    putStrLn "╔════════════════════════════════════════════════════════════╗"
    putStrLn "║                FINANCIAL ANALYSIS REPORTS                  ║"
    putStrLn "╠════════════════════════════════════════════════════════════╣"
    putStrLn "║  1. Age Group Analysis                                     ║"
    putStrLn "║  2. Employment Status Analysis                             ║"
    putStrLn "║  3. Education Level Analysis                               ║"
    putStrLn "║  4. Top Earners                                            ║"
    putStrLn "║  5. Top Savers                                             ║"
    putStrLn "║  0. Back to Main Menu                                      ║"
    putStrLn "╚════════════════════════════════════════════════════════════╝"
    putStr "\nEnter your choice: "
    hFlush stdout
    
    choice <- getLine
    putStrLn ""
    
    case choice of
        "1" -> ageGroupAnalysis users
        "2" -> employmentAnalysis users
        "3" -> educationAnalysis users
        "4" -> topEarnersAnalysis users
        "5" -> topSaversAnalysis users
        "0" -> return ()
        _   -> do
            putStrLn "Invalid choice."
            waitForEnter
            financialAnalysisMenu users

ageGroupAnalysis :: [User] -> IO ()
ageGroupAnalysis users = do
    let stats = ageGroupStats users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                   AGE GROUP ANALYSIS"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ displayAgeGroupStat stats
    waitForEnter
    where
        displayAgeGroupStat (ageGrp, summary) = do
            putStrLn $ "\nAge Group: " ++ ageGrp
            putStrLn $ "  Total Users:        " ++ show (totalUsers summary)
            putStrLn $ "  Avg Income:         " ++ formatCurrency (avgIncome summary)      -- Changed
            putStrLn $ "  Avg Expenses:       " ++ formatCurrency (avgExpenses summary)    -- Changed
            putStrLn $ "  Avg Savings:        " ++ formatCurrency (avgSavings summary)     -- Changed
            putStrLn $ "  Avg Credit Score:   " ++ show (round $ avgCreditScore summary)   -- Changed
            putStrLn $ "  Users with Loans:   " ++ show (usersWithLoans summary)

employmentAnalysis :: [User] -> IO ()
employmentAnalysis users = do
    let grouped = groupByEmployment users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "              EMPLOYMENT STATUS ANALYSIS"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ displayEmploymentStat grouped
    waitForEnter
    where
        displayEmploymentStat (status, userList) = do
            let summary = generateFinancialSummary userList
            putStrLn $ "\nEmployment Status: " ++ show status
            putStrLn $ "  Total Users:        " ++ show (totalUsers summary)
            putStrLn $ "  Avg Income:         " ++ formatCurrency (avgIncome summary)      -- Changed
            putStrLn $ "  Avg Expenses:       " ++ formatCurrency (avgExpenses summary)    -- Changed
            putStrLn $ "  Avg Savings:        " ++ formatCurrency (avgSavings summary)     -- Changed


educationAnalysis :: [User] -> IO ()
educationAnalysis users = do
    let grouped = groupByEducation users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                EDUCATION LEVEL ANALYSIS"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ displayEducationStat grouped
    waitForEnter
    where
        displayEducationStat (eduLevel, userList) = do
            let summary = generateFinancialSummary userList
            putStrLn $ "\nEducation Level: " ++ show eduLevel
            putStrLn $ "  Total Users:        " ++ show (totalUsers summary)
            putStrLn $ "  Avg Income:         " ++ formatCurrency (avgIncome summary)      -- Changed
            putStrLn $ "  Avg Credit Score:   " ++ show (round $ avgCreditScore summary)   -- Changed

topEarnersAnalysis :: [User] -> IO ()
topEarnersAnalysis users = do
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                     TOP 10 EARNERS"
    putStrLn "═══════════════════════════════════════════════════════════════"
    let topEarners = topUsersByIncome 10 users
    displayUsers topEarners
    waitForEnter

topSaversAnalysis :: [User] -> IO ()
topSaversAnalysis users = do
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                     TOP 10 SAVERS"
    putStrLn "═══════════════════════════════════════════════════════════════"
    let topSavers = topUsersBySavings 10 users
    displayUsers topSavers
    waitForEnter


-- ============================================================================
-- 4. LOAN ANALYSIS
-- ============================================================================

loanAnalysisMenu :: [User] -> IO ()
loanAnalysisMenu users = do
    putStrLn "╔════════════════════════════════════════════════════════════╗"
    putStrLn "║                      LOAN ANALYSIS                         ║"
    putStrLn "╠════════════════════════════════════════════════════════════╣"
    putStrLn "║  1. Loan Type Distribution                                 ║"
    putStrLn "║  2. Average Interest Rates by Loan Type                    ║"
    putStrLn "║  3. High Debt-to-Income Users                              ║"
    putStrLn "║  4. Loan Summary Statistics                                ║"
    putStrLn "║  0. Back to Main Menu                                      ║"
    putStrLn "╚════════════════════════════════════════════════════════════╝"
    putStr "\nEnter your choice: "
    hFlush stdout
    
    choice <- getLine
    putStrLn ""
    
    case choice of
        "1" -> loanTypeDistributionReport users
        "2" -> interestRateReport users
        "3" -> highDebtReport users
        "4" -> loanSummaryReport users
        "0" -> return ()
        _   -> do
            putStrLn "Invalid choice."
            waitForEnter
            loanAnalysisMenu users

loanTypeDistributionReport :: [User] -> IO ()
loanTypeDistributionReport users = do
    let distribution = loanTypeDistribution users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                LOAN TYPE DISTRIBUTION"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ (\(lt, count) -> putStrLn $ show lt ++ ": " ++ show count ++ " users") distribution
    putStrLn "═══════════════════════════════════════════════════════════════"
    waitForEnter

interestRateReport :: [User] -> IO ()
interestRateReport users = do
    let rates = averageInterestByLoanType users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "          AVERAGE INTEREST RATES BY LOAN TYPE"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ (\(lt, rate) -> putStrLn $ show lt ++ ": " ++ show (roundToN 2 rate) ++ "%") rates
    putStrLn "═══════════════════════════════════════════════════════════════"
    waitForEnter

highDebtReport :: [User] -> IO ()
highDebtReport users = do
    let highDebt = filterHighDebtUsers 0.4 users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "         USERS WITH HIGH DEBT-TO-INCOME RATIO (>40%)"
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn $ "Total: " ++ show (length highDebt) ++ " users"
    displayUsers highDebt
    waitForEnter

loanSummaryReport :: [User] -> IO ()
loanSummaryReport users = do
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                   LOAN SUMMARY STATISTICS"
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn $ "Total Loan Amount:        " ++ formatCurrency (totalLoanAmount users)
    putStrLn $ "Average Loan Amount:      " ++ formatCurrency (averageLoanAmount users)
    putStrLn $ "Users with Loans:         " ++ show (countUsersWithLoans users)
    putStrLn $ "Users without Loans:      " ++ show (length users - countUsersWithLoans users)
    putStrLn $ "Average DTI Ratio:        " ++ formatPercentage (averageDebtToIncomeRatio users)
    putStrLn "═══════════════════════════════════════════════════════════════"
    waitForEnter


-- ============================================================================
-- 5. USER RECOMMENDATIONS
-- ============================================================================

recommendationMenu :: [User] -> IO ()
recommendationMenu users = do
    putStr "Enter User ID for recommendations: "
    hFlush stdout
    userId' <- getLine
    
    case findUserById userId' users of
        Just user -> do
            putStrLn "\n═══════════════════════════════════════════════════════════════"
            putStrLn "                  PERSONALIZED RECOMMENDATIONS"
            putStrLn "═══════════════════════════════════════════════════════════════"
            displayUser user
            putStrLn "\n--- RECOMMENDATIONS ---"
            putStrLn $ "Savings Target: " ++ formatCurrency (recommendSavingsTarget user)
            putStrLn $ "Monthly Surplus/Deficit: " ++ formatCurrency (monthlySurplus user)
            putStrLn $ "\nBudget Advice: " ++ recommendBudgetAdjustment user
            putStrLn $ "\nLoan Eligibility: " ++ assessLoanEligibility user
            putStrLn $ "\nFinancial Health Score: " ++ show (roundToN 1 $ calculateFinancialHealthScore user) ++ "/100"
            putStrLn "\n--- COMPARISONS ---"
            putStrLn $ compareToRegionalAverage user users
            putStrLn $ compareToAgeGroupAverage user users
            putStrLn "═══════════════════════════════════════════════════════════════"
        Nothing -> putStrLn "User not found."
    
    waitForEnter


-- ============================================================================
-- 6. REGIONAL COMPARISON
-- ============================================================================

regionalComparisonMenu :: [User] -> IO ()
regionalComparisonMenu users = do
    let stats = regionalStats users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                    REGIONAL COMPARISON"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ displayRegionalStat stats
    waitForEnter
    where
        displayRegionalStat (reg, summary) = do
            putStrLn $ "\nRegion: " ++ show reg
            putStrLn $ "  Total Users:        " ++ show (totalUsers summary)
            putStrLn $ "  Avg Income:         " ++ formatCurrency (avgIncome summary)      -- Changed
            putStrLn $ "  Avg Expenses:       " ++ formatCurrency (avgExpenses summary)    -- Changed
            putStrLn $ "  Avg Savings:        " ++ formatCurrency (avgSavings summary)     -- Changed
            putStrLn $ "  Avg Credit Score:   " ++ show (round $ avgCreditScore summary)   -- Changed
            putStrLn $ "  Users with Loans:   " ++ show (usersWithLoans summary)


-- ============================================================================
-- 7. RISK ASSESSMENT
-- ============================================================================

riskAssessmentMenu :: [User] -> IO ()
riskAssessmentMenu users = do
    let grouped = groupByRisk users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "                     RISK ASSESSMENT"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ displayRiskCategory grouped
    waitForEnter
    where
        displayRiskCategory (risk, userList) = do
            let summary = generateFinancialSummary userList
            putStrLn $ "\nRisk Category: " ++ show risk
            putStrLn $ "  Total Users:        " ++ show (totalUsers summary)
            putStrLn $ "  Avg Income:         " ++ formatCurrency (avgIncome summary)          -- Changed
            putStrLn $ "  Avg Credit Score:   " ++ show (round $ avgCreditScore summary)       -- Changed
            putStrLn $ "  Avg DTI Ratio:      " ++ formatPercentage (averageDebtToIncomeRatio userList)
-- ============================================================================
-- 8. EXPORT FILTERED DATA
-- ============================================================================

exportMenu :: [User] -> IO ()
exportMenu users = do
    putStrLn "Select data to export:"
    putStrLn "1. High Risk Users"
    putStrLn "2. Users with Loans"
    putStrLn "3. High Income Users (>$5000)"
    putStrLn "4. Low Credit Score Users (<600)"
    putStr "Enter choice: "
    hFlush stdout
    
    choice <- getLine
    let filtered = case choice of
            "1" -> filterByRiskCategory HighRisk users
            "2" -> filterByLoanStatus True users
            "3" -> filterByMinIncome 5000 users
            "4" -> filterLowCreditScore 600 users
            _   -> []
    
    if null filtered
        then putStrLn "No data to export."
        else do
            putStr "Enter output filename (e.g., output.csv): "
            hFlush stdout
            filename <- getLine
            saveUsersToCSV filename filtered
    
    waitForEnter


-- ============================================================================
-- 9. ADVANCED QUERIES
-- ============================================================================

advancedQueriesMenu :: [User] -> IO ()
advancedQueriesMenu users = do
    putStrLn "╔════════════════════════════════════════════════════════════╗"
    putStrLn "║                    ADVANCED QUERIES                        ║"
    putStrLn "╠════════════════════════════════════════════════════════════╣"
    putStrLn "║  1. Find Similar Users (by financial profile)              ║"
    putStrLn "║  2. Users Meeting Savings Goals                            ║"
    putStrLn "║  3. Best Credit Scores by Region                           ║"
    putStrLn "║  4. Custom Multi-Filter Query                              ║"
    putStrLn "║  0. Back to Main Menu                                      ║"
    putStrLn "╚════════════════════════════════════════════════════════════╝"
    putStr "\nEnter your choice: "
    hFlush stdout
    
    choice <- getLine
    putStrLn ""
    
    case choice of
        "1" -> findSimilarUsersQuery users
        "2" -> savingsGoalQuery users
        "3" -> bestCreditByRegionQuery users
        "4" -> customMultiFilterQuery users
        "0" -> return ()
        _   -> do
            putStrLn "Invalid choice."
            waitForEnter
            advancedQueriesMenu users

findSimilarUsersQuery :: [User] -> IO ()
findSimilarUsersQuery users = do
    putStr "Enter User ID to find similar users: "
    hFlush stdout
    userId' <- getLine
    
    case findUserById userId' users of
        Just user -> do
            let similar = findSimilarUsers user users
            putStrLn $ "\nFound " ++ show (length similar) ++ " similar users"
            displayUsers similar
        Nothing -> putStrLn "User not found."
    
    waitForEnter

savingsGoalQuery :: [User] -> IO ()
savingsGoalQuery users = do
    let meetingGoals = filter meetsSavingsGoal users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "            USERS MEETING SAVINGS GOALS (20% of income)"
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn $ "Total: " ++ show (length meetingGoals) ++ " users"
    displayUsers meetingGoals
    waitForEnter

bestCreditByRegionQuery :: [User] -> IO ()
bestCreditByRegionQuery users = do
    let grouped = groupByRegion users
    putStrLn "═══════════════════════════════════════════════════════════════"
    putStrLn "              BEST CREDIT SCORES BY REGION"
    putStrLn "═══════════════════════════════════════════════════════════════"
    mapM_ displayBestCredit grouped
    waitForEnter
    where
        displayBestCredit (reg, userList) = do
            let best = head $ topUsersByCreditScore 1 userList
            putStrLn $ "\nRegion: " ++ show reg
            putStrLn $ "  Best Score: " ++ show (creditScore best)
            putStrLn $ "  User: " ++ userId best

customMultiFilterQuery :: [User] -> IO ()
customMultiFilterQuery users = do
    putStrLn "Building custom query..."
    putStr "Minimum income: "
    hFlush stdout
    minInc <- getLine
    putStr "Maximum age: "
    hFlush stdout
    maxAge' <- getLine
    putStr "Must have loan? (yes/no): "
    hFlush stdout
    loanReq <- getLine
    
    let filtered1 = filterByMinIncome (read minInc) users
    let filtered2 = filter (\u -> age u <= read maxAge') filtered1
    let filtered3 = if map toLower' loanReq == "yes"
                    then filterByLoanStatus True filtered2
                    else filtered2
    
    putStrLn $ "\nFound " ++ show (length filtered3) ++ " users matching criteria"
    displayUsers filtered3
    waitForEnter
    where
        toLower' c = if c >= 'A' && c <= 'Z' then toEnum (fromEnum c + 32) else c


-- ============================================================================
-- HELPER FUNCTIONS
-- ============================================================================

waitForEnter :: IO ()
waitForEnter = do
    putStrLn "\nPress Enter to continue..."
    _ <- getLine
    return ()