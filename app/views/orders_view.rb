require 'readline'

class OrdersView
  def ask_user_for(info)
    puts "What's the order's #{info}?"
    gets.chomp
  end

  def ask_user_for_index
    puts "Choose a order:"
    print '> '
    gets.chomp.to_i - 1
  end

  def display(orders)
    puts "No orders available" if orders.empty?

    orders.each_with_index do |order, index|
      puts "#{index + 1} - #{order.meal&.name} to #{order.customer&.name} delivered by #{order.employee&.username}"
    end
  end

  def display_employees(employees)
    employees.each_with_index do |employee, index|
      puts "#{index + 1} - #{employee.username}"
    end
  end

  def show_object(data_type, data)
    puts "Current #{data_type} is #{data}"
  end

  def display_invalid_choice
    puts 'Invalid choice'
  end

  def edit(info, data)
    # Define um hook que será executado antes de ler a entrada do usuário
    Readline.pre_input_hook = lambda do
      # Insere o texto do dado existente no campo de entrada (converte para string se necessário)
      Readline.insert_text(data.to_s)
      # Atualiza a exibição para mostrar o texto inserido
      Readline.display
      # Remove o hook após sua execução para que não seja executado novamente
      Readline.pre_input_hook = nil
    end

    # Lê a entrada do usuário com um prompt personalizado (false desabilita histórico)
    input = Readline.readline("#{info}: ", false)
    # Retorna a entrada do usuário, removendo espaços em branco no início e fim
    # Se o usuário cancelar (Ctrl+C), retorna nil
    input&.strip || ''
  end
end
