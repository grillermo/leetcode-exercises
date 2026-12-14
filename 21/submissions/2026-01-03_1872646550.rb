# Definition for singly-linked list.
# class ListNode
#     attr_accessor :val, :next
#     def initialize(val = 0, _next = nil)
#         @val = val
#         @next = _next
#     end
# end
# @param {ListNode} list1
# @param {ListNode} list2
# @return {ListNode}

def merge_two_lists(list1, list2)
    pre_head = ListNode.new(-1)
    new_node = pre_head
    l1_head = list1
    l2_head = list2

    while l1_head&.val && l2_head&.val 
        if l1_head.val < l2_head.val
            new_node.next = l1_head
            l1_head = l1_head.next
        else
            new_node.next = l2_head
            l2_head = l2_head.next
        end

        new_node = new_node.next
    end 

    if l1_head.nil?
        new_node.next = l2_head
    else
        new_node.next = l1_head
    end

    pre_head.next
end
