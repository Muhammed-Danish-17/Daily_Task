class Solution(object):
    def containsDuplicate(self, nums):
        dup=set(nums)
        if len(nums)==len(dup):
            return False
        else:
            return True