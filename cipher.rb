# In cryptography, a Caesar cipher, also known as Caesar’s cipher, the shift cipher, Caesar’s code or Caesar shift, is one of the simplest and most widely known encryption techniques. It is a type of substitution cipher in which each letter in the plaintext is replaced by a letter some fixed number of positions down the alphabet. For example, with a left shift of 3, D would be replaced by A, E would become B, and so on. The method is named after Julius Caesar, who used it in his private correspondence.

# string = "Hello"

# ciphered = string.chars.map do |char|

# puts "What".ord + 5

# 65 - 90 - A - Z

# 97 - 122 - a - z

  # > caesar_cipher("What a string!", 5)
  # => "Bmfy f xywnsl!"


def caesar_cipher(string, shift)
  string.chars.map do |char|
    if char =~ /[A-Za-z]/
      num = char.ord + shift
      if num.between?(65, 90) || num.between?(97, 122)
        num.chr
      else
        num -= 26
        num.chr
      end
    else
      char
    end
  end.join
end

puts caesar_cipher("What a string!", 5)

# "What".chars.map do |char|
#   num = char.ord + 5
#   puts num.chr
# end

# puts 65.encode

# puts "A".bytes

# # puts 1.methods

# puts 65.chr

# puts 70.chr

# puts 122.chr
