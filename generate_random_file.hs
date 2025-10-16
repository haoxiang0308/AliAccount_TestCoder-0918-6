import System.Random
import Control.Monad
import Data.Time

-- Recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Function to generate a random string for the filename
generateRandomString :: Int -> IO String
generateRandomString len = do
    gen <- newStdGen
    return $ take len $ randomRs ('a','z') gen

-- Main function to create a file with random name containing the listLength function
main :: IO ()
main = do
    -- Generate a random filename
    randomName <- generateRandomString 10
    let fileName = "/workspace/" ++ randomName ++ ".hs"
    
    -- Content to write to the file
    let content = "-- Recursive function to calculate the length of a list\n\
                  \listLength :: [a] -> Int\n\
                  \listLength [] = 0\n\
                  \listLength (x:xs) = 1 + listLength xs\n\
                  \\n\
                  \-- Example usage\n\
                  \example = do\n\
                  \    let exampleList = [1, 2, 3, 4, 5]\n\
                  \    putStrLn $ \"Length of \" ++ show exampleList ++ \" is: \" ++ show (listLength exampleList)\n\
                  \    \n\
                  \    let emptyList = []\n\
                  \    putStrLn $ \"Length of \" ++ show emptyList ++ \" is: \" ++ show (listLength emptyList)\n\
                  \    \n\
                  \    let stringList = ['h', 'e', 'l', 'l', 'o']\n\
                  \    putStrLn $ \"Length of \" ++ show stringList ++ \" is: \" ++ show (listLength stringList)\n"
    
    -- Write the content to the randomly named file
    writeFile fileName content
    
    putStrLn $ "Successfully created file: " ++ fileName
    putStrLn $ "The function listLength is defined in this file."
    putStrLn $ "Example usage of listLength: "
    let exampleList = [1, 2, 3, 4, 5]
    putStrLn $ "Length of " ++ show exampleList ++ " is: " ++ show (listLength exampleList)