# Definition for singly-linked list.
# class ListNode
#     attr_accessor :val, :next
#     def initialize(val = 0, _next = nil)
#         @val = val
#         @next = _next
#     end
# end
# @param {ListNode} l1
# @param {ListNode} l2
# @return {ListNode}
class ListNode
  attr_accessor :val, :next, :vals_string

  def initialize(val = 0, _next = nil)
    @val = val
    @next = _next

    @vals_string = ""
  end

  def accumulate_vals(vals_string)
    vals_string += val.to_s

    if @next
      @next.accumulate_vals(vals_string)
    else
      return vals_string
    end
  end
end

def linked_list_from_string(string)
  letter = string[0]

  string = string[1..-1]

  if letter
    ListNode.new(letter, linked_list_from_string(string))
  end
end



def add_two_numbers(list1, list2)
  list1_string = ''
  list1_string = list1.accumulate_vals(list1_string)

  list2_string = ''
  list2_string = list2.accumulate_vals(list2_string)

  list1_number = list1_string.reverse.to_i
  list2_number = list2_string.reverse.to_i

  result_string = (list1_number + list2_number).to_s.reverse

  puts "converting result_string into linked list #{result_string}"
  result_linked_list = linked_list_from_string(result_string)

  result_linked_list_string = ''
  result_linked_list_string = result_linked_list.accumulate_vals(result_linked_list_string)

  result_linked_list
end
