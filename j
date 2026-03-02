import random

def roll_dice(num_dice=1):
    results = []
    for _ in range(num_dice):
        results.append(random.randint(1, 6))
    return results

def main():
    print("🎲 Welcome to the Dice Rolling Simulator!")
    
    while True:
        try:
            num = input("\nHow many dice would you like to roll? (or 'q' to quit): ")
            
            if num.lower() == 'q':
                print("Thanks for playing! 🎉")
                break
            
            num_dice = int(num)
            
            if num_dice <= 0:
                print("Please enter a positive number.")
                continue

            results = roll_dice(num_dice)
            print(f"You rolled: {results}")
            print(f"Total: {sum(results)}")

        except ValueError:
            print("Invalid input. Please enter a number or 'q' to quit.")

if __name__ == "__main__":
    main()
