-- Utils.hs
module Utils where

import DataTypes
import Data.List (isPrefixOf)
import Data.Char (toLower)

-- | Parse education level from string
parseEducationLevel :: String -> EducationLevel
parseEducationLevel s = case map toLower s of
    "high school" -> HighSchool
    "bachelor"    -> Bachelor
    "master"      -> Master
    "phd"         -> PhD
    _             -> Other

-- | Parse employment status from string
parseEmploymentStatus :: String -> EmploymentStatus
parseEmploymentStatus s = case map toLower s of
    "employed"      -> Employed
    "self-employed" -> SelfEmployed
    "student"       -> Student
    "unemployed"    -> Unemployed
    _               -> Unemployed

-- | Parse loan type from string
parseLoanType :: String -> LoanType
parseLoanType s = case map toLower s of
    "education" -> Education
    "personal"  -> Personal
    "home"      -> Home
    "auto"      -> Auto
    "none"      -> NoLoan
    _           -> NoLoan

-- | Parse region from string
parseRegion :: String -> Region
parseRegion s = case s of
    "North America" -> NorthAmerica
    "Europe"        -> Europe
    "Asia"          -> Asia
    "Africa"        -> Africa
    "South America" -> SouthAmerica
    "Oceania"       -> Oceania
    _               -> OtherRegion

-- | Safe string to double conversion
safeReadDouble :: String -> Double
safeReadDouble s = case reads s of
    [(x, "")] -> x
    _         -> 0.0

-- | Safe string to int conversion
safeReadInt :: String -> Int
safeReadInt s = case reads s of
    [(x, "")] -> x
    _         -> 0

-- | Safe string to bool conversion
parseHasLoan :: String -> Bool
parseHasLoan s = map toLower s == "yes"

-- | Split a string by delimiter
splitOn :: Char -> String -> [String]
splitOn delimiter str = case break (== delimiter) str of
    (before, [])        -> [before]
    (before, _:after)   -> before : splitOn delimiter after

-- | Remove quotes from a string
removeQuotes :: String -> String
removeQuotes = filter (/= '"')

-- | Trim whitespace from string
trim :: String -> String
trim = f . f
    where f = reverse . dropWhile (`elem` " \t\n\r")

-- | Calculate age group (for grouping users)
ageGroup :: Int -> String
ageGroup age
    | age < 25  = "18-24"
    | age < 35  = "25-34"
    | age < 45  = "35-44"
    | age < 55  = "45-54"
    | age < 65  = "55-64"
    | otherwise = "65+"

-- | Determine risk category based on DTI and credit score
determineRiskCategory :: Double -> Int -> RiskCategory
determineRiskCategory dti creditScore
    | dti > 0.5 || creditScore < 500 = HighRisk
    | dti > 0.3 || creditScore < 650 = MediumRisk
    | otherwise                       = LowRisk

-- | Format currency for display
formatCurrency :: Double -> String
formatCurrency amount = "$" ++ show (roundTo 2 amount)
    where
        roundTo :: Int -> Double -> Double
        roundTo n x = fromInteger (round (x * t)) / t
            where t = 10 ^ n

-- | Format percentage for display
formatPercentage :: Double -> String
formatPercentage pct = show (roundTo 2 (pct * 100)) ++ "%"
    where
        roundTo :: Int -> Double -> Double
        roundTo n x = fromInteger (round (x * t)) / t
            where t = 10 ^ n

-- | Calculate average of a list of doubles
average :: [Double] -> Double
average [] = 0.0
average xs = sum xs / fromIntegral (length xs)

-- | Calculate median of a list of doubles
median :: [Double] -> Double
median [] = 0.0
median xs = sorted !! (length sorted `div` 2)
    where sorted = quickSort xs

-- | Quick sort implementation (pure functional)
quickSort :: Ord a => [a] -> [a]
quickSort [] = []
quickSort (x:xs) = quickSort smaller ++ [x] ++ quickSort larger
    where
        smaller = [y | y <- xs, y <= x]
        larger  = [y | y <- xs, y > x]

-- | Safe division
safeDivide :: Double -> Double -> Double
safeDivide _ 0 = 0.0
safeDivide x y = x / y

-- | Round to n decimal places
roundToN :: Int -> Double -> Double
roundToN n x = fromInteger (round (x * t)) / t
    where t = 10 ^ n