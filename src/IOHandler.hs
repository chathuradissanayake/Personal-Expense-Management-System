-- IOHandler.hs
module IOHandler where

import DataTypes
import Utils
import System.IO
import Control.Exception (catch, SomeException)

-- | Read CSV file and return list of lines
readCSVFile :: FilePath -> IO [String]
readCSVFile path = do
    content <- readFile path
    return $ lines content

-- | Parse a single CSV line into a User record
parseCSVLine :: String -> Maybe User
parseCSVLine line = 
    let fields = map trim $ splitOn ',' line
    in if length fields >= 20
       then Just $ createUser fields
       else Nothing

-- | Create User from list of fields
createUser :: [String] -> User
createUser fields = User
    { userId                = fields !! 0
    , age                   = safeReadInt (fields !! 1)
    , gender                = fields !! 2
    , educationLevel        = parseEducationLevel (fields !! 3)
    , employmentStatus      = parseEmploymentStatus (fields !! 4)
    , jobTitle              = fields !! 5
    , monthlyIncome         = safeReadDouble (fields !! 6)
    , monthlyExpenses       = safeReadDouble (fields !! 7)
    , savings               = safeReadDouble (fields !! 8)
    , hasLoan               = parseHasLoan (fields !! 9)
    , loan                  = createLoan fields
    , debtToIncomeRatio     = safeReadDouble (fields !! 15)
    , creditScore           = safeReadInt (fields !! 16)
    , savingsToIncomeRatio  = safeReadDouble (fields !! 17)
    , region                = parseRegion (fields !! 18)
    , recordDate            = fields !! 19
    }

-- | Create Loan from fields (if applicable)
createLoan :: [String] -> Maybe Loan
createLoan fields = 
    if parseHasLoan (fields !! 9)
    then Just Loan
        { loanType      = parseLoanType (fields !! 10)
        , loanAmount    = safeReadDouble (fields !! 11)
        , loanTerm      = safeReadInt (fields !! 12)
        , monthlyEMI    = safeReadDouble (fields !! 13)
        , interestRate  = safeReadDouble (fields !! 14)
        }
    else Nothing

-- | Load all users from CSV file
loadUsers :: FilePath -> IO [User]
loadUsers path = do
    putStrLn $ "Loading data from: " ++ path
    lines' <- readCSVFile path
    let dataLines = tail lines'  -- Skip header
    let users = [user | line <- dataLines, 
                       let maybeUser = parseCSVLine line,
                       Just user <- [maybeUser]]
    putStrLn $ "Successfully loaded " ++ show (length users) ++ " users"
    return users
    `catch` handleError
    where
        handleError :: SomeException -> IO [User]
        handleError e = do
            putStrLn $ "Error loading file: " ++ show e
            return []

-- | Save filtered users to a new CSV file
saveUsersToCSV :: FilePath -> [User] -> IO ()
saveUsersToCSV path users = do
    let header = "user_id,age,gender,education_level,employment_status,job_title,monthly_income_usd,monthly_expenses_usd,savings_usd,has_loan,loan_type,credit_score,region"
    let csvLines = header : map userToCSVLine users
    writeFile path (unlines csvLines)
    putStrLn $ "Saved " ++ show (length users) ++ " users to " ++ path

-- | Convert User to CSV line
userToCSVLine :: User -> String
userToCSVLine u = concat
    [ userId u, ","
    , show (age u), ","
    , gender u, ","
    , show (educationLevel u), ","
    , show (employmentStatus u), ","
    , jobTitle u, ","
    , show (monthlyIncome u), ","
    , show (monthlyExpenses u), ","
    , show (savings u), ","
    , if hasLoan u then "Yes" else "No", ","
    , maybe "None" (show . loanType) (loan u), ","
    , show (creditScore u), ","
    , show (region u)
    ]

-- | Display a user in a formatted way
-- Update the displayUser function in IOHandler.hs
displayUser :: User -> IO ()
displayUser u = do
    putStrLn "----------------------------------------------------------------"
    putStrLn $ "User ID: " ++ userId u
    putStrLn $ "Age: " ++ show (age u) ++ " | Gender: " ++ gender u
    putStrLn $ "Education: " ++ show (educationLevel u)
    putStrLn $ "Employment: " ++ show (employmentStatus u)
    putStrLn $ "Job: " ++ jobTitle u
    putStrLn $ "Monthly Income: " ++ formatCurrency (monthlyIncome u)
    putStrLn $ "Monthly Expenses: " ++ formatCurrency (monthlyExpenses u)
    putStrLn $ "Savings: " ++ formatCurrency (savings u)
    putStrLn $ "Credit Score: " ++ show (creditScore u)
    putStrLn $ "Region: " ++ show (region u)
    case loan u of
        Just l -> do
            putStrLn $ "Loan Type: " ++ show (loanType l)
            putStrLn $ "Loan Amount: " ++ formatCurrency (loanAmount l)
            putStrLn $ "Monthly EMI: " ++ formatCurrency (monthlyEMI l)
            putStrLn $ "DTI Ratio: " ++ formatPercentage (debtToIncomeRatio u)
        Nothing -> putStrLn "No active loan"
    putStrLn $ "Risk Category: " ++ show (determineRiskCategory (debtToIncomeRatio u) (creditScore u))
    putStrLn "----------------------------------------------------------------"
    
-- | Display multiple users with pagination
displayUsers :: [User] -> IO ()
displayUsers users = do
    putStrLn $ "\n" ++ show (length users) ++ " users found:"
    mapM_ displayUser (take 5 users)
    when (length users > 5) $ 
        putStrLn $ "\n... and " ++ show (length users - 5) ++ " more users"
    where
        when :: Bool -> IO () -> IO ()
        when True action = action
        when False _     = return ()