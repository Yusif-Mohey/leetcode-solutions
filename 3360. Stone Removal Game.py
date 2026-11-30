def canAliceWin(n):
    """
    :type n: int
    :rtype: bool
    """
    turn = True
    if n < 10 : 
        return False
    else : 
        stones = 10
        while n >= stones : 
            n -= stones
            stones -=1
        turn = not turn
    return not turn
print(canAliceWin(12)) # true
print(canAliceWin(1)) # false
