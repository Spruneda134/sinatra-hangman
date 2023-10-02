require 'sinatra/base'
require 'sinatra/flash'
require './lib/hangperson_game.rb'
# Patricio Leal Amado Zuniga

class HangpersonApp < Sinatra::Base

  enable :sessions
  register Sinatra::Flash
  
  before do
    @game = session[:game] || HangpersonGame.new('')
  end
  
  after do
    session[:game] = @game
  end
  
  # These two routes are good examples of Sinatra syntax
  # to help you with the rest of the assignment
  get '/' do
    redirect '/new'
  end
  
  get '/new' do
    erb :new
  end
  
  post '/create' do
    # NOTE: don't change next line - it's needed by autograder!
    word = params[:word] || HangpersonGame.get_random_word
    # NOTE: don't change previous line - it's needed by autograder!

    @game = HangpersonGame.new(word)
    redirect '/show'
  end
  
  # Use existing methods in HangpersonGame to process a guess.
  # If a guess is repeated, set flash[:message] to "You have already used that letter."
  # If a guess is invalid, set flash[:message] to "Invalid guess."
  post '/guess' do
    letter = params[:guess].to_s[0]
  
    # Check if the letter is a valid guess (a single letter)
    unless letter =~ /^[A-Za-z]$/
      flash[:message] = "Invalid guess. Please guess a single letter."
      redirect '/show'
    end
  
    # Process the guess using the HangpersonGame instance
    if @game.guess(letter)

      if @game.check_win_or_lose == :win
        redirect '/win'
      elsif @game.check_win_or_lose == :lose
        redirect '/lose'
      else
        redirect '/show'
      end
    else

      flash[:message] = "You have already used that letter."
      redirect '/show'
    end
  end
  
  
  # Everytime a guess is made, we should eventually end up at this route.
  # Use existing methods in HangpersonGame to check if player has
  # won, lost, or neither, and take the appropriate action.
  # Notice that the show.erb template expects to use the instance variables
  # wrong_guesses and word_with_guesses from @game.
  get '/show' do
    ### YOUR CODE HERE ###
    erb :show # You may change/remove this line
  end
  
  get '/win' do
    if @game.check_win_or_lose == :win
      erb :win
    else
      redirect '/show'
    end
  end
  
  get '/lose' do
    if @game.check_win_or_lose == :lose
      erb :lose
    else
      redirect '/show'
    end
  end
  
  
end
