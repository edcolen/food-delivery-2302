require_relative "../views/meals_view"
require_relative "../views/customers_view"
require_relative "../views/sessions_view"
require_relative "../views/orders_view"
require_relative '../models/order'

class OrdersController
  def initialize(meal_repo, customer_repo, employee_repo, order_repo)
    @meal_repo = meal_repo
    @customer_repo = customer_repo
    @employee_repo = employee_repo
    @order_repo = order_repo
    @meals_view = MealsView.new
    @customers_view = CustomersView.new
    @sessions_view = SessionsView.new
    @orders_view = OrdersView.new
  end

  def add
    meal = select_meal
    customer = select_customer
    employee = select_employee
    order = Order.new(meal: meal, customer: customer, employee: employee)
    @order_repo.create(order)
    list_undelivered_orders
  end

  def edit
    order = select_order
    @orders_view.show_object(:meal, order.meal&.name)
    order.meal = select_meal
    @orders_view.show_object(:meal, order.customer&.name)
    order.customer = select_customer
    @orders_view.show_object(:meal, order.employee&.username)
    order.employee = select_employee
    @order_repo.save_csv
    list_undelivered_orders
  end

  def remove
    order = select_order
    @order_repo.destroy(order.id)
    list_undelivered_orders
  end

  def list_undelivered_orders
    undelivered_orders = @order_repo.undelivered_orders
    @orders_view.display(undelivered_orders)
  end

  def list_my_orders(employee)
    orders = @order_repo.my_undelivered_orders(employee)
    @orders_view.display(orders)
  end

  alias list_my_undelivered_orders list_my_orders

  def mark_as_delivered(employee)
    my_orders = @order_repo.my_undelivered_orders(employee)
    @orders_view.display(my_orders)
    order = select_item_from(my_orders)
    return unless order

    @order_repo.mark_as_delivered(order)
    list_my_orders(employee)
  end

  private

  def select_meal
    meals = @meal_repo.all
    @meals_view.display(meals)
    select_item_from(meals)
  end

  def select_customer
    customers = @customer_repo.all
    @customers_view.display(customers)
    select_item_from(customers)
  end

  def select_employee
    employees = @employee_repo.all_riders
    @orders_view.display_employees(employees)
    select_item_from(employees)
  end

  def select_order
    orders = @order_repo.undelivered_orders
    list_undelivered_orders
    select_item_from(orders)
  end

  def select_item_from(items)
    return nil if items.empty?

    item = nil
    until item
      index = @orders_view.ask_user_for_index
      item = items[index] if index.between?(0, items.length - 1)
      @orders_view.display_invalid_choice unless item
    end
    item
  end
end
