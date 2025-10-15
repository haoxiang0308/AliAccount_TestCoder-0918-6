-- Function to merge two lists by concatenation
mergeLists :: [a] -> [a] -> [a]
mergeLists xs ys = xs ++ ys

-- Alternative implementation using explicit recursion
mergeListsRec :: [a] -> [a] -> [a]
mergeListsRec [] ys = ys
mergeListsRec (x:xs) ys = x : mergeListsRec xs ys

-- Function to merge two sorted lists into a single sorted list
mergeSorted :: Ord a => [a] -> [a] -> [a]
mergeSorted [] ys = ys
mergeSorted xs [] = xs
mergeSorted (x:xs) (y:ys)
    | x <= y    = x : mergeSorted xs (y:ys)
    | otherwise = y : mergeSorted (x:xs) ys

-- Example usage:
-- mergeLists [1,2,3] [4,5,6] returns [1,2,3,4,5,6]
-- mergeSorted [1,3,5] [2,4,6] returns [1,2,3,4,5,6]