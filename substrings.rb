# imports

# functions
def substrings(string, dictionary)
  count = Hash.new(0)
  string_array = string.split(' ')
  string_array.each do |word|
    dictionary.each do |dic_word|
      if word.downcase.include?(dic_word.downcase)
        count[dic_word] += 1
      end
    end
  end
  count
end

puts nil

dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]
#  => ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

if substrings("below", dictionary) == { "below" => 1, "low" => 1 }
  puts 'Short String Test Passed'
end
#  => { "below" => 1, "low" => 1 }

if substrings("Howdy partner, sit down! How's it going?", dictionary) == { "down" => 1, "go" => 1, "going" => 1, "how" => 2, "howdy" => 1, "it" => 2, "i" => 3, "own" => 1, "part" => 1, "partner" => 1, "sit" => 1 }
  puts 'Long String Test Passed'
end

puts nil
