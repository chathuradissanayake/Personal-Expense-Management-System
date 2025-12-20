-- Processing.hs
module Processing where

import DataTypes
import Utils
import Data.List (sortBy, groupBy, nub)
import Data.Ord (comparing)

-- ============================================================================
-- FILTERING FUNCTIONS (Demonstrating Higher-Order Functions & List Comprehension)
-- ============================================================================

-- | Filter users by minimum income
filterByMinIncome :: Double -> [User] -> [User]
filterByMinIncome minIncome = filter (\u -> monthlyIncome u >= minIncome)

-- | Filter users by income range
filterByIncomeRange :: Double -> Double -> [User] -> [User]
filterByIncomeRange minIncome maxIncome = 
    filter (\u -> monthlyIncome u >= minIncome && monthlyIncome u <= maxIncome)

-- | Filter users by age range
filterByAgeRange :: Int -> Int -> [User] -> [User]
filterByAgeRange minAge maxAge = 
    filter (\u -> age u >= minAge && age u <= maxAge)

-- | Filter users by region
filterByRegion :: Region -> [User] -> [User]
filterByRegion targetRegion = filter (\u -> region u == targetRegion)

-- | Filter users by loan status
filterByLoanStatus :: Bool -> [User] -> [User]
filterByLoanStatus loanStatus = filter (\u -> hasLoan u == loanStatus)

-- | Filter users by specific loan type
filterByLoanType :: LoanType -> [User] -> [User]
filterByLoanType targetType = filter hasTargetLoan
    where
        hasTargetLoan u = case loan u of
            Just l  -> loanType l == targetType
            Nothing -> False

-- | Filter users by employment status
filterByEmploymentStatus :: EmploymentStatus -> [User] -> [User]
filterByEmploymentStatus status = filter (\u -> employmentStatus u == status)

-- | Filter users by education level
filterByEducationLevel :: EducationLevel -> [User] -> [User]
filterByEducationLevel eduLevel = filter (\u -> educationLevel u == eduLevel)

-- | Filter users by risk category
filterByRiskCategory :: RiskCategory -> [User] -> [User]
filterByRiskCategory riskCat = 
    filter (\u -> determineRiskCategory (debtToIncomeRatio u) (creditScore u) == riskCat)

-- | Filter users with high debt-to-income ratio
filterHighDebtUsers :: Double -> [User] -> [User]
filterHighDebtUsers threshold = filter (\u -> debtToIncomeRatio u > threshold)

-- | Filter users with low credit score
filterLowCreditScore :: Int -> [User] -> [User]
filterLowCreditScore threshold = filter (\u -> creditScore u < threshold)

-- | Filter users with high savings
filterHighSavers :: Double -> [User] -> [User]
filterHighSavers threshold = filter (\u -> savings u > threshold)


-- ============================================================================
-- STATISTICAL ANALYSIS (Demonstrating Recursion & Fold Functions)
-- ============================================================================

-- | Calculate total monthly income of all users
totalIncome :: [User] -> Double
totalIncome = foldr (\u acc -> monthlyIncome u + acc) 0.0

-- | Calculate total monthly expenses of all users
totalExpenses :: [User] -> Double
totalExpenses = foldr (\u acc -> monthlyExpenses u + acc) 0.0

-- | Calculate total savings of all users
totalSavings :: [User] -> Double
totalSavings = foldr (\u acc -> savings u + acc) 0.0

-- | Calculate average monthly income
averageIncome :: [User] -> Double
averageIncome [] = 0.0
averageIncome users = totalIncome users / fromIntegral (length users)

-- | Calculate average monthly expenses
averageExpenses :: [User] -> Double
averageExpenses [] = 0.0
averageExpenses users = totalExpenses users / fromIntegral (length users)

-- | Calculate average savings
averageSavings :: [User] -> Double
averageSavings [] = 0.0
averageSavings users = totalSavings users / fromIntegral (length users)

-- | Calculate average credit score
averageCreditScore :: [User] -> Double
averageCreditScore [] = 0.0
averageCreditScore users = 
    fromIntegral (sum $ map creditScore users) / fromIntegral (length users)

-- | Count users with loans
countUsersWithLoans :: [User] -> Int
countUsersWithLoans = length . filter hasLoan

-- | Calculate average debt-to-income ratio
averageDebtToIncomeRatio :: [User] -> Double
averageDebtToIncomeRatio [] = 0.0
averageDebtToIncomeRatio users = 
    sum (map debtToIncomeRatio users) / fromIntegral (length users)

-- | Calculate average savings-to-income ratio
averageSavingsToIncomeRatio :: [User] -> Double
averageSavingsToIncomeRatio [] = 0.0
averageSavingsToIncomeRatio users = 
    sum (map savingsToIncomeRatio users) / fromIntegral (length users)


