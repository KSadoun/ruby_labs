scores = []
print "How many scores? "
num_scores = gets.chomp.to_i


num_scores.times do 
    # negative input
    # 0-100 score
    # wrong input repeats

    score = -1
    while score > 100 || score < 0 do
        print "Enter score #{scores.length + 1}: "
        score = gets.chomp.to_f
    end

    scores << score
end

average = scores.sum / scores.length

if average >= 90
    grade = "A"
elsif average >= 80
    grade = "B"
elsif average >= 70
    grade = "C"
elsif average >= 60
    grade = "D"
else
    grade = "F"
end

highest = scores.max
lowest = scores.min

puts "Results:"
puts "Average: #{average}"
puts "Grade: #{grade}"
puts "Highest: #{highest}"
puts "Lowest: #{lowest}"