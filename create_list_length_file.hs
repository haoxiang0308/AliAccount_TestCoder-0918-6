-- Recursive function to calculate the length of a list
listLength :: [a] -> Int
listLength [] = 0
listLength (x:xs) = 1 + listLength xs

-- Example usage function
example :: IO ()
example = do
    let exampleList = [1, 2, 3, 4, 5] :: [Int]
    putStrLn $ "Length of " ++ show exampleList ++ " is: " ++ show (listLength exampleList)
    
    let emptyList = [] :: [Int]
    putStrLn $ "Length of " ++ show emptyList ++ " is: " ++ show (listLength emptyList)
    
    let stringList = ['h', 'e', 'l', 'l', 'o'] :: String
    putStrLn $ "Length of " ++ show stringList ++ " is: " ++ show (listLength stringList)

main :: IO ()
main = do
    -- Create a file with a unique name containing the listLength function
    let fileName = "/workspace/list_length_recursive_" ++ show (12345 :: Int) ++ ".hs"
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
    
    writeFile fileName content
    putStrLn $ "Successfully created file: " ++ fileName
    putStrLn "The recursive listLength function is defined in this file."
    putStrLn "Running example with [1,2,3,4,5]:"
    example