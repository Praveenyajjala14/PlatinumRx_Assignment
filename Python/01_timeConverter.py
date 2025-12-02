def convert_minutes(n):
    hr = n // 60
    mn = n % 60
    return f"{hr} hrs {mn} minutes"

print(convert_minutes(130))  # 2 hrs 10 minutes
