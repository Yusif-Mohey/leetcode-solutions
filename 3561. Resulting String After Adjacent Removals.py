
def resultingString(s):
    """
    :type s: str
    :rtype: str
    """
    st = []
    for c in s:
        if st and abs(ord(st[-1]) - ord(c)) in (1, 25):
            st.pop()
        else:
            st.append(c)
    return "".join(st)

print(resultingString('abc')) # 'c'
print(resultingString('adcb')) # ''
print(resultingString('zabd')) # ''db