-- ============================================================================
-- GROUPING & AGGREGATION (Demonstrating Map & Group Functions)
-- ============================================================================

-- | Group users by region
groupByRegion :: [User] -> [(Region, [User])]
groupByRegion users = 
    let regions = nub $ map region users
    in [(r, filter (\u -> region u == r) users) | r <- regions]

-- | Group users by age group
groupByAgeGroup :: [User] -> [(String, [User])]
groupByAgeGroup users = 
    let ageGroups = nub $ map (ageGroup . age) users
    in [(ag, filter (\u -> ageGroup (age u) == ag) users) | ag <- ageGroups]

-- | Group users by employment status
groupByEmployment :: [User] -> [(EmploymentStatus, [User])]
groupByEmployment users = 
    let statuses = nub $ map employmentStatus users
    in [(s, filter (\u -> employmentStatus u == s) users) | s <- statuses]

-- | Group users by education level
groupByEducation :: [User] -> [(EducationLevel, [User])]
groupByEducation users = 
    let eduLevels = nub $ map educationLevel users
    in [(e, filter (\u -> educationLevel u == e) users) | e <- eduLevels]

-- | Group users by risk category
groupByRisk :: [User] -> [(RiskCategory, [User])]
groupByRisk users = 
    let riskCategories = [LowRisk, MediumRisk, HighRisk]
    in [(r, filterByRiskCategory r users) | r <- riskCategories]


-- ============================================================================
-- ANALYSIS REPORTS (Demonstrating Function Composition)
-- ============================================================================

-- | Generate financial summary for a list of users
generateFinancialSummary :: [User] -> FinancialSummary
generateFinancialSummary users = FinancialSummary
    { totalUsers = length users
    , avgIncome = averageIncome users           -- Changed field name
    , avgExpenses = averageExpenses users       -- Changed field name
    , avgSavings = averageSavings users         -- Changed field name
    , avgCreditScore = averageCreditScore users -- Changed field name
    , usersWithLoans = countUsersWithLoans users
    }

-- | Calculate regional statistics
regionalStats :: [User] -> [(Region, FinancialSummary)]
regionalStats users = 
    map (\(r, us) -> (r, generateFinancialSummary us)) (groupByRegion users)

-- | Calculate age group statistics
ageGroupStats :: [User] -> [(String, FinancialSummary)]
ageGroupStats users = 
    map (\(ag, us) -> (ag, generateFinancialSummary us)) (groupByAgeGroup users)

-- | Find top N users by income
topUsersByIncome :: Int -> [User] -> [User]
topUsersByIncome n users = take n $ sortBy (flip $ comparing monthlyIncome) users

-- | Find top N users by savings
topUsersBySavings :: Int -> [User] -> [User]
topUsersBySavings n users = take n $ sortBy (flip $ comparing savings) users

-- | Find top N users by credit score
topUsersByCreditScore :: Int -> [User] -> [User]
topUsersByCreditScore n users = take n $ sortBy (flip $ comparing creditScore) users


-- ============================================================================
-- LOAN ANALYSIS (Demonstrating Pattern Matching & Maybe Monad)
-- ============================================================================

-- | Calculate total loan amount across all users
totalLoanAmount :: [User] -> Double
totalLoanAmount users = sum [loanAmount l | u <- users, Just l <- [loan u]]

-- | Calculate average loan amount
averageLoanAmount :: [User] -> Double
averageLoanAmount users = 
    let loans = [loanAmount l | u <- users, Just l <- [loan u]]
    in if null loans then 0.0 else sum loans / fromIntegral (length loans)

-- | Group users by loan type and count
loanTypeDistribution :: [User] -> [(LoanType, Int)]
loanTypeDistribution users = 
    let loanTypes = nub [loanType l | u <- users, Just l <- [loan u]]
    in [(lt, length $ filterByLoanType lt users) | lt <- loanTypes]

-- | Calculate average interest rate by loan type
averageInterestByLoanType :: [User] -> [(LoanType, Double)]
averageInterestByLoanType users = 
    let loanTypes = nub [loanType l | u <- users, Just l <- [loan u]]
    in [(lt, avgInterest lt) | lt <- loanTypes]
    where
        avgInterest lt = 
            let rates = [interestRate l | u <- users, Just l <- [loan u], loanType l == lt]
            in if null rates then 0.0 else sum rates / fromIntegral (length rates)


-- ============================================================================
-- RECOMMENDATIONS (Demonstrating Pure Functions & Business Logic)
-- ============================================================================

-- | Recommend savings target based on income
recommendSavingsTarget :: User -> Double
recommendSavingsTarget user = monthlyIncome user * 0.20  -- 20% of income

-- | Check if user meets savings recommendation
meetsSavingsGoal :: User -> Bool
meetsSavingsGoal user = 
    let monthlyTarget = recommendSavingsTarget user
        monthlySavings = monthlyIncome user - monthlyExpenses user
    in monthlySavings >= monthlyTarget

