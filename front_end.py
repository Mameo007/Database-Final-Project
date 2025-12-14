import mysql.connector
from mysql.connector import Error
import getpass

def create_connection():
    """Create a database connection to a MySQL database using user input."""
    connection = None

    print("\n=== MySQL Connection Setup ===")
    host = input("Enter MySQL host [localhost]: ") or "localhost"
    database = input("Enter database name (basketball_league): ")
    user = input("Enter MySQL username: ")
    password = getpass.getpass("Enter MySQL password: ")

    try:
        connection = mysql.connector.connect(
            host=host,
            database=database,
            user=user,
            password=password
        )
        if connection.is_connected():
            print("Connection to MySQL database was successful")
    except Error as e:
        print(f"Error: '{e}' occurred while connecting to MySQL database")

    return connection

def print_team_reference(connection):
    """ Helper to show the user a list of Team IDs and Names """
    print("\n--- Available Teams ---")
    

    query = "SELECT team_id, team_name FROM Teams ORDER BY team_id ASC"
    
    
    cursor = connection.cursor()
    cursor.execute(query)
    results = cursor.fetchall()
    
    # Print the results
    print(f"{'ID':<5} | {'Team Name'}")
    print("-" * 25)
    for row in results:
        # print ID (padded to 5 spaces) and Name
        print(f"{row[0]:<5} | {row[1]}")
    print("-" * 25)

#####################################
# Level 1: Read-only functions (1-4)
#####################################

# Query 1: Basic Select (Dynamic Input)
def query_1_view_roster(connection):
    """ View Roster of a Team by Team ID """
    print("\n--- [Query 1] View Team Roster ---")

    team_id = None

    # user input with validation (Don't really need to do this but wanted to because I watched a video on a danger of SQL injections)
    while True:
        print_team_reference(connection)
        team_id_input = input("Enter Team ID to view roster: ")
        try:
            team_id = int(team_id_input)
            break
        except ValueError:
            print("Invalid input. Please enter a numeric Team ID.")
    
    query = "SELECT first_name, last_name, height FROM Players WHERE team_id = %s;"

    cursor = connection.cursor()
    cursor.execute(query, [team_id])
    results = cursor.fetchall()

    for row in results:
        print(f"{row[0]} {row[1]} ({row[2]})")

# Query 2: Join (Dynamic Input)
def query_2_view_schedule(connection):
    print("\n--- [Query 2] Search Schedule by Year ---")
    
    year = None

    # user input with validation
    while True:
        year  = input("Enter Year (e.g., 2023): ")
        try:
            team_id = int(year)
            break
        except ValueError:
            print("Invalid input. Please enter a numeric Year.")
    
    search = f"{year}%"

    query = """
    SELECT G.date, T1.team_name, G.home_score, T2.team_name, G.away_score
    FROM Games G
    JOIN Teams T1 ON G.home_team_id = T1.team_id
    JOIN Teams T2 ON G.away_team_id = T2.team_id
    WHERE G.date LIKE %s;
    """
    cursor = connection.cursor()
    cursor.execute(query, (search,))
    results = cursor.fetchall()
    
    for row in results:
        print(f"{row[0]} | {row[1]} vs {row[3]} | {row[2]}-{row[4]}")

# Query 3: Subquery (Static)
def query_3_heavy_players(connection):
    print("\n--- [Query 3] Players Above Avg Weight ---")
    query = "SELECT first_name, last_name, weight FROM Players WHERE weight > (SELECT AVG(weight) FROM Players);"
    
    cursor = connection.cursor()
    cursor.execute(query)
    results = cursor.fetchall()
    
    for row in results:
        print(f"{row[0]} {row[1]} - {row[2]} lbs")

# Query 4: Aggregate (Static)
def query_4_avg_weight_by_team(connection):
    print("\n--- [Query 4] Average Weight by Team ---")
    query = """
    SELECT T.team_name, AVG(P.weight)
    FROM Players P
    JOIN Teams T ON P.team_id = T.team_id
    GROUP BY T.team_name
    ORDER BY AVG(P.weight) DESC;
    """
    cursor = connection.cursor()
    cursor.execute(query)
    results = cursor.fetchall()
    
    for row in results:
        print(f"{row[0]}: {round(row[1], 2)} lbs")

