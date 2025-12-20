# Personal Expense Management System

**A Functional Programming Project in Haskell**

---

## 👥 Group Members

- Balasooriya B.A.L.M   - EG/2020/3838
- Dissanayake D.K.R.C.K - EG/2020/3910
- Weerasinghe L.W.S.T   - EG/2020/4271 
- Wickramage W.D.M      - EG/2020/4278



**Project Title:** Personal Expense Management System using Functional Programming

**Module:** EC8206 - Functional Programming

---

## 📋 Problem Description

### Real-World Scenario

Financial institutions, banks, and personal finance applications process millions of financial records daily to provide services such as:

- **Credit Risk Assessment** - Determining loan eligibility based on income, debt ratios, and credit scores
- **Financial Health Analysis** - Identifying users who need budget counseling or debt management
- **Personalized Recommendations** - Suggesting savings targets and budget adjustments
- **Regional Economic Analysis** - Comparing financial behaviors across different geographic regions
- **Loan Portfolio Management** - Analyzing loan distributions and interest rates

Traditional imperative programming approaches to financial data processing face challenges:
- **Data Mutation Bugs** - Accidental modification of sensitive financial data
- **Concurrent Processing Issues** - Race conditions when multiple processes access shared data
- **Testing Complexity** - Side effects make unit testing difficult
- **Code Reliability** - Difficult to guarantee correctness in complex financial calculations

### Our Solution

This project demonstrates how **Functional Programming** principles solve these problems:

✅ **Pure Functions** - Financial calculations are deterministic and reproducible  
✅ **Immutability** - Original data is never modified, preventing data corruption  
✅ **Type Safety** - Strong typing prevents invalid operations on financial data  
✅ **Higher-Order Functions** - Enables flexible data filtering and transformation  
✅ **Pattern Matching** - Simplifies complex conditional logic for risk assessment  

### Dataset

We use a synthetic but realistic dataset of **32,424 financial records** containing:
- Demographics (age, gender, education, employment)
- Financial metrics (income, expenses, savings)
- Loan information (type, amount, interest rate, EMI)
- Credit scores and debt-to-income ratios
- Geographic regions and timestamps

---

## 🚀 Instructions to Run the Program

### Prerequisites

- **GHC (Glasgow Haskell Compiler)** version 8.10 or higher
- **Windows/Linux/macOS** operating system
- CSV dataset file

### Installation Steps

**Step 1: Verify GHC Installation**
```bash
ghc --version
```

**Step 2: Setup Project Structure**
```bash
# Create project directory
mkdir PersonalExpenseManagementSystem
cd PersonalExpenseManagementSystem

# Create subdirectories
mkdir src
mkdir data
```

**Step 3: Add Source Files**

Place all `.hs` files in the `src/` directory:
- `Main.hs`
- `DataTypes.hs`
- `Processing.hs`
- `IOHandler.hs`
- `Utils.hs`

**Step 4: Add Dataset**

Place `synthetic_personal_finance_dataset.csv` in the `data/` directory.

**Step 5: Update File Path (Important!)**

In `Main.hs`, verify the CSV path:
```haskell
users <- loadUsers "../data/synthetic_personal_finance_dataset.csv"
```

### Running the Program

**Method 1: Using GHCi (Interactive - Recommended)**
```bash
cd src
ghci Main.hs
```

Then in GHCi:
```haskell
ghci> main
```

**Method 2: Compile and Execute**
```bash
cd src
ghc -o expense-manager Main.hs
./expense-manager          # On Linux/Mac
expense-manager.exe        # On Windows
```

**Method 3: Direct Execution**
```bash
cd src
runhaskell Main.hs
```

### Exiting the Program

- Select option `0` from the main menu
- Or press `Ctrl+C` to force quit
- In GHCi: type `:quit` or `:q`

---

## 📊 Sample Input/Output

### Example 1: View Dataset Statistics

**Input:**
```
Enter your choice: 1
```

**Output:**
```
================================================================
                    DATASET STATISTICS
================================================================
Total Users:              32424
Users with Loans:         16212
Users without Loans:      16212

Financial Averages:
  Average Monthly Income:   $4250.50
  Average Monthly Expenses: $2100.25
  Average Savings:          $150000.75
  Average Credit Score:     650

Additional Metrics:
  Average DTI Ratio:        35.0%
  Total Loan Amount:        $5000000000.00
  Average Loan Amount:      $75000.00
================================================================
```

---

### Example 2: Filter Users by Income Range

**Input:**
```
Enter your choice: 2
[Select option 1 - Filter by Income Range]
Enter minimum income: 5000
Enter maximum income: 8000
```

**Output:**
```
Found 4523 users

----------------------------------------------------------------
User ID: U00125
Age: 42 | Gender: Male
Education: Master
Employment: Employed
Job: Software Engineer
Monthly Income: $6500.00
Monthly Expenses: $3200.00
Savings: $280000.00
Credit Score: 720
Region: NorthAmerica
Loan Type: Home
Loan Amount: $250000.00
Monthly EMI: $1850.00
DTI Ratio: 28.46%
Risk Category: LowRisk
----------------------------------------------------------------

... and 4522 more users
```

---

### Example 3: Get Personalized Recommendations

**Input:**
```
Enter your choice: 5
Enter User ID for recommendations: U00001
```

**Output:**
```
================================================================
                  PERSONALIZED RECOMMENDATIONS
================================================================
User ID: U00001
Age: 56 | Gender: Female
Education: HighSchool
Monthly Income: $3531.69
Monthly Expenses: $1182.59
Savings: $367655.03
Credit Score: 430

--- RECOMMENDATIONS ---
Savings Target: $706.34
Monthly Surplus/Deficit: $2349.10

Budget Advice: Good job! Consider increasing savings by $1174.55

Loan Eligibility: Not eligible - Low credit score

Financial Health Score: 68.5/100

--- COMPARISONS ---
Above regional average by $231.50 (6.8%)
Above age group average by $45000.00
================================================================
```

