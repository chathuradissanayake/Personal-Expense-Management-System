-- DataTypes.hs
module DataTypes where

-- | Represents different levels of education
data EducationLevel 
    = HighSchool 
    | Bachelor 
    | Master 
    | PhD 
    | Other
    deriving (Show, Read, Eq, Ord)

-- | Employment status of a user
data EmploymentStatus 
    = Employed 
    | SelfEmployed 
    | Student 
    | Unemployed
    deriving (Show, Read, Eq, Ord)

-- | Types of loans available
data LoanType 
    = Education 
    | Personal 
    | Home 
    | Auto 
    | NoLoan
    deriving (Show, Read, Eq, Ord)

-- | Geographic regions
data Region 
    = NorthAmerica 
    | Europe 
    | Asia 
    | Africa 
    | SouthAmerica 
    | Oceania 
    | OtherRegion
    deriving (Show, Read, Eq, Ord)

-- | Loan details
data Loan = Loan
    { loanType :: LoanType
    , loanAmount :: Double
    , loanTerm :: Int
    , monthlyEMI :: Double
    , interestRate :: Double
    } deriving (Show, Eq)

-- | Main User record representing financial data
data User = User
    { userId :: String
    , age :: Int
    , gender :: String
    , educationLevel :: EducationLevel
    , employmentStatus :: EmploymentStatus
    , jobTitle :: String
    , monthlyIncome :: Double
    , monthlyExpenses :: Double
    , savings :: Double
    , hasLoan :: Bool
    , loan :: Maybe Loan
    , debtToIncomeRatio :: Double
    , creditScore :: Int
    , savingsToIncomeRatio :: Double
    , region :: Region
    , recordDate :: String
    } deriving (Show, Eq)

-- | Financial summary statistics (FIXED: renamed fields to avoid conflicts)
data FinancialSummary = FinancialSummary
    { totalUsers :: Int
    , avgIncome :: Double          -- Changed from averageIncome
    , avgExpenses :: Double        -- Changed from averageExpenses
    , avgSavings :: Double         -- Changed from averageSavings
    , avgCreditScore :: Double     -- Changed from averageCreditScore
    , usersWithLoans :: Int
    } deriving (Show, Eq)


-- | Risk category based on financial health
data RiskCategory = LowRisk | MediumRisk | HighRisk
    deriving (Show, Eq, Ord)