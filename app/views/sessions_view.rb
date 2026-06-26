require 'io/console'

class SessionsView
  def ask_for(info)
    puts "Type your #{info}"
    print "> "
    info == :password ? $stdin.noecho(&:gets).chomp : gets.chomp
  end

  def print_wrong_credentials
    puts "Wrong credentials... Try again"
  end
end