---

## 🎯 Functional Programming Concepts Used

### 1. Pure Functions

Functions with no side effects - same input always produces same output.

**Example:**
```haskell
-- Pure function - deterministic calculation
averageIncome :: [User] -> Double
averageIncome [] = 0.0
averageIncome users = totalIncome users / fromIntegral (length users)

-- Usage
let avg = averageIncome users  -- Always returns same result for same input
```

**Benefits:** Enables parallel processing, easy testing, no hidden state changes.

---

### 2. Immutability

Data structures cannot be modified after creation.

**Example:**
```haskell
-- Original data remains unchanged
let allUsers = [user1, user2, user3, ...]
let highIncomeUsers = filterByMinIncome 5000 allUsers

-- allUsers is still intact, highIncomeUsers is a new list
```

**Benefits:** Thread-safe, prevents accidental data corruption, easier debugging.

---

### 3. Algebraic Data Types (ADTs)

Custom types that represent domain concepts precisely.

**Example:**
```haskell
-- Sum types (OR relationship)
data EducationLevel = HighSchool | Bachelor | Master | PhD | Other
data RiskCategory = LowRisk | MediumRisk | HighRisk

-- Product types (AND relationship)
data User = User
    { userId :: String
    , age :: Int
    , monthlyIncome :: Double
    , creditScore :: Int
    }
```

**Benefits:** Type safety, compile-time error detection, self-documenting code.

---

### 4. Pattern Matching

Elegant way to handle different cases without complex if-else chains.

**Example:**
```haskell
parseEducationLevel :: String -> EducationLevel
parseEducationLevel s = case map toLower s of
    "high school" -> HighSchool
    "bachelor"    -> Bachelor
    "master"      -> Master
    "phd"         -> PhD
    _             -> Other  -- Default case

determineRiskCategory :: Double -> Int -> RiskCategory
determineRiskCategory dti creditScore
    | dti > 0.5 || creditScore < 500 = HighRisk
    | dti > 0.3 || creditScore < 650 = MediumRisk
    | otherwise                       = LowRisk
```

**Benefits:** Reduces complexity, ensures all cases are handled, improves readability.

---

### 5. Higher-Order Functions

Functions that take other functions as parameters or return functions.

**Example:**
```haskell
-- filter is a higher-order function
filterByMinIncome :: Double -> [User] -> [User]
filterByMinIncome minIncome = filter (\u -> monthlyIncome u >= minIncome)

-- map transforms each element
incomeList :: [User] -> [Double]
incomeList = map monthlyIncome

-- foldr aggregates values
totalIncome :: [User] -> Double
totalIncome = foldr (\u acc -> monthlyIncome u + acc) 0.0
```

**Benefits:** Code reuse, abstraction, concise data transformations.

---

### 6. List Comprehension

Concise syntax for creating and filtering lists.

**Example:**
```haskell
-- Group users by region
groupByRegion :: [User] -> [(Region, [User])]
groupByRegion users = 
    let regions = nub $ map region users
    in [(r, filter (\u -> region u == r) users) | r <- regions]

-- Extract loan amounts
loanAmounts :: [User] -> [Double]
loanAmounts users = [loanAmount l | u <- users, Just l <- [loan u]]
```

**Benefits:** Readable, expressive, eliminates manual loop construction.

---

### 7. Recursion

Functions that call themselves instead of using loops.

**Example:**
```haskell
-- Quick sort implementation
quickSort :: Ord a => [a] -> [a]
quickSort [] = []
quickSort (x:xs) = quickSort smaller ++ [x] ++ quickSort larger
    where
        smaller = [y | y <- xs, y <= x]
        larger  = [y | y <- xs, y > x]

-- Calculate sum recursively
sumList :: [Double] -> Double
sumList [] = 0
sumList (x:xs) = x + sumList xs
```

**Benefits:** Natural expression of recursive problems, no mutable loop counters.

---

### 8. Function Composition

Combining simple functions to create complex operations.

**Example:**
```haskell
-- Compose multiple operations
topUsersByIncome :: Int -> [User] -> [User]
topUsersByIncome n = take n . sortBy (flip $ comparing monthlyIncome)

-- Pipeline of transformations
analyzeHighEarners :: [User] -> Double
analyzeHighEarners = averageIncome 
                   . filter (\u -> monthlyIncome u > 5000)
                   . filter (\u -> hasLoan u == False)
```

**Benefits:** Modular design, reusable components, clear data flow.

---

## 🏗️ Project Architecture

```
PersonalExpenseManagementSystem/
│
├── src/
│   ├── Main.hs           -- Entry point, menu system (400+ lines)
│   ├── DataTypes.hs      -- Type definitions (100+ lines)
│   ├── Processing.hs     -- Business logic (350+ lines)
│   ├── IOHandler.hs      -- File I/O operations (180+ lines)
│   └── Utils.hs          -- Utility functions (150+ lines)
│
├── data/
│   └── synthetic_personal_finance_dataset.csv
│
├── README.md             -- This file
└── report.pdf            -- Technical documentation
```


## 📚 Technologies Used

- **Language:** Haskell (GHC 9.6.7)
- **Paradigm:** Pure Functional Programming
- **Data Format:** CSV (Comma-Separated Values)
- **Tools:** GHCi (Interactive REPL), GHC (Compiler)

---