#######################################
# Level 2: Modification functions (5-8)
#######################################

# Query 5: Insert (Dynamic Input)
def query_5_sign_player(connection):
    print("\n--- [Query 5] Sign New Player ---")

    p_id, f_name, l_name, height, weight, d_year, t_id = None, None, None, None, None, None, None

    # user input with validation
    try:
        p_id = int(input("Enter Player ID (numeric): "))
        f_name = input("Enter First Name: ")
        l_name = input("Enter Last Name: ")
        height = input("Enter Height (e.g., 6-2\"): ")
        weight = int(input("Enter Weight (numeric): "))
        d_year = int(input("Enter Draft Year (numeric): "))
        
        print_team_reference(connection)
        t_id = int(input("Enter Team ID to sign the player to: "))
    except ValueError:
        print("Invalid input. Please ensure numeric fields are numbers.")
        return
    
    query = "INSERT INTO Players (player_id, first_name, last_name, height, weight, draft_year, team_id) VALUES (%s, %s, %s, %s, %s, %s, %s)"
    params = (p_id, f_name, l_name, height, weight, d_year, t_id)
    
    try:
        cursor = connection.cursor()
        cursor.execute(query, params)
        connection.commit()
        print("SUCCESS: Player Signed!")
    except Error as e:
        print(f"FAILED: {e}")

# Query 6: Delete (Dynamic Input)
def query_6_cut_player(connection):
    print("\n--- [Query 6] Cut Player ---")

    p_id = None

    # user input with validation
    try:
        p_id = int(input("Enter Player ID to cut (numeric): "))
    except ValueError:
        print("Invalid input. Please enter a numeric Player ID.")
        return
    
    query = "DELETE FROM Players WHERE player_id = %s"
    
    try:
        cursor = connection.cursor()
        cursor.execute(query, (p_id,))
        connection.commit()
        print("SUCCESS: Player Cut!")
    except Error as e:
        print(f"FAILED: {e}")

# Query 7: Update Constraint Test (Static, Expected to Fail)
def query_7_test_update_constraint(connection):
    print("\n--- [Query 7] Test Update Constraint (Expected to Fail) ---")
    query = "UPDATE Teams SET team_id = 999 WHERE team_id = 1;"
    
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        connection.commit()
        print("UNEXPECTED SUCCESS: Constraint not enforced!")
    except Error as e:
        print(f"EXPECTED FAILURE: {e}")

# Query 8: Delete Constraint Test (Static, Expected to Fail)
def query_8_test_delete_constraint(connection):
    print("\n--- [Query 8] Test Delete Constraint (Expected to Fail) ---")
    query = "DELETE FROM Teams WHERE team_id = 1;"
    
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        connection.commit()
        print("UNEXPECTED SUCCESS: Constraint not enforced!")
    except Error as e:
        print(f"EXPECTED FAILURE: {e}")


#####################################
# Main function
#####################################
def main():
    connection = create_connection()

    while True:
        print("\n=== NBA Database Project ===")
        print("1. View Roster (Read)")
        print("2. Search Schedule (Read)")
        print("3. Find Heavy Players (Read)")
        print("4. Team Weights (Read)")
        print("5. Sign Player (Mod)")
        print("6. Cut Player (Mod)")
        print("7. Test Update Constraint (Fail Test)")
        print("8. Test Delete Constraint (Fail Test)")
        print("9. Exit")

        choice = input("\nEnter your choice (1-9): ")

        if choice == '1': query_1_view_roster(connection)
        elif choice == '2': query_2_view_schedule(connection)
        elif choice == '3': query_3_heavy_players(connection)
        elif choice == '4': query_4_avg_weight_by_team(connection)
        elif choice == '5': query_5_sign_player(connection)
        elif choice == '6': query_6_cut_player(connection)
        elif choice == '7': query_7_test_update_constraint(connection)
        elif choice == '8': query_8_test_delete_constraint(connection)
        elif choice == '9': break

if __name__ == "__main__":
    main()