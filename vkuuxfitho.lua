-- Student scores and average
local student_scores = {
  {name = "Alice", score = 85},
  {name = "Bob", score = 92},
  {name = "Charlie", score = 78},
  {name = "Diana", score = 96},
  {name = "Eve", score = 88},
}

local average_score = 87.8

-- Function to print scores and average
local function print_scores_and_average()
  print("Student Scores:")
  for i, student in ipairs(student_scores) do
    print("  " .. student.name .. ": " .. student.score)
  end
  print("Average Score: " .. average_score)
end

-- Uncomment the line below to print the scores and average when the file is run
-- print_scores_and_average()
