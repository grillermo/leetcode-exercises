# @param {Integer[]} g
# @param {Integer[]} s
# @return {Integer}
def find_content_children(children_greed, cookies_sizes)
  content_children = 0
  children_greed = children_greed.sort.reverse
  cookies_sizes = cookies_sizes.sort.reverse
  
  children_greed.each_with_index do |child_greed, child_index|
    right_size_cookie_found = false

    cookies_sizes.each_with_index do |cookie_size, cookie_index|
      if cookie_size >= child_greed
        right_size_cookie_found = true
        cookies_sizes.delete_at(cookie_index)

        break
      end
    end

    if right_size_cookie_found
      content_children += 1
    end
  end
  
  content_children

end




