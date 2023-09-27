class HangpersonGame

  # add the necessary class methods, attributes, etc. here
  # to make the tests in spec/hangperson_game_spec.rb pass.

  # Get a word from remote "random word" service

  # def initialize()
  # end
  
  def initialize(word)
    @word = word
    @guesses = ""
    @wrong_guesses = ""
  end

  def word
    @word
  end

  def guesses
    @guesses
  end

  def wrong_guesses
    @wrong_guesses
  end

  def guess(letter)

    unless letter =~ /^[A-Za-z]$/
      raise ArgumentError, "Invalid guess. Please guess a single letter."
    end
  

  letter = letter.downcase
  word = @word.downcase



    if @guesses.include?(letter) || @wrong_guesses.include?(letter)
      return false 
    end
  

    if @word.include?(letter)
      @guesses << letter
    else
      @wrong_guesses << letter
    end
  
    return true 
  end
  
  def word_with_guesses
    displayed_word = ""
  

    @word.chars.each do |char|

      if @guesses.include?(char.downcase)
        displayed_word << char
      else

        displayed_word << "-"
      end
    end
  
    return displayed_word
  end

  def check_win_or_lose
    if word_with_guesses == @word
      return :win
    elsif @wrong_guesses.length >= 7
      return :lose
    else
      return :play
    end
  end
  

  # You can test it by running $ bundle exec irb -I. -r app.rb
  # And then in the irb: irb(main):001:0> HangpersonGame.get_random_word
  #  => "cooking"   <-- some random word
  def self.get_random_word
    require 'uri'
    require 'net/http'
    uri = URI('http://randomword.saasbook.info/RandomWord')
    Net::HTTP.new('randomword.saasbook.info').start { |http|
      return http.post(uri, "").body
    }
  end

end