-- | Calculate monthly surplus/deficit
monthlySurplus :: User -> Double
monthlySurplus user = monthlyIncome user - monthlyExpenses user

-- | Recommend budget adjustments
recommendBudgetAdjustment :: User -> String
recommendBudgetAdjustment user
    | surplus > 0 && savingsRatio < 0.15 = 
        "Good job! Consider increasing savings by " ++ formatCurrency (surplus * 0.5)
    | surplus > 0 = 
        "Excellent financial health! You're saving well."
    | surplus < 0 && abs surplus < income * 0.1 = 
        "Minor deficit. Try reducing expenses by " ++ formatCurrency (abs surplus)
    | otherwise = 
        "Significant deficit. Consider income increase or major expense cuts."
    where
        surplus = monthlySurplus user
        income = monthlyIncome user
        savingsRatio = savingsToIncomeRatio user

-- | Assess loan eligibility based on DTI and credit score
assessLoanEligibility :: User -> String
assessLoanEligibility user
    | hasLoan user = "User already has an active loan"
    | dti > 0.43 = "Not eligible - High debt-to-income ratio"
    | score < 580 = "Not eligible - Low credit score"
    | score >= 740 && dti < 0.3 = "Excellent eligibility - Best rates available"
    | score >= 670 && dti < 0.36 = "Good eligibility - Competitive rates"
    | otherwise = "Fair eligibility - Higher rates may apply"
    where
        dti = debtToIncomeRatio user
        score = creditScore user

-- | Calculate financial health score (0-100)
calculateFinancialHealthScore :: User -> Double
calculateFinancialHealthScore user = 
    let creditComponent = fromIntegral (creditScore user) / 850.0 * 40.0
        savingsComponent = min 1.0 (savingsToIncomeRatio user / 1.0) * 30.0
        dtiComponent = max 0.0 (1.0 - debtToIncomeRatio user) * 30.0
    in creditComponent + savingsComponent + dtiComponent


-- ============================================================================
-- COMPARATIVE ANALYSIS (Demonstrating Functional Composition)
-- ============================================================================

-- | Compare user's income to regional average
compareToRegionalAverage :: User -> [User] -> String
compareToRegionalAverage user allUsers = 
    let regionalUsers = filterByRegion (region user) allUsers
        avgIncome = averageIncome regionalUsers
        userIncome = monthlyIncome user
        difference = userIncome - avgIncome
        percentage = (difference / avgIncome) * 100
    in if difference > 0
       then "Above regional average by " ++ formatCurrency difference ++ 
            " (" ++ show (roundToN 1 percentage) ++ "%)"
       else "Below regional average by " ++ formatCurrency (abs difference) ++ 
            " (" ++ show (roundToN 1 (abs percentage)) ++ "%)"

-- | Compare user's savings to age group average
compareToAgeGroupAverage :: User -> [User] -> String
compareToAgeGroupAverage user allUsers = 
    let ageGroupUsers = filterByAgeRange (age user - 5) (age user + 5) allUsers
        avgSavings = averageSavings ageGroupUsers
        userSavings = savings user
        difference = userSavings - avgSavings
    in if difference > 0
       then "Above age group average by " ++ formatCurrency difference
       else "Below age group average by " ++ formatCurrency (abs difference)


-- ============================================================================
-- SEARCH FUNCTIONS (Demonstrating Pure Functional Search)
-- ============================================================================

-- | Search users by user ID
findUserById :: String -> [User] -> Maybe User
findUserById targetId users = 
    case filter (\u -> userId u == targetId) users of
        []    -> Nothing
        (u:_) -> Just u

-- | Search users by job title (partial match)
searchByJobTitle :: String -> [User] -> [User]
searchByJobTitle searchTerm = 
    filter (\u -> contains (map toLower searchTerm) (map toLower $ jobTitle u))
    where
        contains [] _ = True
        contains _ [] = False
        contains needle haystack = 
            take (length needle) haystack == needle || contains needle (tail haystack)
        toLower c = if c >= 'A' && c <= 'Z' then toEnum (fromEnum c + 32) else c

-- | Find users with similar financial profiles
findSimilarUsers :: User -> [User] -> [User]
findSimilarUsers targetUser allUsers = 
    let incomeRange = monthlyIncome targetUser * 0.2
        filtered = filterByIncomeRange 
                    (monthlyIncome targetUser - incomeRange)
                    (monthlyIncome targetUser + incomeRange)
                    allUsers
        sameRegion = filter (\u -> region u == region targetUser) filtered
        similarAge = filter (\u -> abs (age u - age targetUser) <= 10) sameRegion
    in filter (\u -> userId u /= userId targetUser) similarAge